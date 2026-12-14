import Shell from "@/components/public/Shell";
import { CHECKED, doctorMeta } from "@/lib/doctor-pages";
import { faqData, ld } from "@/lib/public";
import { mockFormats } from "@/lib/site";
import "../landing-new.css";
import "../public.css";

/* The Punjab postgraduate entry test, for searches on its pattern and Paper I syllabus. Official: UHS notification
   UHS/CoE/26/9066 (7 September 2026) and the UHS table of specifications (uhs.edu.pk/downloads/TOSPGETNEW.pdf).
   Pass mark, merit weight and option count are not in those, so the page leaves them out. */
const paper1 = mockFormats.bsc.split;
const paper2 = [
  "Medicine", "Obstetrics and Gynaecology", "Surgery Group 1 (general, urology, plastic and paediatric surgery)",
  "Surgery Group 2 (general, orthopaedic, cardiothoracic and neurosurgery)", "ENT", "Ophthalmology", "Pathology", "Radiology", "Psychiatry",
];

export const metadata = doctorMeta({
  title: "PGET Punjab: Pattern, Paper I and Paper II",
  description: "The UHS postgraduate entry test (PGET) for MS, MD, MDS and FCPS-II seats in Punjab: two papers of 100 MCQs in 2 hours each, the Paper I subject split and the Paper II specialities.",
  path: "/pget",
});

const faqs = [
  { q: "What is the PGET?", a: "The Postgraduate Entry Test, held by the University of Health Sciences (UHS), Lahore. From January 2027 it is required for MS, MD and MDS seats and for FCPS-II training seats under Punjab's central induction policy. It replaced JCAT." },
  { q: "What is the PGET pattern?", a: "Two papers. Paper I is basic medical sciences and is the same for every speciality. Paper II is the speciality you apply for. Each paper is 100 MCQs in 2 hours." },
  { q: "What comes in PGET Paper I?", a: `${paper1.map((p) => `${p.subject} ${p.count}`).join(", ")}, from the UHS table of specifications for MBBS graduates.` },
  { q: "Which specialities have a Paper II?", a: `UHS has published Paper II tables for ${paper2.length}: ${paper2.map((p) => p.split(" (")[0]).join(", ")}. Others follow the same two-paper pattern.` },
  { q: "Is PGET the same as FCPS Part 1?", a: "No. FCPS Part 1 is CPSP's own exam for each speciality. PGET is the Punjab entry test for training seats. Many doctors sit both, and the basic sciences overlap." },
];

export default function Pget() {
  const trail = [{ name: "Home", href: "/" }, { name: "PGET", href: "/pget" }];
  return (
    <Shell trail={trail} area="doctors" close={{ title: <>Practice PGET questions<br />in the app.</> }}>
      <header className="pub-head">
        <h1>PGET Punjab{" "}<br /><span>pattern, Paper I and Paper II</span></h1>
        <p className="lede">The UHS postgraduate entry test is <b>two papers of 100 MCQs</b>, <b>2 hours each</b>: Paper I on the basic medical sciences, Paper II on your speciality.</p>
        <p className="asof">From the UHS notification of 7 September 2026 and the UHS table of specifications. Checked {CHECKED}.</p>
      </header>

      <div className="pub-stats">
        <div><b>2</b> <span>papers</span></div>
        <div><b>100</b> <span>MCQs a paper</span></div>
        <div><b>2 hours</b> <span>a paper</span></div>
        <div><b>Jan 2027</b> <span>required from</span></div>
      </div>

      <h2>Paper I: basic medical sciences</h2>
      <table className="pub-table">
        <thead><tr><th>Subject</th><th className="n">MCQs</th></tr></thead>
        <tbody>{paper1.map((p) => <tr key={p.subject}><td>{p.subject}</td><td className="n">{p.count}</td></tr>)}</tbody>
        <tfoot><tr><td>Total</td><td className="n">{paper1.reduce((n, p) => n + p.count, 0)}</td></tr></tfoot>
      </table>
      <p className="note">This split is for MBBS graduates. Dental graduates sit their own Paper I.</p>

      <h2>Paper II: your speciality</h2>
      <p>UHS has published Paper II tables of specifications for these specialities:</p>
      <ul className="pub-rows">{paper2.map((p) => <li key={p}>{p}</li>)}</ul>
      <p className="note">Markhor Prep has Paper I and Paper II Medicine now. The other specialities follow.</p>
      <p className="note">Confirm your speciality&apos;s table on <a href="https://www.uhs.edu.pk" rel="noopener">uhs.edu.pk</a> before you plan, and see <a href="/fcps-part-1">FCPS Part 1</a> if you are sitting CPSP too.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
