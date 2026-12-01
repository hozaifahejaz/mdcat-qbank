import ExamLanding from "@/components/exam/ExamLanding";
import { bankById } from "@/lib/banks";
import { checkedText, data, round } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { hoursText, mockFormats, MOCKS } from "@/lib/site";
import "../landing-new.css";
import "../home.css";
import "../exam.css";

/* The AKU test page: its two sections drawn square by square (the first one deducts for wrong answers), the AKU
   chapter list, pricing and the FAQ (components/exam/ExamLanding.tsx). */
const bank = bankById("aku")!;
const size = round(data.banks.aku ?? 0);
const aku = mockFormats.aku;
const first = aku.split.reduce((n, p) => n + p.first, 0);
const all = aku.split.reduce((n, p) => n + p.count, 0);

export const metadata = pageMeta({
  title: "AKU Test Preparation: MCQs for the Aga Khan University MBBS Test",
  description: `Practice MCQs for the Aga Khan University admission test: ${size} questions in Biology, Chemistry, Physics and Mathematics reasoning, each with a full explanation.`,
  path: "/aku-test",
});

const faqs = [
  { q: "Does AKU accept the MDCAT?", a: "Aga Khan University runs its own admission test for the MBBS programme. Check AKU's admission information for the current year's requirements, since they are set by the university and can change." },
  { q: "Is there negative marking in the AKU test?", a: "In AKU's admission information for 2026-27, the Science Achievement section deducts 0.25 marks for a wrong answer and the Science and Mathematics Reasoning section has no negative marking." },
  { q: "What should I practice for the AKU test?", a: "Science MCQs in Biology, Chemistry and Physics at FSc and A level standard, plus mathematics reasoning. The AKU bank here is arranged the same way." },
  { q: "Is the AKU bank separate from the MDCAT bank?", a: "It is its own bank with its own chapter list, and it shares questions with the MDCAT bank where the content overlaps. One paid plan opens both." },
];

export default function Aku() {
  return (
    <ExamLanding d={{
      exam: "aku",
      path: "/aku-test",
      name: "AKU test",
      kicker: "Aga Khan University's own MBBS admission test",
      h1: ["AKU Test QBank", "Science and Reasoning MCQs with Full Mocks"],
      lede: `${size} MCQs for both sections, Science Achievement and Science and Mathematics Reasoning, each with a full explanation.`,
      second: { label: "See the chapters", href: "#chapters" },
      stats: [
        { b: size, s: "AKU MCQs" },
        { b: String(MOCKS), s: "full mocks" },
        { b: String(all), s: "MCQs in the paper" },
        { b: hoursText(aku.minutes), s: "to finish it" },
      ],
      paper: {
        title: ["Two sections,", "question by question."],
        groups: [
          { label: "Science Achievement", note: `${first} MCQs · a wrong answer costs 0.25`, parts: aku.split.filter((p) => p.first > 0).map((p) => ({ subject: p.subject, count: p.first })) },
          { label: "Science and Mathematics Reasoning", note: `${all - first} MCQs · no negative marking`, parts: aku.split.map((p) => ({ subject: p.subject, count: p.count - p.first })).filter((p) => p.count > 0) },
        ],
        facts: [
          { b: "Answer in any order", s: "Both sections sit in one paper." },
          { b: "Mathematics counts", s: "Half the reasoning section is mathematics." },
          { b: "FSc and A level standard", s: "Science at the level of both systems." },
        ],
      },
      subjects: {
        title: ["Every chapter", "in the AKU bank."],
        list: bank.subjects.map((s) => ({ name: s.name, chapters: s.chapters.map((name) => ({ name })) })),
      },
      faqs,
      note: <>Test format from AKU&apos;s MBBS admission information for 2026-27, checked {checkedText}. AKU has said it may change its test for later cycles, so confirm the format for your year on <a href="https://www.aku.edu/admissions" rel="noopener">aku.edu/admissions</a>.</>,
    }} />
  );
}
