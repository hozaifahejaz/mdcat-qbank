import Shell from "@/components/public/Shell";
import QuizDeck from "@/components/public/QuizDeck";
import { mdcat, paperPath, papers, slug, subjects, type PaperData } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { signupHref } from "@/lib/exams";

/* A whole past paper, free to solve: the pattern, where its questions came from chapter by chapter, then one player
   per subject with every question and its full explanation. `note` says where the paper and its answers come from;
   `pattern` replaces the opening words of the glance box when a year's pattern differed from today's,
   and `plain` leaves out the marking note for those years. */
export const paperMeta = (p: PaperData) => pageMeta({
  title: `UHS MDCAT ${p.year} Past Paper Solved: All ${p.total} MCQs with Answers`,
  description: `The UHS (Punjab) MDCAT ${p.year} paper: pattern, which chapters its questions came from, and all ${p.samples.length} questions to solve free with answers and full explanations.`,
  path: paperPath(p.year),
});

export default function PaperPage({ p, note, pattern, plain }: { p: PaperData; note: string; pattern?: string; plain?: boolean }) {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: `${p.year} paper`, href: paperPath(p.year) }];
  const sets = subjects.map((s) => ({ s, qs: p.samples.filter((q) => (q as { subject?: string }).subject === s.name) })).filter((x) => x.qs.length);
  const top = sets.map((x) => ({ s: x.s, first: p.chapters[x.s.name]?.[0] })).filter((x) => x.first);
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

      <aside className="pub-box">
        <h2>The paper at a glance</h2>
        <p>
          {pattern ?? `The paper had ${p.total} MCQs in ${mdcat.hours} hours`} ({sets.map((x) => `${x.s.name} ${x.qs.length}`).join(", ")}){plain ? "" : ", with no negative marking"}.
          The most tested chapter in each subject was {top.map((x) => `${x.first!.chapter} in ${x.s.name} (${x.first!.n})`).join(", ")}.
        </p>
      </aside>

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

      <h2 id="solve" className="pp-anchor">Solve the paper</h2>
      <p className="pp-jump">
        {sets.map((x) => <a key={x.s.slug} href={`#${x.s.slug}`}>{x.s.name}<span>{x.qs.length}</span></a>)}
      </p>
      {sets.map((x) => (
        <section key={x.s.slug} id={x.s.slug} className="pp-set pp-anchor">
          <QuizDeck questions={x.qs} title={`${x.s.name} · UHS MDCAT ${p.year}`} more={{ label: "Practice more, free", href: start }} />
        </section>
      ))}

      <p className="note">
        {note}
        {others.length > 0 && <> More solved papers: {others.map((o, i) => <span key={o.year}>{i > 0 && ", "}<a href={paperPath(o.year)}>UHS MDCAT {o.year}</a></span>)}.</>}
      </p>
    </Shell>
  );
}
