/* Experiment 10 (app/experiments/10): the example student and numbers the screens show. Nothing here is read from an
   account; the question text comes from the real bank samples (lib/public-data.json). */
import { paper, prices } from "@/lib/site";
import { data, subjects, type PublicQuestion } from "@/lib/public";

export const B = "/experiments/10";

export const student = { name: "Ayesha Khan", first: "Ayesha", exam: "PMDC MDCAT", year: 2027, daysLeft: 264, streak: 6 };

/* The subjects in paper order with the colours the app already uses for them. */
export const SHORT: Record<string, string> = { "Logical Reasoning": "Reasoning" };
export const subjectList = paper.map((p) => ({
  name: p.subject,
  short: SHORT[p.subject] ?? p.subject,
  onPaper: p.count,
  tone: p.tone,
  solid: p.solid,
  total: data.totals[p.subject] ?? 0,
}));

/* How the example student is doing, by subject: share of the bank seen and share right. */
export const mine: Record<string, { seen: number; right: number }> = {
  Biology: { seen: 0.42, right: 0.78 },
  Chemistry: { seen: 0.31, right: 0.71 },
  Physics: { seen: 0.24, right: 0.62 },
  English: { seen: 0.36, right: 0.84 },
  "Logical Reasoning": { seen: 0.2, right: 0.69 },
};

export const week = [
  { d: "Mon", n: 32 }, { d: "Tue", n: 45 }, { d: "Wed", n: 18 }, { d: "Thu", n: 50 },
  { d: "Fri", n: 26 }, { d: "Sat", n: 40 }, { d: "Sun", n: 12 },
];
export const goal = 40;

export const weakest = [
  { subject: "Physics", chapter: "Waves", right: 0.48 },
  { subject: "Chemistry", chapter: "Chemical equilibrium", right: 0.53 },
  { subject: "Biology", chapter: "Inheritance", right: 0.57 },
];

export const mocks = [
  { name: "Mock 1", score: 118 }, { name: "Mock 2", score: 127 }, { name: "Mock 3", score: 131 },
  { name: "Past paper 2025", score: 139 }, { name: "Mock 4", score: 146 },
];

export const recent = [
  { what: "Chemistry · Chemical equilibrium", kind: "Practice", when: "Today", got: 14, of: 20 },
  { what: "Full mock 4", kind: "Mock", when: "Sat", got: 146, of: 180 },
  { what: "Physics · Waves", kind: "Practice", when: "Fri", got: 6, of: 12 },
  { what: "PMDC MDCAT 2025", kind: "Past paper", when: "Wed", got: 139, of: 180 },
];

export const price = { monthly: prices.monthly, three: prices.three };

/* A mixed set of ten real questions, two from each subject, for the practice screen. */
export function sessionSet(): (PublicQuestion & { subject: string; chapter: string })[] {
  const out: (PublicQuestion & { subject: string; chapter: string })[] = [];
  for (const s of subjects) {
    const chapters = s.chapters.filter((c) => c.samples.some((q) => !q.figure));
    for (const c of chapters.slice(1, 3)) {
      const q = c.samples.find((x) => !x.figure);
      if (q) out.push({ ...q, subject: s.name, chapter: c.name });
    }
  }
  return out.slice(0, 10);
}

/* The chapters of every subject for the set builder. */
export const chapterList = subjects.map((s) => ({ name: s.name, chapters: s.chapters.map((c) => ({ name: c.name, total: c.total })) }));
