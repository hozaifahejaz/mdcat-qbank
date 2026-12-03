import { beforeEach, describe, expect, it } from "vitest";
import { resetGoogleKeys, verifyAppleIdToken } from "../oauth";
import type { Env } from "../env";

const enc = new TextEncoder();
const b64url = (b: Uint8Array) => btoa(String.fromCharCode(...b)).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/, "");
const part = (o: unknown) => b64url(enc.encode(JSON.stringify(o)));

const env = {} as Env;

async function keyPair() {
  return (await crypto.subtle.generateKey({ name: "RSASSA-PKCS1-v1_5", modulusLength: 2048, publicExponent: new Uint8Array([1, 0, 1]), hash: "SHA-256" }, true, ["sign", "verify"])) as CryptoKeyPair;
}

async function token(k: CryptoKeyPair, claims: Record<string, unknown>, kid = "a1") {
  const head = part({ alg: "RS256", kid });
  const body = part(claims);
  const sig = new Uint8Array(await crypto.subtle.sign("RSASSA-PKCS1-v1_5", k.privateKey, enc.encode(`${head}.${body}`)));
  return `${head}.${body}.${b64url(sig)}`;
}

const good = () => ({ iss: "https://appleid.apple.com", aud: "com.markhorprep.app", sub: "000123.abc", email: "X@privaterelay.appleid.com", email_verified: "true", exp: Math.floor(Date.now() / 1000) + 600 });

describe("verifyAppleIdToken", () => {
  let k: CryptoKeyPair;
  let keys: () => Promise<JsonWebKey[]>;
  beforeEach(async () => {
    resetGoogleKeys();
    k = await keyPair();
    const pub = (await crypto.subtle.exportKey("jwk", k.publicKey)) as JsonWebKey;
    keys = async () => [{ ...pub, kid: "a1" } as unknown as JsonWebKey];
  });

  it("accepts a valid token made out to the app", async () => {
    const p = await verifyAppleIdToken(env, await token(k, good()), keys);
    expect(p).toEqual({ subject: "000123.abc", email: "x@privaterelay.appleid.com", emailVerified: true, name: "" });
  });

  it("uses the bundle ID from settings when set", async () => {
    const other = { APPLE_APP_BUNDLE_ID: "com.example.other" } as Env;
    await expect(verifyAppleIdToken(other, await token(k, good()), keys)).rejects.toMatchObject({ code: "oauth_token" });
    await expect(verifyAppleIdToken(other, await token(k, { ...good(), aud: "com.example.other" }), keys)).resolves.toMatchObject({ subject: "000123.abc" });
  });

  it("refuses the website's Services ID, a Google issuer, an old token and another key", async () => {
    await expect(verifyAppleIdToken(env, await token(k, { ...good(), aud: "com.markhorprep.web" }), keys)).rejects.toMatchObject({ code: "oauth_token" });
    await expect(verifyAppleIdToken(env, await token(k, { ...good(), iss: "https://accounts.google.com" }), keys)).rejects.toMatchObject({ code: "oauth_token" });
    await expect(verifyAppleIdToken(env, await token(k, { ...good(), exp: Math.floor(Date.now() / 1000) - 5 }), keys)).rejects.toMatchObject({ code: "oauth_token" });
    await expect(verifyAppleIdToken(env, await token(await keyPair(), good()), keys)).rejects.toMatchObject({ code: "oauth_token" });
  });
});
