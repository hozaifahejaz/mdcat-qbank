import type { TrackId } from "./catalogue";

/* Which areas the public site shows. An area set to false keeps everything behind the scenes (its banks, questions,
   admin and staff access, see banksOnSite below) but disappears from the public site: the home page picker, the area pages, the footer,
   the sitemap and the experiment pages. To bring an area back, set it to true and deploy.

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

/* Inside an area that is on, exams and banks that are still left off. Huzaifa 2026-11-30: pre-medical is FSc, MDCAT,
   NUMS and the AKU test, nothing else, so the Army intelligence tests (AMC) and ETEA are off too. The app, the admin
   panel and the server know only the banks listed in banksOnSite; their questions for the others were moved out of
   the live database into the mdcat-qbank-archive database (migrations/0093). The doctor banks are known here so
   staff can write and check their questions; students reach them only through doctor exams (lib/exams.ts), which
   stay closed while onSite.doctors is false. */
export const hiddenExams = new Set(["amc", "etea", "etea-med"]);
export const banksOnSite = new Set(["fsc1", "fsc2", "mdcat", "nums", "aku", "bsc", "pmed", "psurg", "pgyn", "fmed", "fsurg", "fgyn"]);

export const isOnSite = (id: string | null | undefined) => !!id && onSite[id as TrackId] === true;
