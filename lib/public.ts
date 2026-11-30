/* The public study pages: the facts and the sample questions they show. The questions come from lib/public-data.json,
   written by scripts/public-samples.mjs. Facts about the exams are kept here in one place with the date they were
   checked, so a change by PMDC or NUMS is one edit. */
import raw from "@/lib/public-data.json";
import { mdcatSyllabus } from "@/lib/banks";
import { paper, site } from "@/lib/site";

export type PublicQuestion = { id: string; topic: string; stem: string; figure?: string; options: string[]; answer: number; why: string; wrong: Record<string, string>; subject?: string };
type ChapterData = { total: number; samples: PublicQuestion[] };
type Data = {
  made: string; bank: number; banks: Record<string, number>; totals: Record<string, number>;
  chapters: Record<string, Record<string, ChapterData>>;
  paper: { year: number; total: number; chapters: Record<string, { chapter: string; n: number }[]>; samples: PublicQuestion[] };
};
export const data = raw as unknown as Data;

/* When the facts on these pages were last checked against the official notices. Shown on the pages and in the sitemap. */
export const checked = "2026-11-30";
export const checkedText = "30 November 2026";

export const slug = (s: string) => s.toLowerCase().replace(/&/g, "and").replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");

export const subjects = (Object.keys(mdcatSyllabus) as (keyof typeof mdcatSyllabus)[]).map((name) => ({
  name: name as string,
  slug: slug(name),
  count: paper.find((p) => p.subject === name)?.count ?? 0,
  total: data.totals[name] ?? 0,
  chapters: mdcatSyllabus[name].map((chapter) => ({
    name: chapter,
    slug: slug(chapter),
    total: data.chapters[name]?.[chapter]?.total ?? 0,
    samples: data.chapters[name]?.[chapter]?.samples ?? [],
  })),
}));
export const subjectBySlug = (s: string) => subjects.find((x) => x.slug === s);

/* The MDCAT as held in 2026: 180 MCQs in three hours with no negative marking (PMDC notice of June 2026). */
export const mdcat = {
  mcqs: paper.reduce((n, p) => n + p.count, 0),
  hours: 3,
  held2026: "20 September 2026",
  difficulty: [["Easy", 15], ["Moderate", 70], ["Hard", 15]] as const,
  weights: { mdcat: 50, hssc: 40, ssc: 10 },
  /* The least MDCAT score PMDC accepts: 55% for MBBS and 50% for BDS. PMDC's notice of April 2026 allowed a one-time cut
     of up to 3% (to 52% and 47%) only to fill vacant 2025-26 seats; it ended with that session (Dawn, 8 April 2026). */
  pass: { mbbs: 55, bds: 50 },
};

/* What is known about MDCAT 2027 as of `checked`. PMDC has announced no date, registration or new syllabus yet. The
   federal health minister has said the test should move closer to the FSc exams from 2027; PMDC has not confirmed it.
   Change these lines the day PMDC issues a notice. */
export const next = {
  year: 2027,
  announced: false,
  status: "PMDC has not announced the MDCAT 2027 date, registration or syllabus yet.",
  talk: "The federal health minister has said MDCAT should be held closer to the FSc exams from 2027. PMDC has not confirmed this in a notice.",
};

/* Admitting universities by province. All follow PMDC's admission rules for 2026-27: MDCAT 50%, FSc 40%, matric 10%
   (KMU states the same weights). NUMS uses the same weights with its own test; its result card gives the total. */
export const universities = [
  { slug: "uhs", name: "UHS", full: "University of Health Sciences, Lahore", region: "Punjab", test: "MDCAT", total: 180,
    note: "UHS runs the MDCAT in Punjab and admits to Punjab's public medical and dental colleges on this aggregate." },
  { slug: "kmu", name: "KMU", full: "Khyber Medical University", region: "Khyber Pakhtunkhwa", test: "MDCAT", total: 180,
    note: "KMU admits to Khyber Pakhtunkhwa's medical and dental colleges. Its eligibility page gives SSC 10%, HSSC 40% and MDCAT 50%." },
  { slug: "sindh", name: "Sindh", full: "Sindh's public medical universities (DUHS and others)", region: "Sindh", test: "MDCAT", total: 180,
    note: "Sindh's medical universities admit on the MDCAT held in Sindh, with the same PMDC weights." },
  { slug: "nums", name: "NUMS", full: "National University of Medical Sciences, Rawalpindi", region: "Army and NUMS colleges", test: "NUMS MDCAT", total: 150,
    note: "NUMS admits to Army Medical College, the CMH colleges and its other affiliated colleges on its own test. Enter your NUMS score and the total printed on your result card." },
] as const;
export const universityBySlug = (s: string) => universities.find((u) => u.slug === s);

/* NUMS MDCAT as announced for 2026: a 150-MCQ subject paper and a separate 50-item psychological test. */
export const nums = {
  mcqs: 150,
  time: "2 hours 45 minutes",
  split: [["Biology", 55], ["Chemistry", 40], ["Physics", 40], ["English", 15]] as const,
  held2026: "23 August 2026",
};

export const round = (n: number) => `${(Math.floor(n / 100) * 100).toLocaleString("en-GB")}+`;
export const bankSize = round(data.bank);
/* The MDCAT bank alone, for pages about the MDCAT only (the whole bank also holds NUMS and AKU questions). */
export const mdcatSize = round((data.banks as Record<string, number>).mdcat ?? data.bank);
export const abs = (path: string) => `${site.url}${path}`;

/* The trail of links above a page, as the page shows it and as search engines read it. */
export type Crumb = { name: string; href: string };
export const crumbData = (trail: Crumb[]) => ({
  "@context": "https://schema.org",
  "@type": "BreadcrumbList",
  itemListElement: trail.map((c, i) => ({ "@type": "ListItem", position: i + 1, name: c.name, item: abs(c.href) })),
});
export const faqData = (faqs: { q: string; a: string }[]) => ({
  "@context": "https://schema.org",
  "@type": "FAQPage",
  mainEntity: faqs.map((f) => ({ "@type": "Question", name: f.q, acceptedAnswer: { "@type": "Answer", text: f.a } })),
});
/* JSON for a script tag: "<" is escaped so no text in it can close the tag. */
export const ld = (o: unknown) => ({ __html: JSON.stringify(o).replace(/</g, "\\u003c") });
