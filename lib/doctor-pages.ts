import type { Metadata } from "next";
import { isOnSite } from "@/lib/on-site";
import { pageMeta } from "@/lib/public-meta";

/* The doctors' exam pages (/pget, /fcps-part-1). They are built either way, but while lib/on-site.ts keeps the
   doctors area off they ask search engines to stay away and public/_redirects sends their addresses to the home
   page. Switching the area on lists them in the sitemap; then drop their lines from public/_redirects. */
export const doctorsOn = isOnSite("doctors");
export const CHECKED = "7 December 2026";

export function doctorMeta(m: { title: string; description: string; path: string }): Metadata {
  const meta = pageMeta({ ...m, updated: "2026-12-07" });
  return doctorsOn ? meta : { ...meta, alternates: {}, robots: { index: false, follow: false } };
}
