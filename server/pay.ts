import { prices, site } from "../lib/site";
import { timingSafeEqual } from "./crypto";
import type { Env } from "./env";
import { body, fail, json, str } from "./http";
import { forgetReusedSessions, requireSession } from "./session";
import { effectivePlan, userById } from "./users";

/* Card payments through Whop. The checkout page asks /api/pay/start for a payment page made for this account and plan,
   the student pays there, and Whop sends them back to /account/billing?payment=pay_... . The plan opens when either
   that return (/api/pay/confirm) or Whop's webhook (/api/pay/whop) reports the payment, whichever comes first; both
   look the payment up on Whop with our key before believing it, and the payments table makes sure it counts once.
   Switched off until WHOP_API_KEY is set on the Pages project. */

const API = "https://api.whop.com/api/v1";
/* The Markhor Prep business on Whop and its one product. Each checkout makes (or reuses) a hidden price under it, so
   the rupee amount, renewal discount included, always comes from lib/site.ts. Not secrets. */
const WHOP_ACCOUNT = "biz_uo8XqNbgyL4cke";
const WHOP_PRODUCT = "prod_Wm0EnDTe4R4aQ";
const DAY = 24 * 60 * 60 * 1000;

/* The two paid plans, as lib/billing.ts has them (that file is for the pages and can't be bundled here). */
type PlanId = "season" | "monthly";
const rs = (v: string) => Number(v.replace(/,/g, ""));
const plans: Record<PlanId, { name: string; price: number; days: number }> = {
  season: { name: "3 months", price: rs(prices.three), days: 90 },
  monthly: { name: "1 month", price: rs(prices.monthly), days: 30 },
};

type Ctx = { env: Env; request: Request; db: D1Database; origin: string };

export const cardConfigured = (env: Env) => Boolean(env.WHOP_API_KEY);

async function whop<T>(env: Env, path: string, init: { method?: string; body?: unknown } = {}): Promise<T> {
  const res = await fetch(`${API}${path}`, {
    method: init.method ?? "GET",
    headers: { authorization: `Bearer ${env.WHOP_API_KEY}`, "content-type": "application/json" },
    body: init.body === undefined ? undefined : JSON.stringify(init.body),
  });
  if (!res.ok) {
    console.error("whop", path, res.status, (await res.text()).slice(0, 500));
    throw fail(502, "pay_unavailable", "The payment page couldn't be opened. Please try again in a minute.");
  }
  return res.json() as Promise<T>;
}

/* What this account pays for a plan right now: the plan's price, less the renewal discount while a paid plan runs. */
export const priceFor = (planId: PlanId, currentPlan: string) =>
  currentPlan === "season" || currentPlan === "monthly"
    ? Math.floor(plans[planId].price * (100 - prices.renewOff) / 100)
    : plans[planId].price;

type WhopPayment = {
  id: string; status?: string; product_id?: string | null; metadata?: Record<string, unknown> | null;
  refunded_at?: string | null; created_at?: string; paid_at?: string | null;
};

/* Opens the plan for a payment Whop says is paid, once. Returns true when this call is the one that opened it. */
async function settle(env: Env, db: D1Database, paymentId: string, forUser?: string): Promise<boolean> {
  if (!/^pay_[A-Za-z0-9]+$/.test(paymentId)) throw fail(400, "bad_payment", "That payment wasn't found.");
  const p = await whop<WhopPayment>(env, `/payments/${paymentId}`);
  const meta = p.metadata ?? {};
  const userId = typeof meta.user_id === "string" ? meta.user_id : "";
  const planId = meta.plan === "season" || meta.plan === "monthly" ? (meta.plan as PlanId) : null;
  const amount = Number(meta.amount);
  if (p.product_id && p.product_id !== WHOP_PRODUCT) return false;
  if (!userId || !planId || !Number.isFinite(amount)) return false;
  if (forUser && forUser !== userId) throw fail(403, "not_yours", "That payment belongs to another account.");

  const now = Date.now();
  if (p.refunded_at) {
    await db.prepare("UPDATE payments SET status = 'refunded', refunded_at = coalesce(refunded_at, ?) WHERE id = ?").bind(now, p.id).run();
    return false;
  }
  if (p.status !== "paid") return false;

  const days = plans[planId].days;
  // One transaction: record the payment, then extend the plan only if this payment hasn't opened it before. A running
  // paid plan is extended from its end date; lifetime access (a paid plan with no end date) is left as it is.
  const [, , marked] = await db.batch([
    db.prepare("INSERT OR IGNORE INTO payments (id, user_id, plan, amount, currency, method, status, created_at) VALUES (?, ?, ?, ?, 'pkr', 'card', 'paid', ?)")
      .bind(p.id, userId, planId, Math.round(amount), now),
    db.prepare(
      `UPDATE users SET plan = ?1,
         plan_expires_at = (CASE WHEN plan != 'free' AND plan_expires_at > ?2 THEN plan_expires_at ELSE ?2 END) + ?3
       WHERE id = ?4 AND NOT (plan != 'free' AND plan_expires_at IS NULL)
         AND EXISTS (SELECT 1 FROM payments WHERE id = ?5 AND granted_at IS NULL)`,
    ).bind(planId, now, days * DAY, userId, p.id),
    db.prepare("UPDATE payments SET granted_at = ? WHERE id = ? AND granted_at IS NULL").bind(now, p.id),
  ]);
  forgetReusedSessions();
  return (marked?.meta.changes ?? 0) > 0;
}

/* Standard Webhooks signature (webhook-id, webhook-timestamp, webhook-signature: "v1,<base64>"). Whop's secret is used
   as given; the base64 reading of it is accepted too. Whatever a webhook says is checked against Whop's API anyway. */
export async function signed(env: Env, request: Request, raw: string): Promise<boolean> {
  const secret = env.WHOP_WEBHOOK_SECRET;
  const id = request.headers.get("webhook-id");
  const ts = request.headers.get("webhook-timestamp");
  const sigs = (request.headers.get("webhook-signature") ?? "").split(" ").map((s) => s.split(",")[1] ?? "").filter(Boolean);
  if (!secret || !id || !ts || !sigs.length) return false;
  if (Math.abs(Date.now() / 1000 - Number(ts)) > 5 * 60) return false;
  const keys: Uint8Array[] = [new TextEncoder().encode(secret)];
  try {
    const rest = secret.replace(/^(ws|whsec)_/, "");
    keys.push(Uint8Array.from(atob(rest), (c) => c.charCodeAt(0)));
  } catch {}
  for (const k of keys) {
    const key = await crypto.subtle.importKey("raw", k, { name: "HMAC", hash: "SHA-256" }, false, ["sign"]);
    const mac = new Uint8Array(await crypto.subtle.sign("HMAC", key, new TextEncoder().encode(`${id}.${ts}.${raw}`)));
    const expected = btoa(String.fromCharCode(...mac));
    if (sigs.some((s) => timingSafeEqual(s, expected))) return true;
  }
  return false;
}

/* Whop's webhook. Not a page request, so it skips the same-origin check (server/routes.ts sends it here first). */
export async function whopWebhook(env: Env, request: Request, db: D1Database): Promise<Response> {
  if (request.method !== "POST") return json({ ok: false }, { status: 405 });
  const raw = await request.text();
  if (!cardConfigured(env) || !(await signed(env, request, raw))) return json({ ok: false }, { status: 401 });
  let event: { type?: string; data?: { id?: string; payment_id?: string; payment?: { id?: string } } } = {};
  try { event = JSON.parse(raw); } catch { return json({ ok: false }, { status: 400 }); }
  const type = event.type ?? "";
  const paymentId = type.startsWith("payment.") ? event.data?.id : type.startsWith("refund.") ? (event.data?.payment?.id ?? event.data?.payment_id) : undefined;
  if (paymentId) await settle(env, db, paymentId);
  return json({ ok: true });
}

export const payRoutes: Record<string, (c: Ctx) => Promise<Response>> = {
  "GET /api/pay/config": async ({ env }) => json({ card: cardConfigured(env) }),

  /* A Whop payment page for this account and plan. */
  "POST /api/pay/start": async ({ env, request, db, origin }) => {
    if (!cardConfigured(env)) throw fail(503, "pay_closed", "Card payments aren't open yet.");
    const s = await requireSession(db, request);
    const b = await body(request);
    const planId = b.plan === "monthly" || b.plan === "season" ? (b.plan as PlanId) : null;
    if (!planId) throw fail(400, "bad_plan", "Please pick a plan.");
    const u = await userById(db, s.user_id);
    if (!u) throw fail(401, "signed_out", "Please sign in.");
    if (u.plan !== "free" && u.plan_expires_at === null) throw fail(409, "lifetime", "Your account already has lifetime access.");
    const amount = priceFor(planId, effectivePlan({ ...u, test: null }));
    const plan = plans[planId];
    const made = await whop<{ id: string; purchase_url?: string | null }>(env, "/checkout_configurations", {
      method: "POST",
      body: {
        account_id: WHOP_ACCOUNT,
        variant: {
          product_id: WHOP_PRODUCT,
          title: `${site.name} · ${plan.name}`,
          billing_type: "one_time",
          initial_price: amount,
          currency: "pkr",
          visibility: "hidden",
        },
        metadata: { user_id: u.id, plan: planId, amount: String(amount) },
        redirect_url: `${origin}/account/billing`,
      },
    });
    if (!made.purchase_url) throw fail(502, "pay_unavailable", "The payment page couldn't be opened. Please try again in a minute.");
    return json({ url: made.purchase_url });
  },

  /* The student is back from Whop: open the plan now rather than waiting for the webhook. */
  "POST /api/pay/confirm": async ({ env, request, db }) => {
    if (!cardConfigured(env)) throw fail(503, "pay_closed", "Card payments aren't open yet.");
    const s = await requireSession(db, request);
    const b = await body(request);
    await settle(env, db, str(b.payment, 64), s.user_id);
    const row = await db.prepare("SELECT status FROM payments WHERE id = ? AND user_id = ?").bind(str(b.payment, 64), s.user_id).first<{ status: string }>();
    return json({ paid: row?.status === "paid" });
  },

  "GET /api/pay/receipts": async ({ request, db }) => {
    const s = await requireSession(db, request);
    const { results } = await db
      .prepare("SELECT id, plan, amount, method, status, created_at FROM payments WHERE user_id = ? ORDER BY created_at DESC LIMIT 50")
      .bind(s.user_id)
      .all<{ id: string; plan: PlanId; amount: number; method: string; status: string; created_at: number }>();
    return json({
      receipts: results.map((r) => ({
        id: r.id, item: plans[r.plan]?.name ?? r.plan, method: r.method, amount: r.amount, status: r.status,
        date: new Date(r.created_at).toISOString(),
      })),
    });
  },
};
