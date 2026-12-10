import { Children, isValidElement } from "react";
import Ahead, { AheadReading } from "@/components/Ahead";
import { ClosePanel, Waves } from "@/components/guide/GuideFrame";
import { ToolHero } from "@/components/public/Drawn";
import { PublicFooter, PublicNav } from "@/components/public/Frame";
import type { TrackId } from "@/lib/catalogue";
import { type Crumb, crumbData, ld } from "@/lib/public";
import { signupHref } from "@/lib/exams";
import "@/app/home.css";
import "@/app/guide.css";

export { PublicFooter, PublicNav };

/* The frame of a public study page, in the home page's style since 2026-12-01: the shared bar, the page's head centred
   in a band with the waves along its foot, the page in centred sections, the blue closing panel and the shared footer.
   The head is the page's first child when that is a <header className="pub-head"> or a ToolHero, so the pages pass
   their content as before. Plain HTML with no script of its own, so it reads the same to a person and a crawler; the
   build then ships it without the framework's script (scripts/build-light.mjs). The trail is not shown (Huzaifa
   2026-12-01) but stays in the page data for search engines. A page with a live part passes plain={false}. */
/* area: a page about another area's exams (the doctors' pages) gets that area's footer. close: the closing panel's own
   heading and line. */
export default function Shell({ trail, children, cta = true, article = false, plain = true, area, close }: { trail: Crumb[]; children: React.ReactNode; cta?: boolean; article?: boolean; plain?: boolean; area?: TrackId; close?: { title: React.ReactNode; text?: string } }) {
  // A page about one test sends its visitor into sign-up with that test already picked (lib/exams.ts).
  const here = trail.at(-1)?.href ?? "";
  const exam = /^\/mdcat(\/|$)/.test(here) ? "mdcat" : here.startsWith("/nums-mdcat") ? "nums" : here.startsWith("/aku-test") ? "aku" : undefined;
  const start = exam ? signupHref({ area: "medical", exam }) : "/signup";
  const { head, rest } = splitHead(children);
  return (
    <div className={`x3 hm gd pub${article ? " pub-article" : ""}`} id="top" data-plain={plain ? "1" : undefined}>
      <PublicNav start={start} />
      {head && (
        <section className="hm-hero gd-hero pub-hero">
          <div className="x3-wrap hm-herowrap">{head}</div>
          <Waves />
        </section>
      )}
      <main className={`x3-wrap pub-main${head ? " under-hero" : ""}`}>
        {rest}
      </main>
      {cta && <ClosePanel href={start} title={close?.title} text={close?.text} />}
      <PublicFooter area={area} />
      <Ahead />
      <AheadReading />
      {trail.length > 1 && <script type="application/ld+json" dangerouslySetInnerHTML={ld(crumbData(trail))} />}
    </div>
  );
}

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
