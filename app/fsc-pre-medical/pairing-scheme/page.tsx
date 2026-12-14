import Shell from "@/components/public/Shell";
import { faqData, ld } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../../landing-new.css";
import "../../public.css";

/* FSc pre-medical paper pattern and "pairing scheme" for Biology, Chemistry and Physics. Sources, read 11 December 2026:
   - FBISE notification 1-10/FBISE/RES/242 of 7 August 2026 (fbise.edu.pk/notifications/Notification_of_50_percent_Pattern_2026.pdf):
     50% MCQs and 50% descriptive in Mathematics, Biology, Chemistry, Physics and Computer Science; HSSC-I fresh students
     from the 2nd Annual 2026, all HSSC-I from the 1st Annual 2027; HSSC-II from the 1st Annual 2028 for students who sat
     HSSC-I on it (and from 1st Annual 2027 for those who sat the 2nd Annual 2026 on it).
   - FBISE assessment frameworks and model papers, Curriculum 2022-23 (notification 1-10/FBISE/RES/415, 5 May 2025):
     HSSC-II Biology, Chemistry and Physics: Section A 17 MCQs (17 marks, 25 minutes), Section B 14 short questions of
     3 marks (42), Section C 4 extended questions (26), 85 marks; HSSC-I Biology and Physics (before the 50% pattern):
     17 + 39 (13 x 3) + 24 (4 x 6) = 80 marks. Unit lists from the same frameworks.
   - Punjab boards: BISE Lahore scheme of studies, Biology, Chemistry and Physics 85 marks a year and 30 practical. */
const updated = "2026-12-11";

export const metadata = pageMeta({
  title: "FSc Pairing Scheme and Paper Pattern 2027: Biology, Chemistry, Physics",
  description: "FSc 1st and 2nd year paper pattern for 2027: Punjab boards' 85-mark science papers, FBISE's new 50% MCQ pattern from 2027, the marks in each section, and what a chapter-wise pairing scheme can and cannot tell you.",
  path: "/fsc-pre-medical/pairing-scheme",
  updated,
});

const fbiseII: [string, string, string][] = [
  ["Section A", "17 MCQs, 1 mark each", "17 marks, 25 minutes"],
  ["Section B", "14 short questions, 3 marks each, each with an OR choice", "42 marks"],
  ["Section C", "4 extended questions (6 or 7 marks), each with an OR choice", "26 marks"],
  ["Total", "Sections B and C together in 2 hours 35 to 45 minutes", "85 marks"],
];

const units: { t: string; list: string[] }[] = [
  { t: "FBISE Biology, HSSC-I", list: ["Cells and subcellular organelles", "Molecular biology", "Enzymes", "Bioenergetics", "Acellular life", "Prokaryotes", "Protists and fungi", "Plantae", "Diversity in plant functions", "Animalia", "Reproduction", "Inheritance", "Chromosomes and DNA", "Evolution", "Ecology"] },
  { t: "FBISE Physics, HSSC-I", list: ["Measurements", "Vectors", "Translatory motion", "Rotational and circular motion", "Work and kinetic energy", "Fluid dynamics", "Deformation of solids", "Heat and thermodynamics", "Waves", "Electrostatics", "Electricity", "Magnetism", "Relativity", "Particle physics"] },
  { t: "FBISE Physics, HSSC-II", list: ["Gravitational potential", "Statistical mechanics and thermodynamics", "Simple harmonic motion", "Diffraction and interference", "Electrostatics", "Alternating current", "Quantum physics", "Nuclear physics", "Cosmology", "Earth climate", "Medical imaging"] },
];

const faqs = [
  { q: "Is there an official chapter-wise pairing scheme for FSc 2027?", a: "Punjab's boards publish the scheme of studies and model papers, not a chapter-wise pairing scheme. The pairing schemes shared online are teachers' guesses from past papers. FBISE publishes a table of specifications with each model paper, which shows how marks spread over units. Prepare every chapter." },
  { q: "What is the FBISE 50% MCQ pattern?", a: "From FBISE's notification of 7 August 2026, Biology, Chemistry, Physics, Mathematics and Computer Science papers are half MCQs and half descriptive questions. It applies to every HSSC-I student from the 1st Annual Examination 2027, and to HSSC-II from 2028 for students who sat HSSC-I on it." },
  { q: "How many marks is FSc Biology in Punjab?", a: "85 marks in the 1st year and 85 in the 2nd year for theory, plus 30 for the practical, on the Punjab boards' scheme of studies. Chemistry and Physics are the same." },
  { q: "How many MCQs are in the FBISE 2nd year science papers?", a: "17 MCQs worth one mark each in 25 minutes, in FBISE's HSSC-II model papers for Biology, Chemistry and Physics, followed by 14 short questions and 4 extended questions for a total of 85 marks." },
  { q: "Does the MDCAT follow the FSc pairing scheme?", a: "No. The MDCAT draws its MCQs from the whole PMDC syllabus, which covers both FSc years. A chapter you skip for the board exam can still come in the MDCAT." },
];

export default function PairingScheme() {
  const trail = [{ name: "Home", href: "/" }, { name: "FSc pre-medical", href: "/fsc-pre-medical" }, { name: "Pairing scheme", href: "/fsc-pre-medical/pairing-scheme" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>FSc pairing scheme and paper pattern 2027{" "}<br /><span>Biology, Chemistry and Physics</span></h1>
        <p className="lede">Punjab&apos;s science papers are <b>85 marks a year</b> plus a 30-mark practical. FBISE moves to a <b>50% MCQ pattern</b> for 1st year from 2027.</p>
        <p className="asof">From the boards&apos; own notices and model papers. Checked 11 December 2026.</p>
      </header>

      <div className="pub-stats">
        <div><b>85</b> <span>marks a year, each science, Punjab</span></div>
        <div><b>30</b> <span>practical marks, each science</span></div>
        <div><b>50%</b> <span>MCQs in FBISE papers from 2027 (1st year)</span></div>
        <div><b>17</b> <span>MCQs in FBISE&apos;s 2nd year model papers</span></div>
      </div>

      <h2>Punjab boards</h2>
      <p>All Punjab boards (Lahore, Rawalpindi, Gujranwala, Faisalabad, Multan, Sargodha, Bahawalpur, Sahiwal, DG Khan) use one scheme of studies:</p>
      <ul>
        <li>Biology, Chemistry and Physics carry 85 theory marks in each year and 30 practical marks.</li>
        <li>Each paper has an objective part of MCQs, answered on a bubble sheet, and a subjective part of short and long questions.</li>
      </ul>
      <p>Check your board&apos;s latest model paper for the exact split before the exam.</p>
      <p>Your total marks on this scheme: <a href="/fsc-pre-medical">FSc pre-medical subjects and total marks</a>.</p>

      <h2>FBISE (Federal Board)</h2>
      <p>FBISE&apos;s model papers for the new curriculum (2022-23) set this pattern for 2nd year Biology, Chemistry and Physics:</p>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>Part</th><th>What it has</th><th>Marks</th></tr></thead>
        <tbody>{fbiseII.map(([a, b, c]) => <tr key={a}><td>{a}</td><td>{b}</td><td>{c}</td></tr>)}</tbody>
      </table></div>
      <p>By its notification of 7 August 2026, FBISE switches these subjects to <b>50% MCQs and 50% descriptive</b>: for all 1st year students from the 1st Annual Examination 2027, and for 2nd year from 2028 for students who sat 1st year on the new pattern.</p>

      <h2>Units FBISE examines</h2>
      <div className="pub-cols">
        {units.map((u) => (
          <div key={u.t}>
            <h3>{u.t}</h3>
            <table className="pub-table"><tbody>{u.list.map((x, i) => <tr key={x}><td>{i + 1}. {x}</td></tr>)}</tbody></table>
          </div>
        ))}
      </div>
      <p className="note">Units as FBISE&apos;s assessment frameworks name them. Punjab&apos;s chapters for the same subjects are on the <a href="/fsc-pre-medical/biology-1st-year">Biology</a>, <a href="/fsc-pre-medical/chemistry-1st-year">Chemistry</a> and <a href="/fsc-pre-medical/physics-1st-year">Physics</a> chapter pages.</p>

      <h2>About chapter-wise pairing schemes</h2>
      <p>No board publishes a chapter-wise &quot;pairing&quot; of which chapters will share a question. Schemes passed around before exams are guesses from past papers and change between boards and years.</p>
      <p>A safer plan is to cover every chapter, and to practice MCQs on each, since MCQs are now a bigger share of the paper and the whole syllabus comes again in the <a href="/mdcat">MDCAT</a>.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
