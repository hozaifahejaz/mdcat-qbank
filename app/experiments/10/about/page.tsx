import { Bar, End, Foot, Head } from "@/components/experiment10/Public";
import { bankSize, subjects } from "@/lib/public";
import { site } from "@/lib/site";

/* Experiment 10, about: who we are in two lines, the numbers, and how every question is checked. */
const STEPS = [
  { t: "Written for the syllabus", d: "Every question is written for this bank from the official syllabus and its textbooks. Nothing is copied." },
  { t: "Answer checked", d: "The answer key is checked against the textbook, line by line." },
  { t: "Every option checked", d: "No second option can also be defended as right." },
  { t: "Fixed when reported", d: "Any student can report a question, and it is reviewed and corrected." },
];

export default function About() {
  return (
    <div className="l10">
      <Bar at="about" />
      <main>
        <Head kick="About us" title="Built in Pakistan, for Pakistani students." lead={`${site.name} is a practice tool for medical entrance exams, named after the markhor, our national animal. It is independent and not linked to PMDC, NUMS, AKU or any university.`} />

        <section className="s10 s10-tight">
          <div className="w10">
            <ul className="nums10">
              <li><b>{bankSize}</b><span>original MCQs</span></li>
              <li><b>{subjects.reduce((n, s) => n + s.chapters.length, 0)}</b><span>chapters covered</span></li>
              <li><b>3</b><span>tests: MDCAT, NUMS, AKU</span></li>
              <li><b>100</b><span>questions free</span></li>
            </ul>
          </div>
        </section>

        <section className="s10">
          <div className="w10">
            <h2 className="h10">How every question is checked</h2>
            <ol className="steps10">
              {STEPS.map((s, i) => <li key={s.t}><em>{i + 1}</em><b>{s.t}</b><p>{s.d}</p></li>)}
            </ol>
          </div>
        </section>

        <section className="s10">
          <div className="w10 two10">
            <div><h3>What it is</h3><p>A place to practice: pick a test and chapters, answer MCQs, and read why the right answer is right and why each wrong one is wrong. Then sit full mocks under the clock.</p></div>
            <div><h3>What it isn&apos;t</h3><p>A coaching course. There are no lectures to sit through, just practice, explanations and your marks, for a fraction of the price.</p></div>
          </div>
        </section>

        <End />
      </main>
      <Foot />
    </div>
  );
}
