import type { Metadata } from "next";
import { checked } from "@/lib/public";
import { shareImage } from "@/lib/share-image";
import { site } from "@/lib/site";

/* Search results cut a title near 60 characters and a description near 155. A long title drops the site's name (the
   address already shows it) and a long description stops at its last whole sentence, or failing that its last whole clause, that fits. */
const fitTitle = (title: string) => (`${title} | ${site.name}`.length <= 60 ? `${title} | ${site.name}` : title);
export function fitDescription(d: string, max = 158) {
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
