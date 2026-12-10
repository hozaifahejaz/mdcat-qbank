import Shell from "@/components/public/Shell";
import PaperDeck from "@/components/public/PaperDeck";
import { boardPath, boards, bodyInfo, paperPath, papers, slug, subjects, type PaperData } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { signupHref } from "@/lib/exams";

/* A whole past paper, free to solve: one player with a tab per subject and a whole-paper mixed tab, every question
   with its full explanation, then where the questions came from chapter by chapter. `note` says where the paper and
   its answers come from. */
/* UHS papers live in `papers` (/mdcat/past-paper-YEAR); other bodies' papers carry `body` (/mdcat/kmu-past-paper-YEAR). */
const who = (p: PaperData) => {
  const body = p.body ?? "UHS";
  return { body, region: bodyInfo[body]?.region ?? "Punjab", path: p.body ? boardPath(p.body, p.year) : paperPath(p.year) };
};
const allPapers = () => [...papers, ...boards].map((o) => ({ o, ...who(o) }));

export const paperMeta = (p: PaperData) => {
  const w = who(p);
  return pageMeta({
    title: `${w.body} MDCAT ${p.year} Question Paper and Answer Key (Solved)`,
    description: `All ${p.samples.length} MCQs of the ${w.body} MDCAT ${p.year} paper (${w.region}) with the answer key and a full explanation for each. Free to solve, with the chapter each question came from.`,
    path: w.path,
  });
};

/* Minutes for the timed mode: one minute a question, as the real papers since 2025 allow (180 in 3 hours). */
const minutes = (p: PaperData) => p.samples.length;

// `pattern` and `plain` described the old glance box, removed 2026-12-02; kept so the year pages need no change.
export default function PaperPage({ p, note }: { p: PaperData; note: string; pattern?: string; plain?: boolean }) {
  const w = who(p);
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: `${p.body ? `${p.body} ` : ""}${p.year} paper`, href: w.path }];
  const sets = subjects.map((s) => ({ s, qs: p.samples.filter((q) => (q as { subject?: string }).subject === s.name) })).filter((x) => x.qs.length);
  const start = signupHref({ area: "medical", exam: "mdcat" });
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>{w.body} MDCAT {p.year} past paper{" "}<br /><span>solved, with full explanations</span></h1>
        <p className="lede">
          Solve <b>all {p.total} questions of the {w.body} MDCAT {p.year} paper</b>, the one sat in {w.region}, free on this page. Every answer is explained in full.
        </p>
        <div className="pub-acts" data-nosnippet>
          <a className="x3-btn x3-blue" href="#solve">Solve the paper</a>
          <a className="x3-btn x3-line" href={start}>Start free</a>
        </div>
      </header>

      <nav className="pp-jump pp-years" aria-label="Other papers">
        {allPapers().slice(0, 30).map((x) => x.path === w.path ? <b key={x.path}>{x.body} {x.o.year}</b> : <a key={x.path} href={x.path}>{x.body} {x.o.year}</a>)}
      </nav>

      <h2 id="solve" className="pp-anchor">Solve the paper</h2>
      <PaperDeck exam={minutes(p)} print groups={sets.map((x) => ({ name: x.s.name, qs: x.qs }))} title={`${w.body} MDCAT ${p.year}`} more={{ label: "Practice more, free", href: start }} />

      {/* The answer key on its own, in the order the player numbers the questions (subject by subject): what people
          searching "MDCAT 2026 key" want, without opening each explanation. */}
      <details className="pub-key" id="answer-key">
        <summary>Answer key: all {p.samples.length} answers</summary>
        {(() => {
          let n = 0;
          return sets.map(({ s, qs }) => (
            <div key={s.slug}>
              <h3>{s.name}</h3>
              <ol start={n + 1}>{qs.map((q) => { n++; return <li key={q.id}><b>{n}</b>{"ABCDE"[q.answer]}</li>; })}</ol>
            </div>
          ));
        })()}
      </details>

      <p className="note">Or solve one section on its own: {sets.map(({ s }, i) => <span key={s.slug}>{i > 0 && ", "}<a href={`${w.path}/${s.slug}`}>{s.name}</a></span>)}.</p>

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
        {" "}Every question by chapter: {sets.map(({ s }, i) => <span key={s.slug}>{i > 0 && ", "}<a href={`/mdcat/${s.slug}/past-papers`}>{s.name}</a></span>)}.
      </p>
    </Shell>
  );
}
