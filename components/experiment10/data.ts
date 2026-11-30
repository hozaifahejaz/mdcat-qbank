/* Experiment 10 (app/experiments/10): shared facts for the public pages. */
import { paper, prices } from "@/lib/site";
import { data, nums, subjects } from "@/lib/public";

export const B = "/experiments/10";
export const price = { monthly: prices.monthly, three: prices.three };

/* Each subject in paper order with its colours, how many questions the bank has and its chapters. */
export const SHORT: Record<string, string> = { "Logical Reasoning": "Reasoning" };
export const subjectList = paper.map((p) => {
  const s = subjects.find((x) => x.name === p.subject);
  return {
    name: p.subject, short: SHORT[p.subject] ?? p.subject, onPaper: p.count, tone: p.tone, solid: p.solid,
    total: data.totals[p.subject] ?? 0, chapters: s?.chapters.map((c) => c.name) ?? [],
  };
});

const tone = (name: string) => paper.find((p) => p.subject === name)!;
export type ExamInfo = {
  id: "mdcat" | "nums" | "aku"; name: string; body: string; short: string; lead: string; bank: number;
  pattern?: { summary: string; parts: { name: string; n: number; solid: string; tone: string }[] };
  sitting: string; also: ("mdcat" | "nums" | "aku")[];
};

export const exams: Record<ExamInfo["id"], ExamInfo> = {
  mdcat: {
    id: "mdcat", name: "PMDC MDCAT", short: "MDCAT", body: "Pakistan Medical and Dental Council",
    lead: "Every chapter of the PMDC syllabus, full timed mocks and the 2026 paper in our own words.",
    bank: data.banks.mdcat ?? 0, sitting: "Held every year, usually in August or September.",
    pattern: { summary: "180 MCQs · 3 hours · no negative marking", parts: paper.map((p) => ({ name: SHORT[p.subject] ?? p.subject, n: p.count, solid: p.solid, tone: p.tone })) },
    also: ["nums", "aku"],
  },
  nums: {
    id: "nums", name: "NUMS MDCAT", short: "NUMS", body: "National University of Medical Sciences",
    lead: "Practice on the NUMS chapter list, with mocks of the 150-question subject paper.",
    bank: data.banks.nums ?? 0, sitting: `Held in 2026 on ${nums.held2026}.`,
    pattern: { summary: `${nums.mcqs} MCQs · ${nums.time}`, parts: nums.split.map(([n, c]) => ({ name: n, n: c, solid: tone(n).solid, tone: tone(n).tone })) },
    also: ["mdcat", "aku"],
  },
  aku: {
    id: "aku", name: "AKU test", short: "AKU", body: "Aga Khan University",
    lead: "Science, English and reasoning practice for the Aga Khan University admission test.",
    bank: data.banks.aku ?? 0, sitting: "Held once a year for the MBBS intake.",
    also: ["mdcat", "nums"],
  },
};
