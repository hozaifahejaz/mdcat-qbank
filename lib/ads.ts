/* Google AdSense on the free public pages only (Huzaifa 2026-12-01 and 2026-12-14). Never in the app, checkout,
   sign-in, admin, the home page, pricing or the test pages that sell the bank (/mdcat, /nums-mdcat, /aku-test,
   /pre-medical). public/ads.txt carries the same account. */
export const adsense = {
  client: "ca-pub-5939882317213151",
  /* Ad unit ids from AdSense (Ads, By ad unit). A place with no id shows nothing; the loader still runs so AdSense
     can see the site. */
  slots: { mid: "6217963831", end: "3591800497" },
};

/* The free pages that may carry ads, by the start of their address. Keep in step with the ad pages' rules in
   public/_headers, which loosen the content security policy for these addresses only. */
const free = ["/mdcat/", "/nums-mdcat/", "/aku-test/", "/guides", "/medical-colleges", "/fsc-pre-medical", "/fsc-percentage-calculator", "/ibcc-equivalence-calculator"];

export const adsOn = (path: string) => free.some((p) => (p.endsWith("/") ? path.startsWith(p) : path === p || path.startsWith(`${p}/`)));
