import { describe, expect, it } from "vitest";
import { type Raw, botWhy, sumDay } from "../visits";

const view = (o: Partial<Raw>): Raw => ({
  day: "2026-12-14", created_at: 0, visitor: "a", path: "/", referrer: "", campaign: "", country: "PK", region: "", city: "",
  device: "phone", os: "Android", browser: "Chrome", net: "", signed_in: 0, bot: "", ...o,
});

describe("sumDay", () => {
  it("counts each visitor once under their first source and first page", () => {
    const s = sumDay([
      view({ created_at: 3, path: "/mdcat" }),
      view({ created_at: 1, path: "/guides/x", referrer: "google.com" }),
      view({ created_at: 2, path: "/signup" }),
      view({ visitor: "b", created_at: 5, path: "/" }),
    ]);
    expect(s.visitors).toBe(2);
    expect(s.views).toBe(4);
    expect(s.dims.referrer.get("google.com")).toEqual({ visitors: 1, views: 3 });
    expect(s.dims.referrer.get("")).toEqual({ visitors: 1, views: 1 });
    expect(s.dims.entry.get("/guides/x")?.visitors).toBe(1);
    expect(s.dims.entry.get("/mdcat")).toBeUndefined();
    expect(s.single).toBe(1);
  });
  it("leaves bots out of every number but the kept-out count", () => {
    const s = sumDay([view({}), view({ visitor: "z", bot: "server", country: "CN" }), view({ visitor: "y", bot: "server" })]);
    expect(s.visitors).toBe(1);
    expect(s.views).toBe(1);
    expect(s.bots).toBe(2);
    expect(s.dims.country.has("CN")).toBe(false);
    expect(s.dims.bot.get("server")?.visitors).toBe(2);
  });
  it("traces a sign-up to the visitor's source and first page", () => {
    const s = sumDay([view({ referrer: "facebook.com", path: "/mdcat" }), view({ created_at: 9, path: "/signup" })], [{ visitor: "a", goal: "signup" }, { visitor: "q", goal: "signup" }]);
    expect(s.signups).toBe(2);
    expect(s.dims.signup_source.get("facebook.com")?.visitors).toBe(1);
    expect(s.dims.signup_entry.get("/mdcat")?.visitors).toBe(1);
    expect(s.dims.signup_source.get("")?.visitors).toBe(1);
  });
});

describe("botWhy", () => {
  const chrome = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36";
  const android = "Mozilla/5.0 (Linux; Android 14; SM-A155F) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36";
  const req = (h: Record<string, string>) => new Request("https://markhorprep.com/api/visit", { headers: h });
  const human = { "accept-language": "en-US,en;q=0.9", "sec-ch-ua": '"Chromium";v="131"' };
  const pk = { asn: 17557, org: "Pakistan Telecommunication Company Limited", country: "PK" };
  it("lets an ordinary visitor through", () => {
    expect(botWhy(req(human), chrome, false, pk)).toBe("");
    expect(botWhy(req({ "accept-language": "ur-PK" }), android, false, { asn: 59257, org: "China Mobile Pak", country: "PK" })).toBe("");
  });
  it("keeps out servers, driven browsers, and browsers missing what real ones send", () => {
    expect(botWhy(req(human), chrome, false, { asn: 37963, org: "Hangzhou Alibaba Advertising Co.,Ltd.", country: "CN" })).toBe("server");
    expect(botWhy(req(human), chrome, false, { asn: 99999, org: "Some Hosting Ltd", country: "BR" })).toBe("server");
    expect(botWhy(req(human), chrome, true, pk)).toBe("auto");
    expect(botWhy(req({ "sec-ch-ua": "x" }), chrome, false, pk)).toBe("lang");
    expect(botWhy(req({ "accept-language": "en" }), chrome, false, pk)).toBe("fake");
  });
  it("leaves Cloudflare's own network alone, as WARP carries people", () => {
    expect(botWhy(req(human), chrome, false, { asn: 13335, org: "Cloudflare, Inc.", country: "PK" })).toBe("");
  });
});
