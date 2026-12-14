import Shell from "@/components/public/Shell";
import { CHECKED, doctorMeta } from "@/lib/doctor-pages";
import { faqData, ld } from "@/lib/public";
import "../landing-new.css";
import "../public.css";

/* FCPS Part 1, for searches on its pattern, subjects and dates. Official: the CPSP notice for the January 2027
   sitting (No. F-1/Exam-27/CPSP-01, 2 October 2026), the CPSP exam dates notice (19 May 2026) and cpsp.edu.pk. */
const subjects = [
  "Anaesthesiology", "Community Medicine", "Dentistry", "Diagnostic Radiology", "ENT", "Medicine and Allied",
  "Obstetrics and Gynaecology", "Ophthalmology", "Pathology", "Psychiatry", "Surgery and Allied",
];
const dates = ["5 January 2027", "6 April 2027", "6 July 2027", "5 October 2027"];

export const metadata = doctorMeta({
  title: "FCPS Part 1: Pattern, Subjects and 2027 Dates",
  description: "CPSP FCPS Part 1: a different exam for each of 11 subjects, two papers of 100 single-best MCQs with five options in 2 hours each on computer, and the 2027 exam dates.",
  path: "/fcps-part-1",
});

const faqs = [
  { q: "Is FCPS Part 1 the same for every speciality?", a: `No. CPSP holds Part 1 in ${subjects.length} subjects, and you sit the one for the training you want: Medicine and Allied for the medical specialities, Surgery and Allied for the surgical ones, and so on.` },
  { q: "What is the FCPS Part 1 pattern?", a: "Paper I and Paper II, each 100 single-best-answer MCQs with five options (A to E), 2 hours a paper, on computer." },
  { q: "Can I go back to a question in FCPS Part 1?", a: "No. Once you press Next you can't return to that question. A question you skip comes back once, after the last one." },
  { q: "When is FCPS Part 1 in 2027?", a: `${dates.join(", ")}. Apply about nine weeks before your sitting.` },
  { q: "How much is the FCPS Part 1 fee?", a: "Rs 25,050 for the January 2027 sitting, more after the closing date. Check the notice for your sitting on cpsp.edu.pk." },
  { q: "How many times can I sit FCPS Part 1 in a year?", a: "Up to three of the four sittings in a year. A pass lets you start training within three years." },
  { q: "Are there FCPS Part 1 sample papers?", a: "Yes. CPSP has short demo papers on cpsp.edu.pk/exam (sign in as a guest) for several subjects. CPSP does not publish past papers." },
];

export default function FcpsPart1() {
  const trail = [{ name: "Home", href: "/" }, { name: "FCPS Part 1", href: "/fcps-part-1" }];
  return (
    <Shell trail={trail} area="doctors" close={{ title: <>Practice FCPS Part 1 questions<br />in the app.</> }}>
      <header className="pub-head">
        <h1>FCPS Part 1{" "}<br /><span>pattern, subjects and 2027 dates</span></h1>
        <p className="lede">CPSP sets a <b>different Part 1 for each subject</b>. Every one is <b>two papers of 100 single-best MCQs</b>, five options each, in <b>2 hours a paper</b>, on computer.</p>
        <p className="asof">From the CPSP notice for the January 2027 sitting and cpsp.edu.pk. Checked {CHECKED}.</p>
      </header>

      <div className="pub-stats">
        <div><b>{subjects.length}</b> <span>subjects</span></div>
        <div><b>2 x 100</b> <span>MCQs</span></div>
        <div><b>2 hours</b> <span>a paper</span></div>
        <div><b>A to E</b> <span>five options</span></div>
      </div>

      <h2>The {subjects.length} subjects</h2>
      <ul className="pub-rows">{subjects.map((s) => <li key={s}>{s}</li>)}</ul>
      <p className="note">Dentistry is for BDS graduates. Pick the subject that leads to the training you want. Markhor Prep has Medicine and Allied now; the other subjects follow.</p>

      <h2>How the computer test works</h2>
      <ul className="pub-rows one">
        <li>Each paper is 100 questions in 2 hours.</li>
        <li>Once you press Next you can&apos;t go back to that question.</li>
        <li>A question you skip comes back once, after the last one.</li>
      </ul>

      <h2>2027 dates</h2>
      <ul className="pub-rows">{dates.map((d) => <li key={d}>{d}</li>)}</ul>
      <p className="note">Confirm the dates and fee for your sitting on <a href="https://www.cpsp.edu.pk" rel="noopener">cpsp.edu.pk</a>. Sitting the Punjab entry test too? See <a href="/pget">PGET</a>.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
