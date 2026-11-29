import { tracks, type Track, type TrackId } from "@/lib/catalogue";

/* The address of each area's page (app/[area]/page.tsx). Kept apart from lib/area-pages.ts so pages that run in the
   browser can link to the areas without carrying the study pages' data. */
export const areaSlugs: Record<TrackId, string> = {
  medical: "pre-medical",
  engineering: "pre-engineering",
  doctors: "doctors",
  law: "law",
  postgrad: "postgraduate",
  jobs: "jobs",
  cambridge: "o-and-a-levels",
  abroad: "study-abroad",
};

export const areaHref = (id: string) => `/${areaSlugs[id as TrackId] ?? ""}`;
export const areaBySlug = (slug: string): Track | undefined => tracks.find((t) => areaSlugs[t.id] === slug);
