import type { Metadata } from "next";
import { checked } from "@/lib/public";
import { shareImage } from "@/lib/share-image";
import { site } from "@/lib/site";

/* Google cuts a title by width, not letters: about 600 pixels of 20px Arial on a computer. Widths below are Arial's,
   in thousandths of the font size; anything not listed counts as a lower-case letter. */
const ARIAL: Record<string, number> = {
  " ": 278, "!": 278, '"': 355, "'": 191, "%": 889, "&": 667, "(": 333, ")": 333, ",": 278, "-": 333, ".": 278, "/": 278,
  ":": 278, ";": 278, "?": 556, "|": 260, f: 278, i: 222, j: 222, l: 222, m: 833, r: 333, t: 278, w: 722, c: 500, k: 500,
  s: 500, v: 500, x: 500, y: 500, z: 500, A: 667, B: 667, C: 722, D: 722, E: 667, F: 611, G: 778, H: 722, I: 278, J: 500,
  K: 667, L: 556, M: 833, N: 722, O: 778, P: 667, Q: 778, R: 722, S: 667, T: 611, U: 722, V: 667, W: 944, X: 667, Y: 667, Z: 611,
};
export const titleWidth = (t: string) => Math.round([...t].reduce((n, ch) => n + (ARIAL[ch] ?? 556), 0) * 0.02);
/* Fits in a search result with room to spare. Page templates pick the longest of their titles that does. */
export const titleFits = (t: string) => titleWidth(t) <= 575;

/* A title that fits gets the site's name after it; one that doesn't drops it (the address already shows it). A long
   description stops at its last whole sentence, or failing that its last whole clause, that fits. */
const fitTitle = (title: string) => (titleFits(`${title} | ${site.name}`) ? `${title} | ${site.name}` : title);
/* The first of several descriptions, fullest first, that fits whole, so facts are never cut off by fitDescription. */
export const firstFit = (options: string[], max = 155) => options.find((d) => d.length <= max) ?? options.at(-1)!;
export function fitDescription(d: string, max = 155) {
  if (d.length <= max) return d;
  const cut = d.slice(0, max + 1);
  const stop = Math.max(cut.lastIndexOf(". "), cut.lastIndexOf("? "));
  if (stop >= 70) return cut.slice(0, stop + 1);
  /* No whole sentence fits: end at the last full clause with a full stop, which reads finished, rather than "…". */
  const clause = Math.max(cut.lastIndexOf(", "), cut.lastIndexOf("; "), cut.lastIndexOf(": "));
  if (clause >= 100) return `${cut.slice(0, clause).replace(/ (and|or|with|the|a|an)$/, "")}.`;
  return `${cut.slice(0, cut.lastIndexOf(" ", max - 1)).replace(/[,;:]$/, "")}…`;
}

/* The search details of a public page: its own title and description, its address, how it looks when shared, and
   the date its facts were last checked (scripts/build-seo.mjs reads that for the sitemap). index: false keeps a page
   that repeats another one's questions out of search while its links still count (scripts/build-seo.mjs then leaves
   it out of the sitemap too). */
export function pageMeta({ title, description, path, updated = checked, index = true }: { title: string; description: string; path: string; updated?: string; index?: boolean }): Metadata {
  const full = fitTitle(title);
  const { images, twitter } = shareImage(path, full);
  return {
    title: full,
    description: fitDescription(description),
    alternates: { canonical: path },
    /* Lets Google show the share picture large (bigger result thumbnails, Discover) and any length of snippet. */
    robots: index ? { "max-image-preview": "large", "max-snippet": -1 } : { index: false, follow: true },
    openGraph: { type: "article", siteName: site.name, title: full, description, url: path, images },
    twitter,
    other: { "last-modified": updated },
  };
}

/* The same for the plain pages (pricing, terms, privacy, refunds), which share the site's own picture and are not articles. */
export function plainMeta(title: string, description: string, path: string): Metadata {
  const full = `${title} · ${site.name}`;
  const { images, twitter } = shareImage(path, full);
  return {
    title: full,
    description: fitDescription(description),
    alternates: { canonical: path },
    openGraph: { type: "website", siteName: site.name, title: full, description, url: path, images },
    twitter,
  };
}
