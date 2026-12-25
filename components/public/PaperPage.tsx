import Shell from "@/components/public/Shell";
import PaperDeck from "@/components/public/PaperDeck";
import { paperPdf, paperPdfPage } from "@/lib/paper-pdfs";
import PaperList, { paperHours } from "@/components/public/PaperList";
import { boardPath, boards, bodyInfo, chapterPage, paperPath, papers, slug, subjects, type PaperData } from "@/lib/public";
import { firstFit, pageMeta, titleFits } from "@/lib/public-meta";
import { signupHref } from "@/lib/exams";

/* A whole past paper, free to solve: one player with a tab per subject and a whole-paper mixed tab, every question
   with its full explanation, then where the questions came from chapter by chapter. `note` says where the paper and
   its answers come from. */
/* UHS papers live in `papers` (/mdcat/past-paper-YEAR); other bodies' papers carry `body` (/mdcat/kmu-past-paper-YEAR). */
const who = (p: PaperData) => {
  const body = p.body ?? "UHS";
  return { body, region: bodyInfo[body]?.region ?? "Punjab", path: p.body ? boardPath(p.body, p.year) : paperPath(p.year) };
};

export const paperMeta = (p: PaperData) => {
  const w = who(p);
  return pageMeta({
    title: [`${w.body} MDCAT ${p.year} Past Paper with Answers and Explanations`, `${w.body} MDCAT ${p.year} Past Paper with Answers (Solved)`, `${w.body} MDCAT ${p.year} Past Paper with Answers`].find(titleFits) ?? `${w.body} MDCAT ${p.year} Solved Paper`,
    description: firstFit([
      `All ${p.samples.length} MCQs of the ${w.body} MDCAT ${p.year} paper (${w.region}) with the answer key and a full explanation for each. Free to solve, chapter by chapter.`,
      `All ${p.samples.length} MCQs of the ${w.body} MDCAT ${p.year} paper (${w.region}) with the answer key and a full explanation for each. Free to solve.`,
      `All ${p.samples.length} MCQs of the ${w.body} MDCAT ${p.year} paper (${w.region}) with the answer key and a full explanation for each.`,
    ]),
    path: w.path,
  });
};

/* Minutes for the timed mode: the time that paper was sat in (UHS papers by year, lib/site.ts paperMinutes; other
   bodies three hours). */
const minutes = (p: PaperData) => Math.round(paperHours(p) * 60);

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
          Solve <b>all {p.total} questions of the {w.body} MDCAT {p.year} paper</b> (sat in {w.region}) free on this page, each with a full explanation.
        </p>
      </header>

      {/* The player straight under the title (2026-12-12, phones first): the run of year links and the "Solve the
          paper" heading that used to stand above it moved below as "Other past papers". */}
      <div id="solve" className="pp-anchor pp-deck">
        <PaperDeck exam={minutes(p)} print pdf={paperPdf(p)} groups={sets.map((x) => ({ name: x.s.name, qs: x.qs }))} title={`${w.body} MDCAT ${p.year}`} more={{ label: "Practice more, free", href: start }} />
      </div>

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

      <p className="note">Want it on paper? <a href={paperPdfPage(p)}>Download the {w.body} MDCAT {p.year} paper as a PDF</a>, with the answer key and every answer explained.</p>

      <p className="note">Or solve one section on its own: {sets.map(({ s }, i) => <span key={s.slug}>{i > 0 && ", "}<a href={`${w.path}/${s.slug}`}>{s.name}</a></span>)}.</p>

      <h2>Questions per chapter</h2>
      <div className="pub-cols">
        {sets.map(({ s }) => (
          <table key={s.slug} className="pub-table">
            <thead><tr><th>{s.name}</th><th className="n">Questions</th></tr></thead>
            <tbody>
              {p.chapters[s.name].map((c) => (
                <tr key={c.chapter}><td>{chapterPage(s.name, c.chapter) ? <a href={chapterPage(s.name, c.chapter)}>{c.chapter}</a> : c.chapter}</td><td className="n">{c.n}</td></tr>
              ))}
            </tbody>
            <tfoot><tr><td>Total</td><td className="n">{p.chapters[s.name].reduce((n, c) => n + c.n, 0)}</td></tr></tfoot>
          </table>
        ))}
      </div>

      <h2>Other past papers</h2>
      <PaperList current={w.path} />

      <h2>About this paper</h2>
      <ul>{note.split(/(?<=\.)\s+(?=[A-Z])/).map((x) => <li key={x}>{x}</li>)}</ul>
      <p className="note">
        Every question by chapter: {sets.map(({ s }, i) => <span key={s.slug}>{i > 0 && ", "}<a href={`/mdcat/${s.slug}/past-papers`}>{s.name}</a></span>)}.
      </p>
    </Shell>
  );
}
