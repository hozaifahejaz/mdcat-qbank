import Shell from "@/components/public/Shell";
import { Drawn, ToolHead, ToolHero } from "@/components/public/Drawn";
import { boardPath, boards, bodyInfo, data, faqData, ld, mdcat, paperPath, papers, slug, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { paper as split } from "@/lib/site";
import "../../landing-new.css";
import "../../public.css";
import "../../tools.css";

const p = data.paper;

const years = papers.map((x) => x.year).reverse().join(", ").replace(/, (\d+)$/, " and $1");
const byBody = [...new Set(boards.map((b) => b.body))].map((body) => `${body} ${boards.filter((b) => b.body === body).map((b) => b.year).sort().join(" and ")}`).join(", ");
const otherList = boards.map((b) => `${b.body} ${b.year}`).join(", ").replace(/, ([^,]+)$/, " and $1");

export const metadata = pageMeta({
  title: "MDCAT Past Papers with Answers (Solved, Chapter-wise)",
  description: `Solved MDCAT past papers with answers: UHS ${papers[papers.length - 1].year} to ${papers[0].year}${byBody ? `, plus ${byBody}` : ""}. Free to solve in full, by chapter.`,
  path: "/mdcat/past-papers",
});

const faqs = [
  { q: "Where can I find MDCAT past papers with answers?", a: `The UHS MDCAT ${years} papers${otherList ? `, and the ${otherList} paper${boards.length > 1 ? "s" : ""}` : ""}, are here with answers and explanations for every question.` },
  { q: "Are these the real past paper questions?", a: "They are the questions of the published paper, rewritten in our own words with our own answers and full explanations. Every question of each paper is free to solve." },
  { q: "Where is the MDCAT answer key?", a: "Each paper page here has its full answer key, question by question, and an explanation for every answer. The university that holds the test publishes its own key after the test, and that key decides your result." },
  { q: "Can I download MDCAT past papers as a PDF?", a: "Each paper page has a Print button. It prints the paper with its answer key, and your browser can save that as a PDF." },
  { q: "Do MDCAT questions repeat?", a: "Exact questions rarely repeat, but the same topics come up year after year. The chart above shows where the marks in the last paper came from." },
  { q: "Are other provinces' past papers here?", a: `Yes: ${otherList ? `the ${otherList} paper${boards.length > 1 ? "s are" : " is"} here too, solved in full` : "they are being added"}, and more are being added. NUMS has not published its papers, so the NUMS bank follows the NUMS syllabus chapter by chapter instead.` },
];

export default function PastPapers() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Past papers", href: "/mdcat/past-papers" }];
  const colour = Object.fromEntries(split.map((x) => [x.subject, x.solid]));
  const top = subjects.flatMap((s) => (p.chapters[s.name] ?? []).map((c) => ({ ...c, s }))).sort((a, b) => b.n - a.n).slice(0, 8);
  const most = top[0]?.n ?? 1;
  return (
    <Shell trail={trail}>
      <div className="tl">
        <ToolHero kicker="Solved, chapter by chapter" title="MDCAT past papers" accent="with answers" left="papers" right="pencil"
          sub={<>Every question answered and explained, so you see <b>where the marks come from</b>.</>} />

        {papers.map((x) => (
          <article key={x.year} className="tl-paper x3-card">
            <div className="stub"><Drawn name="papers" /></div>
            <div className="body">
              <small>Punjab · {x.year}</small>
              <h3>UHS MDCAT {x.year} paper</h3>
              <dl>
                <div><dt>Questions</dt><dd>{x.total}</dd></div>
                <div><dt>Time</dt><dd>{x.year >= 2022 && x.year <= 2024 ? 3.5 : x.year <= 2019 ? 2.5 : mdcat.hours} hours</dd></div>
                <div><dt>Solved free</dt><dd>{x.samples.length >= x.total ? "All" : x.samples.length}</dd></div>
              </dl>
              <div className="tl-acts"><a className="x3-btn x3-blue" href={paperPath(x.year)}>Open the paper</a></div>
            </div>
          </article>
        ))}

        {boards.map((x) => (
          <article key={x.body! + x.year} className="tl-paper x3-card">
            <div className="stub"><Drawn name="papers" /></div>
            <div className="body">
              <small>{bodyInfo[x.body!]?.region} · {x.year}</small>
              <h3>{x.body} MDCAT {x.year} paper</h3>
              <dl>
                <div><dt>Questions</dt><dd>{x.total}</dd></div>
                <div><dt>Time</dt><dd>{mdcat.hours} hours</dd></div>
                <div><dt>Solved free</dt><dd>{x.samples.length >= x.total ? "All" : x.samples.length}</dd></div>
              </dl>
              <div className="tl-acts"><a className="x3-btn x3-blue" href={boardPath(x.body!, x.year)}>Open the paper</a></div>
            </div>
          </article>
        ))}

        <section className="tl-sec">
          <ToolHead title="Most tested chapters" sub={<>Questions per chapter in the {p.year} paper. Every paper since 2008: <a href="/mdcat/chapter-wise-weightage">chapter-wise weightage</a>.</>} />
          <div className="tl-bars x3-card">
            {top.map((c) => (
              <div key={c.s.name + c.chapter} className="tl-bar" style={{ "--c": colour[c.s.name] } as React.CSSProperties}>
                <a href={`/mdcat/${c.s.slug}/${slug(c.chapter)}`}>{c.chapter}<small>{c.s.name}</small></a>
                <em>{c.n}</em>
                <span><i style={{ width: `${(c.n / most) * 100}%` }} /></span>
              </div>
            ))}
          </div>
        </section>

        <section className="tl-sec">
          <ToolHead title="Past papers by subject" sub="Every paper's questions for one subject, sorted by chapter." />
          <div className="pub-grid">
            {subjects.map((s) => <a key={s.slug} className="tile" href={`/mdcat/${s.slug}/past-papers`}><b>{s.name}</b><em>Chapter-wise past paper MCQs</em></a>)}
          </div>
        </section>

        <section className="tl-sec">
          <ToolHead title="How to use a past paper" />
          <ol className="tl-how">
            <li className="x3-card"><b>Sit it timed</b><p>All {mdcat.mcqs} questions in {mdcat.hours} hours, no notes.</p></li>
            <li className="x3-card"><b>Review every miss</b><p>Read the explanation for each wrong or guessed answer.</p></li>
            <li className="x3-card"><b>Practice those chapters</b><p>Note the chapter of each mistake, then <a href="/mdcat">drill it</a>.</p></li>
          </ol>
        </section>

        <section className="tl-sec">
          <ToolHead title="Questions" />
          <div className="pub-faq">
            {faqs.map((f) => <details key={f.q}><summary>{f.q}</summary><p>{f.a}</p></details>)}
          </div>
        </section>
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
