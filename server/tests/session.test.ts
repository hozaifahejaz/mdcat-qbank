import { describe, expect, it } from "vitest";
import { sameBrowser } from "../session";

const androidChrome = "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36";
const androidChromeDesktop = "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36";
const iphoneSafari = "Mozilla/5.0 (iPhone; CPU iPhone OS 17_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.5 Mobile/15E148 Safari/604.1";
const iphoneSafariDesktop = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.5 Safari/605.1.15";
const windowsChrome = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36";
const androidFirefox = "Mozilla/5.0 (Android 14; Mobile; rv:133.0) Gecko/133.0 Firefox/133.0";

describe("sameBrowser", () => {
  it("keeps a session through a browser update", () => {
    expect(sameBrowser(androidChrome, androidChrome.replace("131.0.0.0", "132.0.0.0"))).toBe(true);
  });
  it("keeps a session when a phone asks for the desktop site and back", () => {
    expect(sameBrowser(androidChrome, androidChromeDesktop)).toBe(true);
    expect(sameBrowser(androidChromeDesktop, androidChrome)).toBe(true);
    expect(sameBrowser(iphoneSafari, iphoneSafariDesktop)).toBe(true);
  });
  it("still tells different browsers and devices apart", () => {
    expect(sameBrowser(androidChrome, windowsChrome)).toBe(false);
    expect(sameBrowser(androidChrome, androidFirefox)).toBe(false);
    expect(sameBrowser(iphoneSafari, androidChromeDesktop)).toBe(false);
  });
});
