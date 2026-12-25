import { Children, isValidElement } from "react";
import { Source_Serif_4 } from "next/font/google";
import Ahead, { AheadReading } from "@/components/Ahead";
import { ToolHero } from "@/components/public/Drawn";
import { PublicFooter, PublicNav } from "@/components/public/Frame";
import type { TrackId } from "@/lib/catalogue";
import { type Crumb, crumbData, ld } from "@/lib/public";
import { signupHref } from "@/lib/exams";
import BookToc from "@/components/public/BookToc";
import { AdPlace, AdsScript } from "@/components/public/Ads";
import { adsOn } from "@/lib/ads";
import "@/app/home.css";
import "@/app/guide.css";
import "@/app/book.css";

export { PublicFooter, PublicNav };

/* The reading face of the study pages (design 1, "Open book", Huzaifa 2026-12-14): the notes, answers and guides are
   set in a serif; titles, numbers, tables and buttons stay in the site's sans. Not preloaded: the build put its two
   files (about 100 KB) at the top of every public page, the home page included, where they held back the heading on
   slow phones. The serif text shows in the matched fallback first and changes over when the file arrives. */
const serif = Source_Serif_4({ subsets: ["latin"], weight: ["400", "600"], style: ["normal", "italic"], variable: "--font-serif", display: "swap", preload: false });

/* The frame of a public study page since 2026-12-14 ("Open book"): the shared bar, then the page as one reading
   column with its head at the top, a contents list on the left that follows the reader (one bar under the site bar
   on a phone), a margin on the right for the short notes that belong beside the text, a quiet closing line and the
   shared footer. The head is the page's first child when that is a <header className="pub-head">, a ToolHero or a
   component marked pageHead, so the pages pass their content as before. Plain HTML; the contents list is filled by
   the small script at the end from the page's own section headings (on a page with a live part, once the page has
   come to life, by BookToc), so it never disagrees with them. The trail is
   not shown (Huzaifa 2026-12-01) but stays in the page data for search engines. A page with a live part passes
   plain={false}. */
/* area: a page about another area's exams (the doctors' pages) gets that area's footer. close: the closing line's own
   heading and text. */
export default function Shell({ trail, children, cta = true, article = false, plain = true, area, close }: { trail: Crumb[]; children: React.ReactNode; cta?: boolean; article?: boolean; plain?: boolean; area?: TrackId; close?: { title: React.ReactNode; text?: string } }) {
  // A page about one test sends its visitor into sign-up with that test already picked (lib/exams.ts).
  const here = trail.at(-1)?.href ?? "";
  const exam = /^\/mdcat(\/|$)/.test(here) ? "mdcat" : here.startsWith("/nums-mdcat") ? "nums" : here.startsWith("/aku-test") ? "aku" : undefined;
  const start = exam ? signupHref({ area: "medical", exam }) : "/signup";
  const { head, rest } = splitHead(children);
  return (
    <Book start={start} area={area} trail={trail} plain={plain} className={article ? "pub-article" : undefined}
      end={cta ? <BookEnd href={start} title={close?.title} text={close?.text} /> : null}>
      {head && <div className="bk-head">{head}</div>}
      {rest}
    </Book>
  );
}

/* The book frame itself, shared by the study pages (Shell) and the guides. A free page (lib/ads.ts) carries up to two
   ad places: one before its third section (plain pages only, since that one is moved once the page is read in) and
   one before its closing line. */
export function Book({ children, start = "/signup", area, trail, plain = true, end, className }: { children: React.ReactNode; start?: string; area?: TrackId; trail: Crumb[]; plain?: boolean; end?: React.ReactNode; className?: string }) {
  const ads = adsOn(trail.at(-1)?.href ?? "");
  return (
    <div className={`x3 hm gd pub bk ${serif.variable}${className ? ` ${className}` : ""}`} id="top" data-plain={plain ? "1" : undefined} data-ads={ads ? "1" : undefined}>
      <PublicNav start={start} />
      <div className="bk-bar" data-bk-bar>
        <button type="button" data-bk-open aria-expanded="false"><span>On this page<b data-bk-cur /></span><i aria-hidden="true" /></button>
        <ol data-bk-list />
      </div>
      <div className="bk-wrap">
        <nav className="bk-rail" aria-label="On this page"><b>On this page</b><ol data-bk-toc /></nav>
        <main className="pub-main bk-main">
          {children}
          {ads && plain && <AdPlace at="mid" />}
          {ads && <AdPlace at="end" />}
          {end}
        </main>
      </div>
      <PublicFooter area={area} />
      <Ahead />
      <AheadReading />
      {trail.length > 1 && <script type="application/ld+json" dangerouslySetInnerHTML={ld(crumbData(trail))} />}
      <script dangerouslySetInnerHTML={{ __html: TOC }} />
      {!plain && <BookToc />}
      {ads && <AdsScript />}
    </div>
  );
}

/* The line that closes a page: what the full bank gives, and the button. */
export function BookEnd({ href = "/signup", title, text = "7 days of full access free, then 100 questions free, each with a full explanation. No card needed." }: { href?: string; title?: React.ReactNode; text?: string }) {
  return (
    <section className="bk-end" data-nosnippet data-notoc>
      <div>
        <p className="bk-end-t">{title ?? "Practice with a free account."}</p>
        <p>{text}</p>
      </div>
      <a className="x3-btn x3-blue x3-big" href={href}>Start free</a>
    </section>
  );
}

/* Fills the contents list (rail and phone bar) from the page's section headings, gives each heading an id, and marks
   the section being read. A page with fewer than two sections shows no list. */
const TOC = `(function(){var s=document.currentScript,me=s&&s.closest(".bk");function run(root){if(!root||root.dataset.toc)return;root.dataset.toc=1;
var m=root.querySelector(".bk-main"),seen={},hs=[].slice.call(m.querySelectorAll("h2,[data-toc-label]")).filter(function(h){return (h.dataset.tocLabel||h.textContent.trim())&&(h.dataset.tocLabel||!h.closest(".qz,.bk-side,.sd-side,.bk-end,[data-notoc],details:not(.fold),.pub-box,.tl-hero"))});
if(hs.length<2)return;root.classList.add("bk-toc");
function esc(t){return t.replace(/[&<>"]/g,function(c){return{"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;"}[c]})}
var items=hs.map(function(h,i){var t=(h.dataset.tocLabel||h.textContent).replace(/\\s+/g," ").trim();if(!h.id){var id=t.toLowerCase().replace(/[^a-z0-9]+/g,"-").replace(/^-|-$/g,"")||"part";while(seen[id]||document.getElementById(id))id+="-"+(i+1);h.id=id}seen[h.id]=1;return{h:h,t:t}});
var html=items.map(function(x){return'<li><a href="#'+x.h.id+'">'+esc(x.t)+"</a></li>"}).join("");
var toc=root.querySelector("[data-bk-toc]"),list=root.querySelector("[data-bk-list]"),cur=root.querySelector("[data-bk-cur]"),bar=root.querySelector("[data-bk-bar]"),btn=root.querySelector("[data-bk-open]");
toc.innerHTML=html;list.innerHTML=html;cur.textContent=items[0].t;
function mark(id){[].forEach.call(root.querySelectorAll("[data-bk-toc] a,[data-bk-list] a"),function(a){a.classList.toggle("on",a.getAttribute("href")==="#"+id)});var x=items.filter(function(i){return i.h.id===id})[0];if(x)cur.textContent=x.t}
function close(){bar.classList.remove("open");btn.setAttribute("aria-expanded","false")}
btn.addEventListener("click",function(){var o=bar.classList.toggle("open");btn.setAttribute("aria-expanded",o?"true":"false")});
function unfold(id){var h=document.getElementById(id),d=h&&h.closest("details.fold");if(d)d.open=true}
root.addEventListener("click",function(e){var a=e.target.closest("[data-bk-toc] a,[data-bk-list] a");if(a){unfold(a.getAttribute("href").slice(1));close()}});if(location.hash)unfold(decodeURIComponent(location.hash.slice(1)));
document.addEventListener("keydown",function(e){if(e.key==="Escape")close()});
mark(items[0].h.id);
var on="",due=0;function read(){due=0;var line=Math.max(150,innerHeight*.25),now=items[0],end=innerHeight+scrollY>=document.documentElement.scrollHeight-4;items.forEach(function(x){var r=x.h.getBoundingClientRect();if((r.width||r.height)&&(r.top<=line||end&&r.top<innerHeight))now=x});if(now.h.id!==on)mark(on=now.h.id)}
function later(){if(!due)due=requestAnimationFrame(read)}
addEventListener("scroll",later,{passive:true});addEventListener("resize",later);later();
}window.__bkToc=run;if(me&&me.dataset.plain)run(me);})();`;

type El = React.ReactElement<{ className?: string; children?: React.ReactNode }>;
const isHead = (n: React.ReactNode): n is El => isValidElement(n) && (n.type === ToolHero || (typeof n.type === "function" && (n.type as { pageHead?: boolean }).pageHead === true) || (n.type === "header" && (n.props as { className?: string }).className === "pub-head"));

/* Takes the page's head out of its content. A tool page wraps everything in <div className="tl">, head first, so the
   head moves out in a wrapper of its own and the rest stays in one. */
function splitHead(children: React.ReactNode): { head: React.ReactNode; rest: React.ReactNode } {
  const parts = Children.toArray(children);
  const [first, ...others] = parts;
  if (isHead(first)) return { head: first, rest: others };
  if (isValidElement(first) && (first as El).props.className === "tl") {
    const [inner, ...after] = Children.toArray((first as El).props.children);
    if (isHead(inner)) return { head: <div className="tl">{inner}</div>, rest: [<div key="tl" className="tl">{after}</div>, ...others] };
  }
  return { head: null, rest: parts };
}
