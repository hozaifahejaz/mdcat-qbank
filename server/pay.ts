import { prices, site } from "../lib/site";
import { timingSafeEqual } from "./crypto";
import type { Env } from "./env";
import { requireRole } from "./admin";
import { body, clientIp, fail, json, str } from "./http";
import { rateLimit } from "./ratelimit";
import { mailConfigured, messageEmail, sendMail } from "./mail";
import { forgetReusedSessions, requireSession } from "./session";
import { chosen, userById } from "./users";
import { type PlanPrices, planPrices } from "../lib/prices";

/* How emails name a plan: "your 3-month plan". */
const planNames: Record<PlanId, string> = { season: "3-month plan", monthly: "1-month plan" };
const longDate = (ms: number) => new Date(ms).toLocaleDateString("en-GB", { day: "numeric", month: "long", year: "numeric", timeZone: "Asia/Karachi" });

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
/* Transfers to our own bank account are on once the account is set on the Pages project. */
export const transferConfigured = (env: Env) => Boolean(env.BANK_IBAN || env.BANK_ACCOUNT);
const VIAS = ["bank", "raast", "jazzcash", "easypaisa"] as const;
type Via = (typeof VIAS)[number];
const VIA_NAMES: Record<Via, string> = { bank: "bank transfer", raast: "Raast", jazzcash: "JazzCash", easypaisa: "Easypaisa" };
/* A screenshot is shrunk in the browser before it is sent; this is the most the server keeps (about 500 KB of picture). */
const PROOF_MAX = 700_000;

/* Any trouble reaching Whop (an error answer, no answer at all, or an answer that isn't JSON) reads to the student
   as the written "couldn't be opened" message, never as a general error. */
async function whop<T>(env: Env, path: string, init: { method?: string; body?: unknown } = {}): Promise<T> {
  const down = () => fail(502, "pay_unavailable", "The payment page couldn't be opened. Please try again in a minute, or pay by bank transfer.");
  let res: Response;
  try {
    res = await fetch(`${API}${path}`, {
      method: init.method ?? "GET",
      headers: { authorization: `Bearer ${env.WHOP_API_KEY}`, "content-type": "application/json" },
      body: init.body === undefined ? undefined : JSON.stringify(init.body),
    });
  } catch (e) {
    console.error("whop", path, "unreachable", e);
    throw down();
  }
  if (!res.ok) {
    console.error("whop", path, res.status, (await res.text().catch(() => "")).slice(0, 500));
    throw down();
  }
  try {
    return (await res.json()) as T;
  } catch {
    console.error("whop", path, "not json");
    throw down();
  }
}

/* What this account pays for a plan right now: the plan's price for what it is preparing for (lib/prices.ts), less
   the renewal discount while a paid plan runs. `table` defaults to the pre-medical prices. */
/* What a plan costs this account. heldPlan is the plan saved on the account (users.plan), not its effective plan:
   it stays "season" or "monthly" after a paid plan ends, so anyone who has paid before renews at the discount,
   while the plan runs or after (lib/site.ts, prices). The free week is "free" here and pays full price. */
export const priceFor = (planId: PlanId, heldPlan: string, table?: PlanPrices) => {
  const price = table ? table[planId] : plans[planId].price;
  return heldPlan === "season" || heldPlan === "monthly" ? Math.floor(price * (100 - prices.renewOff) / 100) : price;
};
/* The price table of an account as it is saved (never the admin's test). */
const tableOf = (u: { area?: string | null; exams?: string | null; role?: string }) => { const c = chosen({ area: u.area, exams: u.exams }); return planPrices(c.area, c.exams); };

type Money = { amount?: string | number | null; currency?: string | null } | null;
type WhopPayment = {
  id: string; status?: string; product_id?: string | null; metadata?: Record<string, unknown> | null;
  refunded_at?: string | null; created_at?: string; paid_at?: string | null;
  /* What was actually charged, and whether the card's bank has opened a dispute (a chargeback). */
  currency?: string | null; subtotal?: Money; total?: Money; dispute_created_at?: string | null;
};

/* Whether what Whop charged covers the plan. The plan and price a payment is for ride on it as a note we attach at
   checkout; this is the second lock: the money Whop reports must be rupees, and no less than that plan can cost
   (its price with the renewal discount). A payment Whop reports no amount for is judged on the note alone. */
export function covers(p: Pick<WhopPayment, "currency" | "subtotal" | "total">, planId: PlanId, noted: number): boolean {
  const currency = (p.currency ?? p.total?.currency ?? p.subtotal?.currency ?? "").toLowerCase();
  if (currency && currency !== "pkr") return false;
  const least = Math.floor(plans[planId].price * (100 - prices.renewOff) / 100);
  if (noted < least) return false;
  const charged = [p.total?.amount, p.subtotal?.amount].map((v) => (v === null || v === undefined || v === "" ? NaN : Number(v))).filter(Number.isFinite);
  return !charged.length || Math.max(...charged) >= least - 1;
}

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
  if (p.refunded_at || p.dispute_created_at) {
    // A refund, or a dispute opened with the card's bank, takes back the days that payment added (once), then marks
    // the payment refunded.
    await db.batch([
      db.prepare(
        `UPDATE users SET plan_expires_at = max(?1, plan_expires_at - ?2)
         WHERE id = ?3 AND plan != 'free' AND plan_expires_at IS NOT NULL
           AND EXISTS (SELECT 1 FROM payments WHERE id = ?4 AND status = 'paid' AND granted_at IS NOT NULL)`,
      ).bind(now, (planId ? plans[planId].days : 0) * DAY, userId, p.id),
      db.prepare("UPDATE payments SET status = 'refunded', refunded_at = coalesce(refunded_at, ?) WHERE id = ?").bind(now, p.id),
    ]);
    forgetReusedSessions();
    return false;
  }
  if (p.status !== "paid") return false;
  if (!covers(p, planId, amount)) {
    console.error("whop payment does not cover its plan", p.id, planId, amount, p.currency, p.total?.amount, p.subtotal?.amount);
    return false;
  }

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
  const opened = (marked?.meta.changes ?? 0) > 0;
  // A receipt by email, once, when the payment opens the plan. A failed email never undoes the payment.
  if (opened && mailConfigured(env)) {
    try {
      const u = await db.prepare("SELECT email, plan_expires_at FROM users WHERE id = ?").bind(userId).first<{ email: string | null; plan_expires_at: number | null }>();
      if (u?.email) {
        const until = u.plan_expires_at ? ` It runs until ${longDate(u.plan_expires_at)} and does not renew by itself.` : "";
        const m = messageEmail("Your plan is open", `We received your card payment of Rs ${Math.round(amount).toLocaleString("en-GB")} for the ${planNames[planId]}.${until}\n\nYour receipts are under Plan and billing in your account.`, "Start practicing", `${site.url}/dashboard`, site.name);
        await sendMail(env, u.email, `Your ${site.name} receipt`, m.text, m.html, { replyTo: env.SUPPORT_EMAIL ?? site.supportEmail });
      }
    } catch (e) { console.error("receipt email failed", e); }
  }
  return opened;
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
  const paymentId = type.startsWith("payment.") ? event.data?.id : type.startsWith("refund.") || type.startsWith("dispute.") ? (event.data?.payment?.id ?? event.data?.payment_id) : undefined;
  if (paymentId) await settle(env, db, paymentId);
  return json({ ok: true });
}

export const payRoutes: Record<string, (c: Ctx) => Promise<Response>> = {
  "GET /api/pay/config": async ({ env }) => json({ card: cardConfigured(env), transfer: transferConfigured(env) }),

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
    const amount = priceFor(planId, u.plan, tableOf(u));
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

  /* Every payment of this account: card payments and approved transfers from the payments table, and transfers
     still being checked or not accepted from the transfers table. */
  "GET /api/pay/receipts": async ({ request, db }) => {
    const s = await requireSession(db, request);
    const [paid, sent] = await db.batch([
      db.prepare("SELECT id, plan, amount, method, status, created_at FROM payments WHERE user_id = ? ORDER BY created_at DESC LIMIT 50").bind(s.user_id),
      db.prepare("SELECT id, plan, amount, via AS method, status, note, created_at FROM transfers WHERE user_id = ? AND status != 'approved' ORDER BY created_at DESC LIMIT 20").bind(s.user_id),
    ]).catch(async () => [
      // Before the transfers table exists (the deploy applies database changes just after the code).
      await db.prepare("SELECT id, plan, amount, method, status, created_at FROM payments WHERE user_id = ? ORDER BY created_at DESC LIMIT 50").bind(s.user_id).all(),
      { results: [] },
    ]);
    type Row = { id: string; plan: PlanId; amount: number; method: string; status: string; note?: string; created_at: number };
    const rows = [...(paid!.results as Row[]), ...(sent!.results as Row[])].sort((a, b) => b.created_at - a.created_at);
    return json({
      receipts: rows.map((r) => ({
        id: r.id, item: plans[r.plan]?.name ?? r.plan, method: r.method, amount: r.amount, status: r.status, note: r.note || undefined,
        date: new Date(r.created_at).toISOString(),
      })),
    });
  },

  /* The account to send money to, shown only to a signed-in student, with what each plan costs them today. */
  "GET /api/pay/transfer": async ({ env, request, db }) => {
    if (!transferConfigured(env)) throw fail(503, "pay_closed", "Bank transfers aren't open yet.");
    const s = await requireSession(db, request);
    const u = await userById(db, s.user_id);
    if (!u) throw fail(401, "signed_out", "Please sign in.");
    const waiting = await db.prepare("SELECT count(*) AS n FROM transfers WHERE user_id = ? AND status = 'pending'").bind(u.id).first<{ n: number }>();
    return json({
      account: { bank: env.BANK_NAME ?? "", title: env.BANK_TITLE ?? "", number: env.BANK_ACCOUNT ?? "", iban: env.BANK_IBAN ?? "" },
      amounts: { season: priceFor("season", u.plan, tableOf(u)), monthly: priceFor("monthly", u.plan, tableOf(u)) },
      waiting: waiting?.n ?? 0,
    });
  },

  /* The student says they have sent the money and uploads the screenshot. Nothing opens until an admin approves it. */
  "POST /api/pay/transfer": async ({ env, request, db, origin }) => {
    if (!transferConfigured(env)) throw fail(503, "pay_closed", "Bank transfers aren't open yet.");
    const s = await requireSession(db, request);
    const b = await body(request);
    const planId = b.plan === "monthly" || b.plan === "season" ? (b.plan as PlanId) : null;
    if (!planId) throw fail(400, "bad_plan", "Please pick a plan.");
    const via = VIAS.find((v) => v === b.via);
    if (!via) throw fail(400, "bad_via", "Please pick how you sent the money.");
    const proof = typeof b.proof === "string" ? b.proof : "";
    if (!/^data:image\/(jpeg|png|webp);base64,[A-Za-z0-9+/=]+$/.test(proof)) throw fail(400, "bad_proof", "Please add a screenshot of your payment.");
    if (proof.length > PROOF_MAX) throw fail(413, "big_proof", "That picture is too large. Please try a smaller screenshot.");
    // Screenshots are kept in the database, so uploads are also bounded per network address, whatever the account.
    await rateLimit(db, `transfer:ip:${clientIp(request)}`, 8, DAY);
    const u = await userById(db, s.user_id);
    if (!u) throw fail(401, "signed_out", "Please sign in.");
    if (u.plan !== "free" && u.plan_expires_at === null) throw fail(409, "lifetime", "Your account already has lifetime access.");
    const now = Date.now();
    const recent = await db.prepare("SELECT sum(status = 'pending') AS waiting, count(*) AS today FROM transfers WHERE user_id = ? AND created_at > ?").bind(u.id, now - DAY).first<{ waiting: number | null; today: number }>();
    if ((recent?.waiting ?? 0) >= 2) throw fail(429, "waiting", "We are already checking a payment from you. Your plan opens as soon as it is approved.");
    if ((recent?.today ?? 0) >= 5) throw fail(429, "too_many", "That's a lot of uploads for one day. Please message support.");
    // The same screenshot sent again (by this account or another) is the same payment: it is already being checked.
    const seen = await db.prepare("SELECT user_id, status FROM transfers WHERE proof = ? LIMIT 1").bind(proof).first<{ user_id: string; status: string }>();
    if (seen) throw fail(409, "same_proof", seen.user_id === u.id ? "We already have this screenshot from you. Your plan opens as soon as it is checked." : "This screenshot was already sent for another account. Please send the screenshot of your own payment.");
    const amount = priceFor(planId, u.plan, tableOf(u));
    const id = `tr_${crypto.randomUUID().replace(/-/g, "").slice(0, 16)}`;
    await db.prepare("INSERT INTO transfers (id, user_id, plan, amount, via, reference, proof, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?)")
      .bind(id, u.id, planId, amount, via, str(b.reference, 80), proof, now).run();
    // Tell the support inbox there is a payment to check. Never fails the upload.
    if (mailConfigured(env)) {
      const m = messageEmail("A payment to check", `${u.name || "A student"} (${u.email ?? u.phone ?? u.id}) says they sent Rs ${amount.toLocaleString("en-GB")} for ${plans[planId].name} by ${VIA_NAMES[via]}.`, "Open payments", `${origin}/admin/payments`, site.name);
      await sendMail(env, env.SUPPORT_EMAIL ?? site.supportEmail, `Payment to check · Rs ${amount.toLocaleString("en-GB")}`, m.text, m.html).catch((e) => console.error("transfer email failed", e));
    }
    return json({ id });
  },

  /* ---------- Admin: /admin/payments ---------- */

  "GET /api/admin/transfers": async ({ request, db }) => {
    await requireRole({ db, request }, ["admin"]);
    const status = new URL(request.url).searchParams.get("status");
    const want = status === "approved" || status === "rejected" ? status : "pending";
    const [list, counts] = await db.batch([
      db.prepare(
        `SELECT t.id, t.user_id, t.plan, t.amount, t.via, t.reference, t.status, t.note, t.created_at, t.decided_at,
                u.name, u.email, u.phone, u.plan AS user_plan, u.plan_expires_at, u.id IS NULL AS gone, d.name AS decided_name,
                -- Another upload from the same student for the same amount within a day: possibly the same money twice.
                (SELECT count(*) FROM transfers x WHERE x.user_id = t.user_id AND x.id != t.id AND x.amount = t.amount
                   AND x.status != 'rejected' AND abs(x.created_at - t.created_at) < 86400000) AS twins
         FROM transfers t LEFT JOIN users u ON u.id = t.user_id LEFT JOIN users d ON d.id = t.decided_by
         WHERE t.status = ? ORDER BY t.user_id, t.created_at ${want === "pending" ? "ASC" : "DESC"} LIMIT 100`,
      ).bind(want),
      db.prepare("SELECT status, count(*) AS n FROM transfers GROUP BY status"),
    ]);
    return json({ transfers: list!.results, counts: Object.fromEntries((counts!.results as { status: string; n: number }[]).map((r) => [r.status, r.n])) });
  },

  /* The screenshot, fetched only when the admin opens it. */
  "GET /api/admin/transfers/proof": async ({ request, db }) => {
    await requireRole({ db, request }, ["admin"]);
    const row = await db.prepare("SELECT proof FROM transfers WHERE id = ?").bind(new URL(request.url).searchParams.get("id") ?? "").first<{ proof: string }>();
    if (!row) throw fail(404, "not_found", "That payment wasn't found.");
    return json({ proof: row.proof });
  },

  /* Undo an approval made in the last 15 minutes: the days it added come off again and the payment goes back to
     waiting. For a slip of the finger, not for refunds. */
  "POST /api/admin/transfers/undo": async ({ request, db }) => {
    const me = await requireRole({ db, request }, ["admin"]);
    const b = await body(request);
    const t = await db.prepare("SELECT id, user_id, plan, amount, status, decided_at FROM transfers WHERE id = ?").bind(str(b.id, 64)).first<{ id: string; user_id: string; plan: PlanId; amount: number; status: string; decided_at: number | null }>();
    if (!t) throw fail(404, "not_found", "That payment wasn't found.");
    const now = Date.now();
    if (t.status !== "approved" || !t.decided_at || now - t.decided_at > 15 * 60_000) throw fail(409, "too_late", "Only an approval from the last 15 minutes can be undone.");
    const cut = plans[t.plan].days * DAY;
    await db.batch([
      db.prepare(`UPDATE users SET
          plan = CASE WHEN plan_expires_at - ?1 <= ?2 THEN 'free' ELSE plan END,
          plan_expires_at = CASE WHEN plan_expires_at - ?1 <= ?2 THEN NULL ELSE plan_expires_at - ?1 END
        WHERE id = ?3 AND plan_expires_at IS NOT NULL`).bind(cut, now, t.user_id),
      db.prepare("DELETE FROM payments WHERE id = ?").bind(t.id),
      db.prepare("UPDATE transfers SET status = 'pending', decided_at = NULL, decided_by = NULL WHERE id = ?").bind(t.id),
      db.prepare("INSERT INTO admin_log (actor_id, action, target, detail, created_at) VALUES (?, 'payment.undo', ?, ?, ?)").bind(me.id, t.user_id, `${plans[t.plan].name} · Rs ${t.amount}`, now),
    ]);
    forgetReusedSessions();
    return json({ ok: true });
  },

  /* Approve (the plan opens, extended from its end date if one is running) or turn down with a reason. Once only. */
  "POST /api/admin/transfers/decide": async ({ env, request, db, origin }) => {
    const me = await requireRole({ db, request }, ["admin"]);
    const b = await body(request);
    const t = await db.prepare("SELECT id, user_id, plan, amount, via, status FROM transfers WHERE id = ?").bind(str(b.id, 64)).first<{ id: string; user_id: string; plan: PlanId; amount: number; via: Via; status: string }>();
    if (!t) throw fail(404, "not_found", "That payment wasn't found.");
    if (t.status !== "pending") throw fail(409, "decided", "This payment has already been decided.");
    const approve = b.approve === true;
    if (approve && !(await userById(db, t.user_id))) throw fail(409, "gone", "This account has been deleted, so there is no plan to open.");
    const note = str(b.note, 300);
    if (!approve && note.length < 3) throw fail(400, "bad_note", "Write a short reason the student will see.");
    const now = Date.now();
    const mark = db.prepare("UPDATE transfers SET status = ?, note = ?, decided_at = ?, decided_by = ? WHERE id = ? AND status = 'pending'").bind(approve ? "approved" : "rejected", approve ? "" : note, now, me.id, t.id);
    const logged = db.prepare("INSERT INTO admin_log (actor_id, action, target, detail, created_at) VALUES (?, ?, ?, ?, ?)").bind(me.id, approve ? "payment.approve" : "payment.reject", t.user_id, `${plans[t.plan].name} · Rs ${t.amount} · ${VIA_NAMES[t.via]}${approve ? "" : ` · ${note}`}`, now);
    if (approve) {
      await db.batch([
        db.prepare("INSERT OR IGNORE INTO payments (id, user_id, plan, amount, currency, method, status, created_at) VALUES (?, ?, ?, ?, 'pkr', ?, 'paid', ?)").bind(t.id, t.user_id, t.plan, t.amount, t.via, now),
        db.prepare(
          `UPDATE users SET plan = ?1,
             plan_expires_at = (CASE WHEN plan != 'free' AND plan_expires_at > ?2 THEN plan_expires_at ELSE ?2 END) + ?3
           WHERE id = ?4 AND NOT (plan != 'free' AND plan_expires_at IS NULL)
             AND EXISTS (SELECT 1 FROM payments WHERE id = ?5 AND granted_at IS NULL)`,
        ).bind(t.plan, now, plans[t.plan].days * DAY, t.user_id, t.id),
        db.prepare("UPDATE payments SET granted_at = ? WHERE id = ? AND granted_at IS NULL").bind(now, t.id),
        mark, logged,
      ]);
    } else {
      await db.batch([mark, logged]);
    }
    forgetReusedSessions();
    // Let the student know, when we can email them. Never fails the decision.
    const u = await userById(db, t.user_id);
    if (u?.email && mailConfigured(env)) {
      const until = u.plan_expires_at ? ` It runs until ${longDate(u.plan_expires_at)} and does not renew by itself.` : "";
      const m = approve
        ? messageEmail("Your plan is open", `We received your payment of Rs ${t.amount.toLocaleString("en-GB")}. Your ${planNames[t.plan]} is open now.${until}\n\nYour receipts are under Plan and billing in your account.`, "Start practicing", `${origin}/dashboard`, site.name)
        : messageEmail("We couldn't confirm your payment", `We couldn't match your payment of Rs ${t.amount.toLocaleString("en-GB")}.\n\n${note}\n\nYou can upload it again from checkout, or reply to this email.`, "Open checkout", `${origin}/checkout?plan=${t.plan}`, site.name);
      await sendMail(env, u.email, approve ? `Your ${site.name} plan is open` : `About your ${site.name} payment`, m.text, m.html, { replyTo: env.SUPPORT_EMAIL ?? site.supportEmail }).catch((e) => console.error("decision email failed", e));
    }
    return json({ ok: true });
  },
};
