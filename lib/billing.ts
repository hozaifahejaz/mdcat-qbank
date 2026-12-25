/* Plans, prices and payments as the pricing, checkout and billing screens see them. Prices come from lib/site.ts.
   Cards are paid through Whop (server/pay.ts) once its key is set. Everything else (a bank app, Raast, JazzCash,
   Easypaisa) is a transfer to our bank account: the student uploads a screenshot and an admin approves it. */
import { api } from "@/lib/api";
import { planPrices } from "@/lib/prices";
import { prices } from "@/lib/site";
import type { StudentUser } from "@/lib/user";

/* "season" is the 3-month plan. The id is the one the accounts table has always used for the longer plan. */
export type PlanId = Exclude<StudentUser["plan"], "free" | "trial" | "bundle">;
export type Method = "card" | "transfer";
/* How a transfer was sent. */
export type Via = "bank" | "raast" | "jazzcash" | "easypaisa";
export const vias: { id: Via; name: string }[] = [
  { id: "bank", name: "Bank app" },
  { id: "raast", name: "Raast" },
  { id: "jazzcash", name: "JazzCash" },
  { id: "easypaisa", name: "Easypaisa" },
];

const rs = (s: string) => Number(s.replace(/,/g, ""));
export const money = (n: number) => `Rs ${n.toLocaleString("en-GB")}`;

export const renewOff = prices.renewOff;
/* What a plan costs when it's a renewal, to the rupee below (Rs 1,999 -> Rs 1,499). */
export const renewPrice = (price: number) => Math.floor(price * (100 - renewOff) / 100);
/* A student renews when they hold a paid plan, or held one that has ended (the server decides the price the same way). */
export const isRenewal = (u: Pick<StudentUser, "plan" | "endedPlan">) => u.plan === "season" || u.plan === "monthly" || !!u.endedPlan;

export const plans: Record<PlanId, { name: string; short: string; price: number; days: number; per: string; blurb: string }> = {
  season: { name: "3 months", short: "3 months", price: rs(prices.three), days: 90, per: "for 90 days", blurb: `One payment for 90 days, with no automatic charges. Renew for ${renewOff}% less` },
  monthly: { name: "1 month", short: "1 month", price: rs(prices.monthly), days: 30, per: "for 30 days", blurb: `One payment for 30 days, with no automatic charges. Renew for ${renewOff}% less` },
};

/* The plans with this account's prices: doctors pay per exam (lib/prices.ts), everyone else the pre-medical prices. */
export function plansFor(u: { area?: string | null; exams?: string[] }): typeof plans {
  const p = planPrices(u.area, u.exams ?? []);
  return { season: { ...plans.season, price: p.season }, monthly: { ...plans.monthly, price: p.monthly } };
}

/* What the free plan gives, in the same words everywhere. */
export const freeItems = ["7 days of full access", "Then 100 free questions", "Every answer explained"];
export const paidItems = ["The full question bank, every chapter", "MDCAT, NUMS and AKU banks", "Full-length timed mocks", "Past papers", "My mistakes and bookmarks"];
export const doctorItems = ["Every question in your exams' banks", "Five-option questions like the real papers", "Paper-by-paper timed mocks", "Every answer explained", "My mistakes and bookmarks"];
export const paidItemsFor = (u: { area?: string | null }) => (u.area === "doctors" ? doctorItems : paidItems);

export const methodNames: Record<Method, string> = {
  card: "Debit or credit card",
  transfer: "Bank transfer, Raast, JazzCash or Easypaisa",
};
/* How a receipt says it was paid. */
export const paidWith: Record<string, string> = { card: "Card", bank: "Bank transfer", raast: "Raast", jazzcash: "JazzCash", easypaisa: "Easypaisa" };

/* "pending" is a transfer we are still checking, "rejected" one we could not match (note says why). */
export type Receipt = { id: string; date: string; item: string; method: string; amount: number; status: "paid" | "pending" | "refunded" | "rejected"; note?: string };

export async function getReceipts(_user: StudentUser): Promise<Receipt[]> {
  try {
    return (await api<{ receipts: Receipt[] }>("/api/pay/receipts")).receipts;
  } catch {
    return [];
  }
}

/* Which ways to pay are switched on in the live site. */
export type PayConfig = { card: boolean; transfer: boolean; failed?: boolean };
let configPromise: Promise<PayConfig> | null = null;
/* A failed request is never kept: "couldn't load" is not "closed", and the next call asks again. */
export const payConfig = (fresh = false): Promise<PayConfig> => {
  if (fresh) configPromise = null;
  return (configPromise ??= api<{ card: boolean; transfer?: boolean }>("/api/pay/config").then((c) => ({ card: c.card, transfer: !!c.transfer }), () => {
    configPromise = null;
    return { card: false, transfer: false, failed: true };
  }));
};
export const cardOpen = () => payConfig().then((c) => c.card);

/* The bank account to send a transfer to, and what each plan costs this account today. */
export type TransferInfo = { account: { bank: string; title: string; number: string; iban: string }; amounts: Record<PlanId, number>; waiting: number };
export const getTransferInfo = () => api<TransferInfo>("/api/pay/transfer");
export const sendTransfer = (t: { plan: PlanId; via: Via; reference: string; proof: string }) => api<{ id: string }>("/api/pay/transfer", { body: t });

/* A screenshot made small enough to send: at most 1400 px on its long side, as a JPEG, squeezed harder until it fits. */
export async function shrinkPicture(file: File, max = 480_000): Promise<string> {
  const url = URL.createObjectURL(file);
  try {
    const img = await new Promise<HTMLImageElement>((ok, bad) => {
      const i = new Image();
      i.onload = () => ok(i);
      i.onerror = () => bad(new Error("That file isn't a picture we can read. Please use a screenshot or photo."));
      i.src = url;
    });
    let side = 1400;
    let quality = 0.8;
    for (let n = 0; n < 6; n++) {
      const k = Math.min(1, side / Math.max(img.naturalWidth, img.naturalHeight));
      const canvas = document.createElement("canvas");
      canvas.width = Math.max(1, Math.round(img.naturalWidth * k));
      canvas.height = Math.max(1, Math.round(img.naturalHeight * k));
      const g = canvas.getContext("2d")!;
      g.fillStyle = "#fff";
      g.fillRect(0, 0, canvas.width, canvas.height);
      g.drawImage(img, 0, 0, canvas.width, canvas.height);
      const out = canvas.toDataURL("image/jpeg", quality);
      if (out.length <= max) return out;
      side = Math.round(side * 0.8);
      quality = Math.max(0.5, quality - 0.08);
    }
    throw new Error("That picture is too large. Please crop it to the payment details and try again.");
  } finally {
    URL.revokeObjectURL(url);
  }
}

/* The payment page for a plan. The browser goes there and Whop sends it back to /account/billing. */
export const startCardPayment = (plan: PlanId) => api<{ url: string }>("/api/pay/start", { body: { plan } }).then((r) => r.url);

/* Back from the payment page: opens the plan straight away if the payment went through. */
export const confirmPayment = (payment: string) => api<{ paid: boolean }>("/api/pay/confirm", { body: { payment } });
