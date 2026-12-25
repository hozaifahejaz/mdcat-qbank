import { Children, cloneElement, createElement, Fragment, isValidElement, type ReactElement, type ReactNode } from "react";
import Ahead, { AheadReading } from "@/components/Ahead";
import { PublicFooter, PublicNav } from "@/components/public/Frame";
import { type Crumb, crumbData, data, ld, slug as pslug } from "@/lib/public";

/* The frame of the guides (/guides and /guides/<slug>), redone 2026-12-01 in the home page's style: a centred head
   with the waves along its foot, then the page, a blue closing panel and the shared footer. No trail on screen (it
   stays in the page data for search engines) and no script of its own (data-plain). Styles: app/guide.css (gd-*). */

export const Arrow = () => (
  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6" /></svg>
);

export const Waves = () => (
  <svg className="hm-waves" viewBox="0 0 1440 200" preserveAspectRatio="none" aria-hidden="true">
    <path d="M0 120 C 200 80 340 40 520 60 S 820 150 1000 110 S 1280 30 1440 60" />
    <path d="M0 150 C 220 120 360 90 540 105 S 840 180 1020 145 S 1290 80 1440 105" />
    <path d="M0 185 C 240 165 380 140 560 150 S 860 200 1040 180 S 1300 130 1440 150" />
  </svg>
);

/* The words inside a piece of page, for the reading time and the section names. */
export function textOf(node: ReactNode): string {
  if (node == null || typeof node === "boolean") return "";
  if (typeof node === "string" || typeof node === "number") return String(node);
  if (Array.isArray(node)) return node.map(textOf).join(" ");
  if (isValidElement(node)) return ` ${textOf((node.props as { children?: ReactNode }).children)} `;
  return "";
}

export const readMinutes = (body: ReactNode) => Math.max(1, Math.ceil(textOf(body).split(/\s+/).filter(Boolean).length / 200));

const slug = (s: string) => s.toLowerCase().replace(/[^a-z0-9]+/g, " ").trim().replace(/ /g, "-");

/* Gives each section heading of a guide an id, so the list of sections can link to it, and puts `insert` just before
   section number `before` (counted from 1), or at the end when the guide is shorter. */
export function withSections(body: ReactNode, insert?: ReactNode, before = 3): { body: ReactNode; sections: { id: string; name: string }[] } {
  const sections: { id: string; name: string }[] = [];
  const top = isValidElement(body) && body.type === Fragment ? (body.props as { children?: ReactNode }).children : body;
  let placed = !insert;
  const out: ReactNode[] = [];
  Children.forEach(top, (child) => {
    if (isValidElement(child) && child.type === "h2") {
      const name = textOf(child).replace(/\s+/g, " ").trim();
      const id = slug(name);
      sections.push({ id, name });
      if (!placed && sections.length === before) { out.push(insert); placed = true; }
      out.push(cloneElement(child as ReactElement<{ id?: string }>, { id }));
    } else out.push(child);
  });
  if (!placed) out.push(insert);
  return { body: createElement(Fragment, null, ...out), sections };
}

/* One question from the free set by its id, with the chapter it comes from. */
export function freeQuestion(id?: string) {
  if (!id) return undefined;
  for (const [subject, chapters] of Object.entries(data.chapters)) {
    for (const [chapter, c] of Object.entries(chapters)) {
      const q = c.samples.find((x) => x.id === id);
      if (q) return { q, subject, chapter, href: `/mdcat/${pslug(subject)}/${pslug(chapter)}` };
    }
  }
  return undefined;
}

/* A title with a colon reads as two lines: the subject large, what the guide gives under it in green. */
export function titleParts(title: string): [string, string?] {
  const i = title.indexOf(": ");
  if (i < 0) return [title];
  const rest = title.slice(i + 2);
  return [title.slice(0, i), rest.charAt(0).toUpperCase() + rest.slice(1)];
}

/* The blue panel that closes a public page, above the footer. */
export function ClosePanel({ href = "/signup", title, text = "7 days of full access free, then 100 questions free, each with a full explanation. No card needed." }: { href?: string; title?: React.ReactNode; text?: string }) {
  return (
    <section className="gd-close">
      <div className="x3-wrap">
        <div className="gd-panel" data-nosnippet>
          <h2>{title ?? <>Practice with<br />a free account.</>}</h2>
          <p>{text}</p>
          <a className="x3-btn x3-white x3-big" href={href}>Start free</a>
        </div>
      </div>
    </section>
  );
}

export default function GuideFrame({ trail, children }: { trail: Crumb[]; children: ReactNode }) {
  return (
    <div className="x3 hm gd" id="top" data-plain="1">
      <PublicNav />
      <main>{children}</main>
      <ClosePanel />
      <PublicFooter />
      <Ahead />
      <AheadReading />
      {trail.length > 1 && <script type="application/ld+json" dangerouslySetInnerHTML={ld(crumbData(trail))} />}
    </div>
  );
}
