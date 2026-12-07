/* Question types and the syllabus. The questions themselves never ship in the page code: students get them from the
   API a test at a time (server/study.ts, lib/study.ts), and staff from the admin API. Every question follows the
   writing template in docs/plan.md (stem, four options, key, syllabus tag, difficulty, source chapter, and an
   explanation saying why the key is right and why each other option is wrong). */
import { akuMathematics, basicSciences, clinicalSubjects, fscMaths11, fscMaths12, latSyllabus, mdcatSyllabus } from "@/lib/banks";
import { isOnSite } from "@/lib/on-site";
import type { Subject } from "@/lib/dashboard-data";

export type Difficulty = "easy" | "moderate" | "hard";

export type Question = {
  id: string;
  subject: Subject;
  chapter: string;
  topic: string;
  difficulty: Difficulty;
  source: string;
  stem: string;
  /* An SVG drawing shown under the stem (components/test/Figure.tsx); empty for most questions. */
  figure?: string;
  options: string[];
  answer: number;
  why: string;
  wrong: Record<number, string>;
};

/* Chapters per subject, in syllabus order: the MDCAT subjects, Mathematics (AKU reasoning, then the FSc Maths textbook
   units for engineering), and the LAT subjects written for law.
   A question's own chapter comes from here; every bank's chapters are in lib/banks.ts. */
const { "General Knowledge": gk, "Pakistan Studies": pst, Islamiat: isl, Urdu: urd } = latSyllabus;
/* The doctor subjects (FCPS Part 1, PGET): basic sciences and the clinical subjects, chapters from lib/banks.ts. */
const doctorSyllabus = Object.fromEntries([...basicSciences, ...clinicalSubjects].map((s) => [s.name, s.chapters])) as Record<string, string[]>;
export const syllabus: Record<Subject, string[]> = {
  ...mdcatSyllabus, Mathematics: isOnSite("engineering") ? [...akuMathematics, ...fscMaths11, ...fscMaths12] : [...akuMathematics], "General Knowledge": gk, "Pakistan Studies": pst, Islamiat: isl, Urdu: urd,
  ...(doctorSyllabus as Record<"Anatomy" | "Physiology" | "Pathology" | "Pharmacology" | "Community Medicine" | "Biochemistry" | "Microbiology" | "Behavioural Sciences" | "Medicine" | "Surgery" | "Obstetrics" | "Gynaecology", string[]>),
};

/* The subjects staff can file a question under: only those of the areas on the site (lib/on-site.ts). */
const lawOnly = ["General Knowledge", "Pakistan Studies", "Islamiat", "Urdu"];
export const subjects = (Object.keys(syllabus) as Subject[]).filter((s) => isOnSite("law") || !lawOnly.includes(s));

/* A question while it's being answered: no key, no explanations. Those come from the API once the answer is out. */
export type Asked = Pick<Question, "id" | "subject" | "chapter" | "topic" | "stem" | "figure" | "options">;
