import ExamLanding, { LinkRows } from "@/components/exam/ExamLanding";
import { mdcatSize as bankSize, checkedText, data, entry, mdcat, round, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { MOCKS, site } from "@/lib/site";
import "../landing-new.css";
import "../home.css";
import "../exam.css";

/* The MDCAT page: the test as PMDC sets it, its 180 questions drawn square by square, the five subjects with every
   chapter linking to its sample MCQs, the MDCAT tools, pricing and the FAQ (components/exam/ExamLanding.tsx). */
export const metadata = pageMeta({
  title: `MDCAT QBank ${site.season}: MCQs by Chapter with Answers`,
  description: `${bankSize} MDCAT MCQs with answers and full explanations, by chapter for all 5 subjects. Free samples for every chapter and timed online mocks.`,
  path: "/mdcat",
});

const chapterMcqs = subjects.reduce((n, s) => n + s.total, 0);
const faqs = [
  { q: "What is MDCAT and what does MDCAT stand for?", a: `MDCAT stands for Medical and Dental College Admission Test. It is the entry test for MBBS and BDS in Pakistan, held once a year under PMDC's rules, and its score makes up ${mdcat.weights.mdcat}% of your admission aggregate.` },
  { q: "MDCAT ka matlab kya hai?", a: "MDCAT ka full form Medical and Dental College Admission Test hai. Yeh woh test hai jo MBBS ya BDS mein dakhle ke liye dena parta hai: 180 MCQs, 3 ghante, aur merit mein is ka hissa 50% hota hai." },
  { q: "Is the MDCAT hard?", a: `Passing is within reach; a government seat is what is hard. In Punjab in 2026, 79.43% of the 47,475 who sat the test reached the ${mdcat.pass.mbbs}% needed for MBBS, but public colleges closed at aggregates above 90%, so you need a high score, not just a pass.` },
  { q: "What is the difference between MCAT and MDCAT?", a: "MDCAT is Pakistan's admission test for MBBS and BDS. MCAT is the Medical College Admission Test used by medical schools in the United States and Canada. Punjab's own entry test was also called MCAT before it became the MDCAT." },
  { q: "How many MCQs are in the MDCAT?", a: `The MDCAT has ${mdcat.mcqs} MCQs in ${mdcat.hours} hours: ${subjects.map((s) => `${s.name} ${s.count}`).join(", ")}. Each question carries one mark and there is no negative marking.` },
  { q: "Is the MDCAT all MCQs?", a: `Yes. The whole paper is ${mdcat.mcqs} multiple choice questions with one correct option each, and there is no written or practical part.` },
  { q: "Which subjects are in the MDCAT?", a: "Biology, Chemistry, Physics, English and Logical Reasoning. Biology is the largest part at 45% of the paper." },
  { q: "Is there negative marking in the MDCAT?", a: "No. Each correct answer gives one mark and a wrong answer costs nothing, so answer every question." },
  { q: "What are the MDCAT passing marks?", a: `${mdcat.pass.mbbs}% for MBBS and ${mdcat.pass.bds}% for BDS, which is ${Math.ceil((mdcat.mcqs * mdcat.pass.mbbs) / 100)} and ${Math.ceil((mdcat.mcqs * mdcat.pass.bds) / 100)} marks out of ${mdcat.mcqs}. Passing makes you eligible; seats go by aggregate.` },
  { q: "Who is eligible for the MDCAT?", a: `You need FSc pre-medical or an equivalent qualification with at least ${entry.hssc}% marks, a rule PMDC confirmed in October 2026. You sit the test in the province of your domicile.` },
  { q: "For how many years is an MDCAT result valid?", a: `${entry.validYears === 3 ? "Three" : entry.validYears} years. PMDC has confirmed that a result can be used for admission for ${entry.validYears} years, so you can apply again on the same score or sit the test again to improve it.` },
  { q: "Is MDCAT required for Pharm-D, DPT or nursing?", a: "PMDC requires the MDCAT for MBBS and BDS. Pharm-D and BS Nursing do not need it. DPT and allied health in Punjab's public colleges under UHS do ask for a valid MDCAT. The guides on Pharm-D, DPT and nursing admission have the details." },
  { q: "Where can I practice MDCAT MCQs with answers for free?", a: "Every chapter page here has free sample MCQs with answers and explanations, every UHS past paper is solved free on the past papers page, and a free account gets 7 days of full access in the app, then 100 free questions. A paid plan opens the whole bank." },
  { q: "Are there chapter-wise MDCAT MCQs?", a: "Yes. The bank is arranged by the PMDC syllabus chapter by chapter, and you can build a test from any mix of chapters, or practice the past paper questions of a single chapter." },
  { q: "Are there MDCAT notes on this site?", a: "Yes. Every Biology, Chemistry and Physics chapter page has short revision notes on what the MDCAT asks from it, next to its free MCQs." },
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
      h1: ["MDCAT QBank", "MCQs by chapter with answers, and full mocks"],
      lede: "Every answer explained. Mocks timed like the real paper.",
      second: { label: "See the syllabus", href: "/mdcat/syllabus" },
      stats: [
        // The bank in two parts that add up: chapter MCQs (the subject cards below) and solved past-paper MCQs.
        { b: round(chapterMcqs), s: "chapter MCQs" },
        { b: round(Math.max(0, ((data.banks as Record<string, number>).mdcat ?? 0) - chapterMcqs)), s: "past paper MCQs" },
        { b: String(MOCKS), s: "full mocks" },
        { b: String(mdcat.mcqs), s: "MCQs in the paper" },
      ],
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
          { t: "Full-length mock", s: `${mdcat.mcqs} MCQs in ${mdcat.hours} hours, free`, href: "/mdcat/full-mock-test" },
          { t: `Syllabus and paper pattern`, s: "Every chapter PMDC lists and the marks per subject", href: "/mdcat/syllabus" },
          { t: `MDCAT ${site.season}`, s: "What is known so far, and a study plan", href: "/mdcat/2027" },
          { t: "Aggregate calculator", s: "Your merit from MDCAT, FSc and matric marks", href: "/mdcat/aggregate-calculator" },
          { t: "Marks needed", s: "The MDCAT score each college needs", href: "/mdcat/marks-needed" },
          { t: "Merit lists 2026", s: "Closing merit of every public college", href: "/mdcat/merit-list" },
          { t: "Most repeated MCQs", s: "The chapters tested most, with free questions", href: "/mdcat/most-repeated-mcqs" },
          { t: "Percentage calculator", s: "Marks to percentage and pass marks", href: "/mdcat/percentage-calculator" },
          { t: "Admit card", s: "Where to get the roll number slip, then the answer key and result", href: "/mdcat/admit-card" },
          { t: "FSc pre-medical", s: "Subjects, marks and what comes after", href: "/fsc-pre-medical" },
          { t: "Medical colleges", s: "Public and private colleges, merit and fees", href: "/medical-colleges" },
          { t: "Guides", s: "Study plans and how to practice well", href: "/guides" },
        ]} />
      ),
      faqs,
      note: <>Paper details are from PMDC&apos;s notice for MDCAT 2026, checked on {checkedText}. PMDC can change them for {site.season}, and this page will be updated when it does.</>,
    }} />
  );
}
