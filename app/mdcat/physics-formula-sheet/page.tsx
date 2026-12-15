import Shell from "@/components/public/Shell";
import { faqData, ld, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { formulaSheet } from "@/lib/physics-formulas";
import "../../landing-new.css";
import "../../public.css";

/* Every MDCAT physics formula on one page, by chapter (lib/physics-formulas.ts), each chapter linked to its MCQs. */
const n = formulaSheet.reduce((k, c) => k + c.rows.length, 0);
const physics = subjects.find((s) => s.name === "Physics")!;

export const metadata = pageMeta({
  title: "MDCAT Physics Formula Sheet: All Formulas by Chapter",
  description: `All ${n} MDCAT physics formulas on one page, chapter by chapter: motion, energy, waves, thermodynamics, electricity, magnetism, induction, AC, electronics and modern physics, with units and notes.`,
  path: "/mdcat/physics-formula-sheet",
  updated: "2026-12-15",
});

const faqs = [
  { q: "Are formulas given in the MDCAT?", a: "No. The paper gives no formula sheet and no calculator is allowed, so you need the formulas by heart and quick arithmetic." },
  { q: "How many physics questions come in the MDCAT?", a: `${physics.count} of the 180 MCQs. Many are short numericals that use one formula from this sheet.` },
  { q: "What is the best way to learn physics formulas?", a: "Learn one chapter's formulas, then solve 20 numericals on them the same day without a calculator. Write the ones you forget on a card and read it every morning until the test." },
];

export default function FormulaSheet() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Physics", href: "/mdcat/physics" }, { name: "Formula sheet", href: "/mdcat/physics-formula-sheet" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MDCAT physics formula sheet{" "}<br /><span>every formula, chapter by chapter</span></h1>
      </header>
      {formulaSheet.map((c) => (
        <section key={c.slug}>
          <h2>{c.chapter}</h2>
          <div className="pub-scroll"><table className="pub-table">
            <tbody>{c.rows.map(([w, f, note]) => <tr key={w}><td>{w}{note && <small>{note}</small>}</td><td><b>{f}</b></td></tr>)}</tbody>
          </table></div>
          <p className="note"><a href={`/mdcat/physics/${c.slug}`}>{c.chapter} MCQs</a></p>
        </section>
      ))}
      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">Practice: <a href="/mdcat/physics">all MDCAT physics chapters</a> and <a href="/guides/mdcat-physics-preparation">how to prepare physics</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
