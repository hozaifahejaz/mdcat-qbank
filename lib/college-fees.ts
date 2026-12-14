/* MBBS fees that a college publishes itself (its fee notice, prospectus or admission page), keyed by the college's slug
   in lib/college-pages.ts. Only figures read from the college's own or its admitting university's published document go
   here, with the link and the day it was read; a college that publishes nothing has no entry, and its page keeps the
   PMDC cap. `year` is the first-year total the college lists for MBBS (tuition plus the yearly charges it names);
   `items` are its own line items, in its own words. */
export type CollegeFee = {
  session: string;
  year: number;
  items?: [string, number][];
  note?: string;
  source: string;
  checked: string;
};

export const collegeFees: Record<string, CollegeFee> = {};
