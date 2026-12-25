import Shell from "@/components/public/Shell";
import { Drawn, ToolHead, ToolHero } from "@/components/public/Drawn";
import { nextChecked as checkedText, faqData, ld, mdcat, next, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { signupHref } from "@/lib/exams";
import "../../landing-new.css";
import "../../public.css";
import "../../tools.css";

export const metadata = pageMeta({
  title: `MDCAT ${next.year} Registration, Date and Syllabus: Latest Update`,
  description: `MDCAT ${next.year} date: not announced by PMDC yet (checked ${checkedText}). The 2026 test was on 20 September, after registration from 22 June to 13 July.`,
  path: "/mdcat/2027",
  updated: "2026-12-25",
});

/* A plan from December to the test. If PMDC moves the test closer to the FSc exams, the same steps hold, earlier. */
const plan = [
  ["Dec to Feb", "Biology and Chemistry", "A chapter at a time, with MCQs the same day."],
  ["Mar to Apr", "Physics, English, LR", "Keep 20 Biology MCQs a day. FSc exams come first."],
  ["May to Jun", "Fix weak chapters", "Second pass, weakest first. A timed half-paper weekly."],
  ["Jul to test", "Full mocks", "180 MCQs in 3 hours every week, then review."],
] as const;

const faqs = [
  { q: `When will MDCAT ${next.year} be held?`, a: `Not announced yet. MDCAT 2026 was first set for 16 August and held on 20 September 2026. This page changes the day PMDC issues a notice.` },
  { q: `What is the expected date of MDCAT ${next.year}?`, a: `Not announced. If PMDC keeps the 2026 timing, expect registration in June and the test in August or September ${next.year}; MDCAT 2026 was held on 20 September. If the test moves next to the FSc exams, both will come earlier in the year.` },
  { q: `Will the MDCAT syllabus change in ${next.year}?`, a: "PMDC has announced no change. The current syllabus, issued in June 2025, is the one to prepare on." },
  { q: `How to prepare for MDCAT ${next.year}?`, a: `Start with Biology and Chemistry, which are ${subjects[0]!.count + subjects[1]!.count} of the ${mdcat.mcqs} MCQs. Practice MCQs on every chapter as you finish it, fix your weakest chapters next, and sit a full timed mock every week in the last two months.` },
  { q: "Can I clear MDCAT in one month?", a: `You can pass it, since passing needs ${mdcat.pass.mbbs}% for MBBS. A public medical college seat usually needs far more. With one month, do MCQs from the highest-weight Biology and Chemistry chapters and two or three full mocks.` },
  { q: `When does MDCAT ${next.year} registration open?`, a: `Not announced: as of ${checkedText}, PMDC has issued no notice with registration dates, fee or test date. In 2026 registration ran from 22 June to 13 July (extended from 8 July), with a late fee to 18 July. If the test moves next to the FSc exams, registration will come earlier in the year.` },
  { q: `Will MDCAT ${next.year} be held right after the FSc exams?`, a: "Possibly. The federal health minister has said so, but PMDC has not confirmed it in a notice. If it happens, there is no gap after the board exams, so prepare for both together from now." },
];

export default function Mdcat2027() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: `MDCAT ${next.year}`, href: "/mdcat/2027" }];
  return (
    <Shell trail={trail}>
      <div className="tl">
        <ToolHero kicker={`Updated ${checkedText}`} title={`MDCAT ${next.year}`} accent="What we know so far" left="calendar" right="stethoscope"
          sub={<><b>As of {checkedText}, PMDC has not announced the MDCAT {next.year} date or registration.</b> Here is what is settled, and a plan that works either way.</>}>
          <a className="x3-btn x3-blue x3-big" href={signupHref({ area: "medical", exam: "mdcat" })}>Start preparing free</a>
        </ToolHero>

        <div className="tl-facts">
          <div className="tl-fact x3-card"><span className="tl-pill">Waiting for PMDC</span><small>Test date</small><b>Not announced</b> <span>May move closer to FSc exams.</span></div>
          <div className="tl-fact x3-card"><span className="tl-pill ok">No change</span><small>Syllabus</small><b>Same as 2026</b> <span><a href="/mdcat/syllabus">See every chapter</a></span></div>
          <div className="tl-fact x3-card"><span className="tl-pill ok">As in 2026</span><small>Paper</small><b>{mdcat.mcqs} MCQs</b> <span>{mdcat.hours} hours, no negative marking.</span></div>
          <div className="tl-fact x3-card"><span className="tl-pill ok">PMDC rule</span><small>Passing marks</small><b>{mdcat.pass.mbbs}% · {mdcat.pass.bds}%</b> <span>MBBS · BDS</span></div>
        </div>

        <section className="tl-sec">
          <ToolHead title={`MDCAT ${next.year} registration`} sub={`Not open yet. Checked ${checkedText}.`} />
          <p className="tl-note">PMDC opens registration online at <a href="https://pmdc.pk" rel="noopener">pmdc.pk</a> a few weeks before the test. In 2026 it ran from 22 June to 13 July for Rs 9,000 (extended from 8 July), and to 18 July for Rs 13,000. Step by step: <a href="/guides/how-to-register-for-mdcat">how to register for MDCAT {next.year}</a>. After that come the <a href="/mdcat/admit-card">admit card</a>, the <a href="/mdcat/answer-key">answer key</a> and the <a href="/mdcat/result">result</a>.</p>
          <p className="tl-note">Have these ready to apply on the first day:</p>
          <ul className="tl-list">
            <li>CNIC or B-form</li>
            <li>A recent passport-size photo</li>
            <li>Matric result</li>
            <li>FSc result or roll number</li>
            <li>Your province of domicile (you sit that province&apos;s paper)</li>
          </ul>
        </section>

        <section className="tl-sec">
          <ToolHead title={`If MDCAT ${next.year} comes right after FSc`} sub="Reported, not yet confirmed by PMDC." />
          <p className="tl-note">{next.talk} If it happens, registration and the test come months earlier than in 2026, with no summer between the board exams and the MDCAT. The safe plan: finish Biology and Chemistry with MCQs before your FSc exams start. See <a href="/guides/mdcat-and-fsc-together">how to prepare for MDCAT and FSc together</a>.</p>
        </section>

        <section className="tl-sec">
          <ToolHead title="Your plan" sub="Four steps from now to the test." />
          <ol className="tl-steps">
            {plan.map(([when, what, how], i) => (
              <li key={when}><i>{i + 1}</i><small>{when}</small><b>{what}</b><p>{how}</p></li>
            ))}
          </ol>
        </section>

        <section className="tl-sec">
          <ToolHead title="Start here" />
          <div className="tl-go">
            <a className="x3-card" href="/mdcat/full-mock-test"><Drawn name="stopwatch" /><b>Full mock test</b> <span>{mdcat.mcqs} MCQs, {mdcat.hours} hours</span></a>
            <a className="x3-card" href="/mdcat/aggregate-calculator"><Drawn name="calculator" /><b>Aggregate calculator</b> <span>See what you need</span></a>
            <a className="x3-card" href="/mdcat/past-papers"><Drawn name="papers" /><b>Past papers</b> <span>Solved, with answers</span></a>
          </div>
        </section>

        <section className="tl-sec">
          <ToolHead title="Questions" />
          <div className="pub-faq">
            {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
          </div>
        </section>
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
