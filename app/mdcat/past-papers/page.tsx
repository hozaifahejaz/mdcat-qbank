import Shell from "@/components/public/Shell";
import { checkedText, data, faqData, ld, mdcat, slug, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { signupHref } from "@/lib/exams";
import "../../landing-new.css";
import "../../public.css";

const p = data.paper;

export const metadata = pageMeta({
  title: "MDCAT Past Papers with Answers (Solved, Chapter-wise)",
  description: `Solved MDCAT past papers with answers and explanations, sorted chapter by chapter. The UHS MDCAT ${p.year} paper in full, with free solved questions, and how to use past papers in your preparation.`,
  path: "/mdcat/past-papers",
});

/* The papers in the bank. Only UHS publishes its MDCAT papers, so this list grows as papers are rebuilt and checked. */
const papers = [
  { href: "/mdcat/past-paper-2026", name: `UHS MDCAT ${p.year}`, region: "Punjab", n: p.total, free: p.samples.length },
];

const faqs = [
  { q: "Where can I find MDCAT past papers with answers?", a: `The UHS MDCAT ${p.year} paper is on this site with answers and explanations for every question. UHS publishes its papers after the test; PMDC and the other provinces have not published theirs.` },
  { q: "Are these the real past paper questions?", a: "They are the questions of the published paper, rewritten in our own words with our own answers and explanations, since UHS published no answer key. Each was checked against the FSc textbook." },
  { q: "Should I solve past papers or chapter MCQs first?", a: "Chapter MCQs first. Past papers are best used in the last two months, timed, once every chapter has been covered, so they show you what to fix rather than what you have not read yet." },
  { q: "Do MDCAT questions repeat?", a: "Exact questions rarely repeat, but the same topics come up year after year. The chapter table below shows where the marks in the last paper came from." },
  { q: "Are NUMS and other provinces' past papers here?", a: "Not yet. NUMS and the other provinces have not published their papers. Our NUMS bank follows the NUMS syllabus chapter by chapter instead." },
];

export default function PastPapers() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Past papers", href: "/mdcat/past-papers" }];
  const top = subjects.flatMap((s) => (p.chapters[s.name] ?? []).slice(0, 3).map((c) => ({ ...c, s })));
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MDCAT past papers with answers</h1>
        <p className="lede">
          Solved MDCAT past papers, <b>with every answer explained</b> and every question sorted by syllabus chapter, so you can see where the marks come from.
          The papers follow the PMDC pattern: {mdcat.mcqs} MCQs in {mdcat.hours} hours with no negative marking.
        </p>
        <div className="pub-acts">
          <a className="x3-btn x3-blue" href={signupHref({ area: "medical", exam: "mdcat" })}>Start free</a>
          <a className="x3-btn x3-line" href="/mdcat/mock-test">Free mini mock</a>
        </div>
      </header>

      <h2>Papers</h2>
      <div className="pub-grid">
        {papers.map((x) => (
          <a key={x.href} className="tile big" href={x.href}><b>{x.name} paper with answers</b><small>{x.region} · {x.n} questions · {x.free} solved free</small></a>
        ))}
      </div>

      <h2>Most tested chapters in the {p.year} paper</h2>
      <table className="pub-table">
        <thead><tr><th>Chapter</th><th>Subject</th><th className="n">Questions</th></tr></thead>
        <tbody>
          {top.sort((a, b) => b.n - a.n).slice(0, 12).map((c) => (
            <tr key={c.s.name + c.chapter}><td><a href={`/mdcat/${c.s.slug}/${slug(c.chapter)}`}>{c.chapter}</a></td><td>{c.s.name}</td><td className="n">{c.n}</td></tr>
          ))}
        </tbody>
      </table>

      <h2>How to use past papers</h2>
      <div className="prose">
        <p>Sit a past paper the way you will sit the real one: all {mdcat.mcqs} questions, {mdcat.hours} hours, no breaks, no notes. Then spend as long again going through every wrong and guessed answer.</p>
        <p>Write down the chapter of every mistake. After two or three papers the same chapters keep showing up, and those are the ones to practice next on their <a href="/mdcat">chapter pages</a>.</p>
      </div>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q}><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">Checked {checkedText}.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
