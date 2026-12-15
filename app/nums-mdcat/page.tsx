import ExamLanding, { LinkRows } from "@/components/exam/ExamLanding";
import { bankById } from "@/lib/banks";
import { checkedText, data, mdcat, nums, round } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { MOCKS } from "@/lib/site";
import "../landing-new.css";
import "../home.css";
import "../exam.css";

/* The NUMS MDCAT page: its own unit list, NUMS beside the MDCAT, pricing and the FAQ
   (components/exam/ExamLanding.tsx). */
const bank = bankById("nums")!;
const size = round(data.banks.nums ?? 0);

export const metadata = pageMeta({
  title: "NUMS MDCAT 2027 (NUMS Entry Test): Date, Syllabus, MCQs",
  description: `NUMS entry test (NUMS MDCAT) 2027 date and registration (2026: registration from 18 May, test on ${nums.held2026}), the syllabus unit by unit, the ${nums.mcqs}-MCQ paper pattern and ${size} practice MCQs.`,
  path: "/nums-mdcat",
});

const faqs = [
  { q: "When is NUMS MDCAT 2027?", a: `NUMS has not announced it yet. In 2026 registration opened on 18 May and the test, first set for 23 August, was held on ${nums.held2026}, a week before the provincial MDCAT. Expect the 2027 notice on numspak.edu.pk in spring, and register for both tests if you want both.` },
  { q: "What is NUMS MDCAT?", a: `It is the admission test of the National University of Medical Sciences (NUMS), Rawalpindi, for MBBS and BDS at Army Medical College, the CMH medical colleges and its other affiliated colleges. It is ${nums.mcqs} MCQs in ${nums.time} on the NUMS syllabus, held on its own date apart from the provincial MDCAT.` },
  { q: "Is the NUMS entry test the same as NUMS MDCAT?", a: "Yes. Students call it the NUMS entry test, the NUMS MDCAT or the NUMS test: all three mean the admission test that NUMS holds for MBBS and BDS at its own and affiliated colleges." },
  { q: "Where do I get the NUMS roll number slip and result?", a: "Both come out on the NUMS admission portal at numspak.edu.pk, where you registered. The roll number slip appears about a week before the test, and the result a few weeks after it. Keep your registration email and password ready." },
  { q: "Is the NUMS MDCAT different from the MDCAT?", a: `Yes. NUMS holds its own test for the army medical colleges and its affiliated colleges. Its subject paper has ${nums.mcqs} MCQs against ${mdcat.mcqs} in the MDCAT, it has no Logical Reasoning section, and it adds a short psychological test.` },
  { q: "How many MCQs are in the NUMS MDCAT?", a: `The subject paper has ${nums.mcqs} MCQs in ${nums.time}: ${nums.split.map(([s, n]) => `${s} ${n}`).join(", ")}. A separate psychological test of 50 items follows it. There is no negative marking.` },
  { q: "What is the NUMS syllabus?", a: "The NUMS syllabus covers Biology, Chemistry, Physics and English at FSc level, listed unit by unit on this page. NUMS publishes it with each year's admission notice; the 2027 notice is not out yet." },
  { q: "How is the NUMS aggregate worked out?", a: `NUMS uses the same weights as PMDC: NUMS MDCAT ${mdcat.weights.mdcat}%, FSc ${mdcat.weights.hssc}% and matric ${mdcat.weights.ssc}%. The NUMS aggregate calculator does the sum for you.` },
  { q: "Are NUMS past papers available?", a: "NUMS does not publish its papers. The best practice is MCQs on each unit of its syllabus, then full timed NUMS-pattern mocks." },
  { q: "Can I prepare for both tests together?", a: "Yes. Most of the Biology, Chemistry and Physics content overlaps. Practice the shared chapters once, then cover the chapters that only the NUMS syllabus lists." },
];

const inPaper = Object.fromEntries(nums.split) as Record<string, number>;
const rows: [string, string, string][] = [
  ["Subject MCQs", String(nums.mcqs), String(mdcat.mcqs)],
  ["Time", nums.time, `${mdcat.hours} hours`],
  ["Logical Reasoning", "No", "Yes, 9 MCQs"],
  ["Psychological test", "Yes, 50 items", "No"],
  ["Negative marking", "No", "No"],
];

export default function Nums() {
  return (
    <ExamLanding d={{
      exam: "nums",
      path: "/nums-mdcat",
      name: "NUMS MDCAT",
      kicker: "Set by NUMS for the army and its affiliated medical colleges",
      h1: ["NUMS MDCAT QBank", "MCQs by Unit and Full NUMS Mocks"],
      lede: "Built on NUMS's own units, with every answer explained.",
      second: { label: "NUMS aggregate", href: "/mdcat/aggregate-calculator/nums" },
      stats: [
        { b: size, s: "NUMS MCQs" },
        { b: String(MOCKS), s: "full mocks" },
        { b: String(nums.mcqs), s: "MCQs in the paper" },
        { b: nums.time.replace(" hours", " h").replace(" minutes", " min"), s: "to finish it" },
      ],
      subjects: {
        title: ["Every unit", "NUMS lists."],
        unit: ["unit", "units"],
        list: bank.subjects.map((s) => ({ name: s.name, inPaper: inPaper[s.name], chapters: s.chapters.map((name) => ({ name })) })),
      },
      extra: (
        <>
        <section className="x3-sec">
          <div className="x3-wrap">
            <div className="x3-head">
              <h2>NUMS and the MDCAT,<br /><span className="mute">side by side.</span></h2>
            </div>
            <div className="xe-compare">
              <table>
                <thead><tr><th></th><th>NUMS MDCAT</th><th>MDCAT</th></tr></thead>
                <tbody>{rows.map(([k, a, b]) => <tr key={k}><th>{k}</th><td>{a}</td><td>{b}</td></tr>)}</tbody>
              </table>
            </div>
          </div>
        </section>
        <LinkRows title={["More on", "the NUMS MDCAT."]} rows={[
          { t: "NUMS syllabus", s: "Every unit, beside the MDCAT syllabus", href: "/nums-mdcat/syllabus" },
          { t: "Paper pattern and passing marks", s: `${nums.mcqs} MCQs in ${nums.time}`, href: "/nums-mdcat/paper-pattern" },
          { t: "NUMS colleges, admission and fee", s: "Army Medical College and the affiliated colleges", href: "/nums-mdcat/colleges" },
          { t: "NUMS merit lists", s: "Closing merit for every college, list by list", href: "/nums-mdcat/merit" },
          { t: "NUMS past papers", s: "What exists, and a free NUMS-pattern paper", href: "/nums-mdcat/past-papers" },
          { t: "NUMS aggregate calculator", s: "Your merit from the test, FSc and matric", href: "/mdcat/aggregate-calculator/nums" },
        ]} />
        </>
      ),
      faqs,
      note: <>Pattern as announced by NUMS for its 2026 test, held on {nums.held2026}. Checked {checkedText}. NUMS publishes its syllabus and policy on <a href="https://numspak.edu.pk" rel="noopener">numspak.edu.pk</a>.</>,
    }} />
  );
}
