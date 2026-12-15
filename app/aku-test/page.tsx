import ExamLanding, { LinkRows } from "@/components/exam/ExamLanding";
import { bankById } from "@/lib/banks";
import { checkedText, data, round } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { hoursText, mockFormats, MOCKS } from "@/lib/site";
import "../landing-new.css";
import "../home.css";
import "../exam.css";

/* The AKU test page: the AKU
   chapter list, pricing and the FAQ (components/exam/ExamLanding.tsx). */
const bank = bankById("aku")!;
const size = round(data.banks.aku ?? 0);
const aku = mockFormats.aku;
const all = aku.split.reduce((n, p) => n + p.count, 0);

export const metadata = pageMeta({
  title: "AKU Entry Test Preparation: MCQs for the Aga Khan MBBS Test",
  description: `Practice MCQs for the AKU entry test, the Aga Khan University admission test for MBBS: ${size} questions in Biology, Chemistry, Physics and Mathematics reasoning, each with a full explanation.`,
  path: "/aku-test",
});

const faqs = [
  { q: "What is the AKU test?", a: "It is the Aga Khan University's own admission test for its MBBS programme in Karachi. For 2026-27 it had two sections, Science Achievement and Science and Mathematics Reasoning, and AKU also asked for a valid MDCAT score. The test pattern page has the details." },
  { q: "Where do I apply for the AKU entry test and see the result?", a: "On the Aga Khan University admissions portal at aku.edu, which opens each year with the admission notice. AKU sends results and interview calls through the same portal and by email." },
  { q: "Is AKU moving to the UCAT?", a: "AKU's admission information for 2026-27 says it is likely to use the UCAT from the 2027 admission cycle, with details to follow on its website. It is not confirmed yet. See AKU and the UCAT on this site for what is official so far." },
  { q: "Do I need the MDCAT for AKU?", a: "Yes. AKU runs its own test, and for 2026-27 it also asked every candidate for a valid MDCAT score to meet PMDC's requirements, used for final selection. That stays whichever test AKU uses." },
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
      lede: "Both sections covered, with every answer explained.",
      second: { label: "Test pattern", href: "/aku-test/pattern" },
      stats: [
        { b: size, s: "AKU MCQs" },
        { b: String(MOCKS), s: "full mocks" },
        { b: String(all), s: "MCQs in the paper" },
        { b: hoursText(aku.minutes), s: "to finish it" },
      ],
      subjects: {
        title: ["Every chapter", "in the AKU bank."],
        list: bank.subjects.map((s) => ({ name: s.name, chapters: s.chapters.map((name) => ({ name })) })),
      },
      extra: (
        <LinkRows title={["More for", "the AKU test."]} rows={[
          { t: "AKU and the UCAT", s: "What AKU has said about the UCAT from 2027, and what is not confirmed", href: "/aku-test/ucat" },
          { t: "Test pattern", s: "The two sections, negative marking and maths topics", href: "/aku-test/pattern" },
          { t: "AKU MBBS fee", s: "Tuition and other charges for 2026-27, from AKU's admission information", href: "/aku-test/fee" },
          { t: "Sample questions", s: "Free maths and science reasoning questions with answers", href: "/aku-test/sample-questions" },
        ]} />
      ),
      faqs,
      note: <>Test format from AKU&apos;s MBBS admission information for 2026-27, checked {checkedText}. AKU says it is likely to use the UCAT from the 2027 cycle (<a href="/aku-test/ucat">what that means</a>), so confirm the format for your year on <a href="https://www.aku.edu/admissions" rel="noopener">aku.edu/admissions</a>.</>,
    }} />
  );
}
