import ExamLanding, { LinkRows } from "@/components/exam/ExamLanding";
import { mdcatSize as bankSize, checkedText, data, mdcat, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { MOCKS, site } from "@/lib/site";
import "../landing-new.css";
import "../home.css";
import "../exam.css";

/* The MDCAT page: the test as PMDC sets it, its 180 questions drawn square by square, the five subjects with every
   chapter linking to its sample MCQs, the MDCAT tools, pricing and the FAQ (components/exam/ExamLanding.tsx). */
export const metadata = pageMeta({
  title: `MDCAT MCQs ${site.season}: ${bankSize} Chapter-wise Questions and Mock Tests`,
  description: `MDCAT question bank with ${bankSize} chapter-wise MCQs for all 5 PMDC subjects, each with the answer and a full explanation, plus timed online mock tests. Free sample MCQs for every chapter.`,
  path: "/mdcat",
});

const faqs = [
  { q: "How many MCQs are in the MDCAT?", a: `The MDCAT has ${mdcat.mcqs} MCQs in ${mdcat.hours} hours: ${subjects.map((s) => `${s.name} ${s.count}`).join(", ")}. Each question carries one mark and there is no negative marking.` },
  { q: "Which subjects are in the MDCAT?", a: "Biology, Chemistry, Physics, English and Logical Reasoning. Biology is the largest part at 45% of the paper." },
  { q: "Are these MCQs free?", a: "The sample questions on the chapter pages are free to read. A free account opens 100 questions in the app with timed practice and progress tracking, and a paid plan opens the whole bank." },
  { q: "What is MDCAT?", a: `MDCAT is the Medical and Dental College Admission Test, the entry test for MBBS and BDS in Pakistan. It is held once a year under PMDC's rules, and its score makes up ${mdcat.weights.mdcat}% of your admission aggregate.` },
  { q: "Is there an online MDCAT mock test?", a: `Yes. A free mini mock runs on this site with no sign-up. The ${MOCKS} full mocks have ${mdcat.mcqs} MCQs in ${mdcat.hours} hours, timed and marked like the real paper, and every question is explained after you finish.` },
  { q: "Which MDCAT MCQs are the most important?", a: "Biology is 45% of the paper, so its chapters matter most. The 2026 paper analysis shows which chapters the questions came from, and the bank lets you practice those chapters first." },
  { q: "Where do the questions come from?", a: "Every question is written for this bank from the PMDC syllabus and the FSc textbooks, then checked against the textbook. None are copied from other books or banks." },
];

export default function Mdcat() {
  return (
    <ExamLanding d={{
      exam: "mdcat",
      path: "/mdcat",
      name: "MDCAT",
      kicker: "Set by PMDC, held once a year",
      h1: ["MDCAT QBank", "Chapter-wise MCQs and Full Mock Tests"],
      lede: `${bankSize} original MCQs on PMDC's syllabus, each with a full explanation, and mocks timed like the ${mdcat.mcqs}-question paper.`,
      second: { label: "See the syllabus", href: "/mdcat/syllabus" },
      stats: [
        { b: bankSize, s: "MDCAT MCQs" },
        { b: String(MOCKS), s: "full mocks" },
        { b: String(mdcat.mcqs), s: "MCQs in the paper" },
        { b: `${mdcat.hours} hours`, s: "to finish it" },
      ],
      paper: {
        title: ["The paper,", "question by question."],
        groups: [{ parts: subjects.map((s) => ({ subject: s.name, count: s.count })) }],
        facts: [
          { b: "No negative marking", s: "A wrong answer costs nothing, so answer every question." },
          { b: `${mdcat.weights.mdcat}% of your aggregate`, s: `FSc counts ${mdcat.weights.hssc}% and matric ${mdcat.weights.ssc}%.` },
          { b: `${mdcat.pass.mbbs}% to pass for MBBS`, s: `${mdcat.pass.bds}% for BDS.` },
        ],
      },
      subjects: {
        title: ["Every chapter", "on the syllabus."],
        list: subjects.map((s) => ({
          name: s.name, inPaper: s.count, href: `/mdcat/${s.slug}`, total: s.total.toLocaleString("en-GB"),
          chapters: s.chapters.map((ch) => ({ name: ch.name, href: `/mdcat/${s.slug}/${ch.slug}` })),
        })),
      },
      extra: (
        <LinkRows title={["More for", "the MDCAT."]} rows={[
          { t: `Past paper ${data.paper.year}`, s: `The UHS paper solved, chapter by chapter`, href: "/mdcat/past-papers" },
          { t: "Free mock test", s: "A timed mini paper, no sign-up", href: "/mdcat/mock-test" },
          { t: `Syllabus and paper pattern`, s: "Every chapter PMDC lists and the marks per subject", href: "/mdcat/syllabus" },
          { t: `MDCAT ${site.season}`, s: "What is known so far, and a study plan", href: "/mdcat/2027" },
          { t: "Aggregate calculator", s: "Your merit from MDCAT, FSc and matric marks", href: "/mdcat/aggregate-calculator" },
          { t: "Guides", s: "Study plans and how to practice well", href: "/guides" },
        ]} />
      ),
      faqs,
      note: <>Paper details are from PMDC&apos;s notice for MDCAT 2026, checked on {checkedText}. PMDC can change them for {site.season}, and this page will be updated when it does.</>,
    }} />
  );
}
