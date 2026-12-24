import { describe, expect, it } from "vitest";
import type { Env } from "../env";
import { covers, priceFor, signed } from "../pay";

const SECRET = "ws_test_secret_value";

async function sign(id: string, ts: string, raw: string, secret = SECRET) {
  const key = await crypto.subtle.importKey("raw", new TextEncoder().encode(secret), { name: "HMAC", hash: "SHA-256" }, false, ["sign"]);
  const mac = new Uint8Array(await crypto.subtle.sign("HMAC", key, new TextEncoder().encode(`${id}.${ts}.${raw}`)));
  return `v1,${btoa(String.fromCharCode(...mac))}`;
}
const env = { WHOP_WEBHOOK_SECRET: SECRET } as Env;
const req = (h: Record<string, string>) => new Request("https://markhorprep.com/api/pay/whop", { method: "POST", headers: h });

describe("Whop payments", () => {
  it("opens a plan only when the money charged covers it", () => {
    const pkr = (amount: string) => ({ currency: "pkr", subtotal: { amount, currency: "pkr" }, total: { amount, currency: "pkr" } });
    expect(covers(pkr("1999.00"), "season", 1999)).toBe(true);
    expect(covers(pkr("1499.00"), "season", 1499)).toBe(true); // a renewal
    expect(covers(pkr("799.00"), "season", 1999)).toBe(false); // the cheaper plan's money
    expect(covers(pkr("10.00"), "monthly", 799)).toBe(false);
    expect(covers({ currency: "usd", total: { amount: "1999", currency: "usd" } }, "season", 1999)).toBe(false);
    expect(covers(pkr("1999.00"), "season", 5)).toBe(false); // a note that names too little
    expect(covers({}, "monthly", 799)).toBe(true); // no amount reported: judged on the note
  });

  it("charges the plan price, less the renewal discount while a paid plan runs", () => {
    expect(priceFor("monthly", "free")).toBe(799);
    expect(priceFor("season", "free")).toBe(1999);
    expect(priceFor("season", "season")).toBe(1499);
    expect(priceFor("monthly", "monthly")).toBe(599);
    expect(priceFor("monthly", "trial")).toBe(799); // the free trial is not a paid plan: no renewal price
    expect(priceFor("season", "bundle")).toBe(1999);
  });

  it("lets in a webhook signed with the secret and turns away anything else", async () => {
    const raw = JSON.stringify({ type: "payment.succeeded", data: { id: "pay_abc" } });
    const ts = String(Math.floor(Date.now() / 1000));
    const good = await sign("msg_1", ts, raw);
    expect(await signed(env, req({ "webhook-id": "msg_1", "webhook-timestamp": ts, "webhook-signature": good }), raw)).toBe(true);
    expect(await signed(env, req({ "webhook-id": "msg_1", "webhook-timestamp": ts, "webhook-signature": good }), raw + " ")).toBe(false);
    const other = await sign("msg_1", ts, raw, "ws_someone_else");
    expect(await signed(env, req({ "webhook-id": "msg_1", "webhook-timestamp": ts, "webhook-signature": other }), raw)).toBe(false);
    const old = String(Math.floor(Date.now() / 1000) - 3600);
    expect(await signed(env, req({ "webhook-id": "msg_1", "webhook-timestamp": old, "webhook-signature": await sign("msg_1", old, raw) }), raw)).toBe(false);
  });
});
