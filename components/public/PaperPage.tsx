import Shell from "@/components/public/Shell";
import PaperDeck from "@/components/public/PaperDeck";
import { paperPath, papers, slug, subjects, type PaperData } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { signupHref } from "@/lib/exams";

/* A whole past paper, free to solve: one player with a tab per subject and a whole-paper mixed tab, every question
   with its full explanation, then where the questions came from chapter by chapter. `note` says where the paper and
   its answers come from. */
export const paperMeta = (p: PaperData) => pageMeta({
  title: `UHS MDCAT ${p.year} Past Paper Solved: All ${p.total} MCQs with Answers`,
  description: `The UHS (Punjab) MDCAT ${p.year} paper: pattern, which chapters its questions came from, and all ${p.samples.length} questions to solve free with answers and full explanations.`,
  path: paperPath(p.year),
});

// `pattern` and `plain` described the old glance box, removed 2026-12-02; kept so the year pages need no change.
export default function PaperPage({ p, note }: { p: PaperData; note: string; pattern?: string; plain?: boolean }) {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: `${p.year} paper`, href: paperPath(p.year) }];
  const sets = subjects.map((s) => ({ s, qs: p.samples.filter((q) => (q as { subject?: string }).subject === s.name) })).filter((x) => x.qs.length);
  const others = papers.filter((o) => o.year !== p.year);
  const start = signupHref({ area: "medical", exam: "mdcat" });
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>UHS MDCAT {p.year} past paper<br /><span>solved, with full explanations</span></h1>
        <p className="lede">
          Solve <b>all {p.total} questions of the UHS MDCAT {p.year} paper</b>, the one sat in Punjab, free on this page. Every answer is explained in full.
        </p>
        <div className="pub-acts">
          <a className="x3-btn x3-blue" href="#solve">Solve the paper</a>
          <a className="x3-btn x3-line" href={start}>Start free</a>
        </div>
      </header>

      <h2 id="solve" className="pp-anchor">Solve the paper</h2>
      <PaperDeck groups={sets.map((x) => ({ name: x.s.name, qs: x.qs }))} title={`UHS MDCAT ${p.year}`} more={{ label: "Practice more, free", href: start }} />

      <h2>Questions per chapter</h2>
      <div className="pub-cols">
        {sets.map(({ s }) => (
          <table key={s.slug} className="pub-table">
            <thead><tr><th>{s.name}</th><th className="n">Questions</th></tr></thead>
            <tbody>
              {p.chapters[s.name].map((c) => (
                <tr key={c.chapter}><td><a href={`/mdcat/${s.slug}/${slug(c.chapter)}`}>{c.chapter}</a></td><td className="n">{c.n}</td></tr>
              ))}
            </tbody>
            <tfoot><tr><td>Total</td><td className="n">{p.chapters[s.name].reduce((n, c) => n + c.n, 0)}</td></tr></tfoot>
          </table>
        ))}
      </div>

      <p className="note">
        {note}
        {others.length > 0 && <> More solved papers: {others.map((o, i) => <span key={o.year}>{i > 0 && ", "}<a href={paperPath(o.year)}>UHS MDCAT {o.year}</a></span>)}.</>}
      </p>
    </Shell>
  );
}
