import { adsense } from "@/lib/ads";

/* One ad place on a free public page (lib/ads.ts). Written as plain HTML so that what AdSense puts inside it is never
   compared with the page when a page with a live part comes to life. It takes no room until an ad fills it, so an
   empty place (no unit id yet, no ad to show, an ad blocker) leaves the page as it was. mid places move to the
   page's third section once the page is read in (AdsScript); none goes inside a question. */
export function AdPlace({ at }: { at: "mid" | "end" }) {
  const slot = adsense.slots[at];
  if (!slot) return null;
  const html = `<span class="ad-label">Advertisement</span><ins class="adsbygoogle" style="display:block" data-ad-client="${adsense.client}" data-ad-slot="${slot}" data-ad-format="auto" data-full-width-responsive="true"></ins>`;
  return <div className={`ad ad-${at}`} data-ad={at} data-nosnippet data-notoc dangerouslySetInnerHTML={{ __html: html }} />;
}

/* The AdSense loader (which also shows Google's consent message to visitors from the EEA, the UK and Switzerland),
   then a few lines that put the mid place before the page's third section (or drop it on a short page) and ask
   AdSense to fill each place. */
const PLACE = `(function(){var root=document.currentScript&&document.currentScript.closest("[data-ads]");if(!root)return;
var m=root.querySelector(".bk-main"),mid=root.querySelector('[data-ad="mid"]');
if(m&&mid){var hs=[].slice.call(m.querySelectorAll("h2")).filter(function(h){return !h.closest(".qz,details,.bk-end,.bk-side,.pub-box,[data-notoc],[data-ad]")});
var h=hs[2];if(hs.length<4||!h){mid.remove()}else{var b=h;while(b.parentElement&&b.parentElement!==m)b=b.parentElement;if(b.parentElement===m&&!b.contains(hs[1])&&!b.querySelector(".qz"))m.insertBefore(mid,b);else mid.remove()}}
[].forEach.call(root.querySelectorAll("ins.adsbygoogle"),function(){try{(window.adsbygoogle=window.adsbygoogle||[]).push({})}catch(e){}})})();`;

export function AdsScript() {
  return (
    <>
      <script async src={`https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=${adsense.client}`} crossOrigin="anonymous" />
      <script dangerouslySetInnerHTML={{ __html: PLACE }} />
    </>
  );
}
