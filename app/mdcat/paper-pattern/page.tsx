import Shell from "@/components/public/Shell";
import { checkedText, faqData, ld, mdcat, paperPath, papers, patternHistory, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { site } from "@/lib/site";
import "../../landing-new.css";
import "../../public.css";

/* The MDCAT paper pattern on its own page: marks per subject, time, passing marks, how the pattern changed since 2022
   and how many MCQs each UHS paper had. Students search for the pattern and the marks distribution apart from the
   syllabus, so this answers them directly; the full chapter list stays on /mdcat/syllabus. */
const need = (p: number) => Math.ceil((mdcat.mcqs * p) / 100);
const w = mdcat.weights;
const byYear = [...papers].sort((a, b) => b.year - a.year);

export const metadata = pageMeta({
  title: `UHS MDCAT Paper Pattern ${site.season}: Marks Distribution`,
  description: `The MDCAT is ${mdcat.mcqs} MCQs in ${mdcat.hours} hours: ${subjects.map((s) => `${s.name} ${s.count}`).join(", ")}. Passing marks, no negative marking, and how the pattern changed since 2022.`,
  path: "/mdcat/paper-pattern",
});

const faqs = [
  { q: "What is the MDCAT paper pattern?", a: `${mdcat.mcqs} MCQs in ${mdcat.hours} hours, on paper and in English, with one mark per question: ${subjects.map((s) => `${s.name} ${s.count}`).join(", ")}.` },
  { q: "What are the total marks of the MDCAT?", a: `${mdcat.mcqs}. Each of the ${mdcat.mcqs} MCQs carries one mark. The 2022 and 2023 papers had 200 MCQs, so older guides may say 200.` },
  { q: "What is the MDCAT marks distribution?", a: subjects.map((s) => `${s.name} ${s.count} (${Math.round((s.count / mdcat.mcqs) * 100)}%)`).join(", ") + "." },
  { q: "Is there negative marking in the MDCAT?", a: "No. A wrong answer costs nothing, so answer every question." },
  { q: "How many marks do I need to pass the MDCAT?", a: `${mdcat.pass.mbbs}% for MBBS and ${mdcat.pass.bds}% for BDS, which is ${need(mdcat.pass.mbbs)} and ${need(mdcat.pass.bds)} out of ${mdcat.mcqs}. Passing makes you eligible; seats go by aggregate.` },
  { q: "Is the UHS paper pattern different from KMU, Sindh and Balochistan?", a: "Yes. UHS in Punjab, KMU in Khyber Pakhtunkhwa and the universities in Sindh and Balochistan each set their own paper, but all follow PMDC's pattern and marks per subject." },
  { q: "How much does the MDCAT count in the aggregate?", a: `${w.mdcat}%. FSc counts for ${w.hssc}% and matric for ${w.ssc}%.` },
];

export default function MdcatPattern() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Paper pattern", href: "/mdcat/paper-pattern" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MDCAT paper pattern{" "}<br /><span>marks distribution and total marks</span></h1>
        <p className="lede">
          The MDCAT is <b>{mdcat.mcqs} MCQs in {mdcat.hours} hours</b>, one mark each, with no negative marking.
        </p>
        <p className="asof">Pattern as held on {mdcat.held2026}. Checked {checkedText}.</p>
      </header>

      <div className="pub-stats">
        <div><b>{mdcat.mcqs}</b> <span>MCQs, total marks</span></div>
        <div><b>{mdcat.hours} h</b> <span>for the whole paper</span></div>
        <div><b>{need(mdcat.pass.mbbs)}</b> <span>marks to pass for MBBS</span></div>
        <div><b>None</b> <span>negative marking</span></div>
      </div>

      <div className="pub-cols">
        <div>
          <h2>Marks per subject</h2>
          <table className="pub-table">
            <thead><tr><th>Subject</th><th className="n">MCQs</th><th className="n">Share</th></tr></thead>
            <tbody>{subjects.map((s) => <tr key={s.slug}><td><a href={`/mdcat/${s.slug}`}>{s.name}</a></td><td className="n">{s.count}</td><td className="n">{Math.round((s.count / mdcat.mcqs) * 100)}%</td></tr>)}</tbody>
            <tfoot><tr><td>Total</td><td className="n">{mdcat.mcqs}</td><td className="n">100%</td></tr></tfoot>
          </table>
        </div>
        <div>
          <h2>Passing marks</h2>
          <table className="pub-table">
            <thead><tr><th>Degree</th><th className="n">Percent</th><th className="n">Marks</th></tr></thead>
            <tbody>
              <tr><td>MBBS</td><td className="n">{mdcat.pass.mbbs}%</td><td className="n">{need(mdcat.pass.mbbs)}</td></tr>
              <tr><td>BDS</td><td className="n">{mdcat.pass.bds}%</td><td className="n">{need(mdcat.pass.bds)}</td></tr>
            </tbody>
            <tfoot><tr><td colSpan={3}>Aggregate: MDCAT {w.mdcat}%, FSc {w.hssc}%, matric {w.ssc}%</td></tr></tfoot>
          </table>
        </div>
      </div>

      <h2>How the pattern changed</h2>
      <table className="pub-table">
        <thead><tr><th>MCQs</th>{patternHistory.map((h) => <th key={h.year} className="n">{h.year}</th>)}<th className="n">2026</th></tr></thead>
        <tbody>
          {subjects.map((s, i) => (
            <tr key={s.slug}><td>{s.name}</td>{patternHistory.map((h) => <td key={h.year} className="n">{h.split[i]}</td>)}<td className="n">{s.count}</td></tr>
          ))}
        </tbody>
        <tfoot>
          <tr><td>Total</td>{patternHistory.map((h) => <td key={h.year} className="n">{h.total}</td>)}<td className="n">{mdcat.mcqs}</td></tr>
          <tr><td>Time</td>{patternHistory.map((h) => <td key={h.year} className="n">{h.time}</td>)}<td className="n">{mdcat.hours} hours</td></tr>
        </tfoot>
      </table>

      <h2>Questions in each UHS paper</h2>
      <table className="pub-table">
        <thead><tr><th>Paper</th><th className="n">Questions</th></tr></thead>
        <tbody>{byYear.map((p) => <tr key={p.year}><td><a href={paperPath(p.year)}>UHS MDCAT {p.year}</a></td><td className="n">{p.total}</td></tr>)}</tbody>
      </table>
      <p className="note">Papers up to 2019 had 200 to 220 MCQs on the old pattern. Counts under 220 or 200 leave out questions UHS cancelled. Each paper opens with every question solved. See the chapters behind each subject in the <a href="/mdcat/syllabus">MDCAT syllabus</a>, work out your merit with the <a href="/mdcat/aggregate-calculator">aggregate calculator</a>, or compare with the <a href="/nums-mdcat/paper-pattern">NUMS pattern</a>.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
