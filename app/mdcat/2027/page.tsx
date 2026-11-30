import Shell from "@/components/public/Shell";
import { checkedText, faqData, ld, mdcat, next, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../../landing-new.css";
import "../../public.css";

export const metadata = pageMeta({
  title: `MDCAT ${next.year}: Expected Date, Syllabus, Registration and Study Plan`,
  description: `Everything confirmed so far about MDCAT ${next.year}: test date, registration, syllabus, passing marks and paper pattern, plus a month-by-month plan to prepare from now.`,
  path: "/mdcat/2027",
});

/* A plan from December to the test, written for a test in August or September. If PMDC moves the test closer to the
   FSc exams, the same steps hold with the dates pulled forward. */
const plan = [
  ["December to February", "Cover Biology and Chemistry chapter by chapter alongside school. MCQs on each chapter the day you finish it."],
  ["March to April", "Physics, English and Logical Reasoning. Keep 20 to 30 Biology MCQs a day so nothing fades. FSc exams take priority in these months."],
  ["May to June", "Second pass on every chapter, weakest first. Start one timed half-paper a week."],
  ["July to the test", "One full mock of 180 MCQs in 3 hours every week, then review every wrong answer. Past papers in the last month."],
] as const;

const faqs = [
  { q: `When will MDCAT ${next.year} be held?`, a: `${next.status} MDCAT 2026 was first set for 16 August and held on 20 September 2026. ${next.talk}` },
  { q: `Will the MDCAT syllabus change in ${next.year}?`, a: "PMDC has announced no change. The current syllabus, issued in June 2025, is the one to prepare on, and it is listed chapter by chapter on our syllabus page." },
  { q: `How to prepare for MDCAT ${next.year}?`, a: `Start with Biology and Chemistry, since they are ${subjects[0]!.count + subjects[1]!.count} of the ${mdcat.mcqs} MCQs. Practice MCQs on every chapter as you finish it, fix your weakest chapters next, and sit a full timed mock every week in the last two months.` },
  { q: "Can I clear MDCAT in one month?", a: `You can pass it, since passing needs ${mdcat.pass.mbbs}% for MBBS. Getting a public medical college seat usually needs far more. With one month, spend it on MCQs from the highest-weight Biology and Chemistry chapters and two or three full mocks, not on reading new material.` },
  { q: `What are the passing marks for MDCAT ${next.year}?`, a: `Unless PMDC changes them, ${mdcat.pass.mbbs}% for MBBS and ${mdcat.pass.bds}% for BDS.` },
  { q: `When does MDCAT ${next.year} registration open?`, a: "PMDC opens online registration a few weeks before the test, on pmdc.pk. The 2027 dates are not out yet." },
];

export default function Mdcat2027() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: `MDCAT ${next.year}`, href: "/mdcat/2027" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MDCAT {next.year}: date, syllabus and how to prepare</h1>
        <p className="lede"><b>{next.status}</b> {next.talk} This page changes the day PMDC publishes a notice.</p>
        <p className="asof">Checked {checkedText}.</p>
      </header>

      <div className="pub-cols">
        <div>
          <h2>What is known</h2>
          <table className="pub-table">
            <tbody>
              <tr><td>Test date</td><td>Not announced</td></tr>
              <tr><td>Registration</td><td>Not open</td></tr>
              <tr><td>Syllabus</td><td><a href="/mdcat/syllabus">Current PMDC syllabus</a>, no change announced</td></tr>
              <tr><td>Paper (as in 2026)</td><td>{mdcat.mcqs} MCQs, {mdcat.hours} hours, no negative marking</td></tr>
              <tr><td>Passing marks</td><td>{mdcat.pass.mbbs}% MBBS, {mdcat.pass.bds}% BDS</td></tr>
              <tr><td>Aggregate</td><td>MDCAT {mdcat.weights.mdcat}%, FSc {mdcat.weights.hssc}%, matric {mdcat.weights.ssc}%</td></tr>
            </tbody>
          </table>
        </div>
        <div>
          <h2>Last year, for reference</h2>
          <table className="pub-table">
            <tbody>
              <tr><td>MDCAT 2026</td><td>First set for 16 August, held on {mdcat.held2026}</td></tr>
              <tr><td>Paper</td><td>{subjects.map((s) => `${s.name} ${s.count}`).join(", ")}</td></tr>
            </tbody>
          </table>
        </div>
      </div>

      <h2>A study plan from now to the test</h2>
      <div className="pub-faq">
        {plan.map(([when, what]) => <details key={when} open><summary>{when}</summary><p>{what}</p></details>)}
      </div>
      <p className="note">More detail in <a href="/guides/how-to-prepare-for-mdcat">how to prepare for MDCAT</a>. Test yourself now with the <a href="/mdcat/mock-test">free mini mock</a>, or start with <a href="/mdcat/biology">Biology MCQs by chapter</a>.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q}><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
