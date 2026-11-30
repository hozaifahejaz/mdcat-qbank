import type { TrackId } from "./catalogue";

/* Which areas the public site shows. An area set to false keeps everything behind the scenes (its banks, questions,
   admin and staff access) but disappears from the public site: the home page picker, the area pages, the footer,
   the sitemap, the welcome screen and the experiment pages. To bring an area back, set it to true and deploy.

   Huzaifa 2026-11-30: the site is about pre-medical only for now; the other areas (residency first) come back one by
   one once each is complete. */
export const onSite: Record<TrackId, boolean> = {
  medical: true,
  doctors: false,
  engineering: false,
  law: false,
  postgrad: false,
  jobs: false,
  cambridge: false,
  abroad: false,
};

export const isOnSite = (id: string | null | undefined) => !!id && onSite[id as TrackId] === true;
