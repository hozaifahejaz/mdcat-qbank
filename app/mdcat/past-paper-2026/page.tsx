import Shell from "@/components/public/Shell";
import QuizDeck from "@/components/public/QuizDeck";
import { data, mdcat, slug, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../../landing-new.css";
import "../../public.css";
import { signupHref } from "@/lib/exams";

const p = data.paper;
const sets = subjects.map((s) => ({ s, qs: p.samples.filter((q) => (q as { subject?: string }).subject === s.name) })).filter((x) => x.qs.length);

export const metadata = pageMeta({
  title: `UHS MDCAT ${p.year} Past Paper Solved: All ${p.total} MCQs with Answers`,
  description: `The UHS (Punjab) MDCAT ${p.year} paper: pattern, which chapters its questions came from, and all ${p.samples.length} questions to solve free with answers and full explanations.`,
  path: "/mdcat/past-paper-2026",
});

export default function Paper() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: `${p.year} paper`, href: "/mdcat/past-paper-2026" }];
  const top = subjects.map((s) => ({ s, first: p.chapters[s.name]?.[0] })).filter((x) => x.first);
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>UHS MDCAT {p.year} past paper<br /><span>solved, with full explanations</span></h1>
        <p className="lede">
          Solve <b>all {p.total} questions of the UHS MDCAT {p.year} paper</b>, the one sat in Punjab, free on this page. Every answer is explained in full.
        </p>
        <div className="pub-acts">
          <a className="x3-btn x3-blue" href="#solve">Solve the paper</a>
          <a className="x3-btn x3-line" href={signupHref({ area: "medical", exam: "mdcat" })}>Start free</a>
        </div>
      </header>

      <aside className="pub-box">
        <h2>The paper at a glance</h2>
        <p>
          The paper followed the PMDC pattern: {mdcat.mcqs} MCQs in {mdcat.hours} hours ({subjects.map((s) => `${s.name} ${s.count}`).join(", ")}), with no negative marking.
          The most tested chapter in each subject was {top.map((x) => `${x.first!.chapter} in ${x.s.name} (${x.first!.n})`).join(", ")}.
        </p>
      </aside>

      <h2>Questions per chapter</h2>
      <div className="pub-cols">
        {subjects.filter((s) => p.chapters[s.name]).map((s) => (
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
          <QuizDeck questions={x.qs} title={`${x.s.name} · UHS MDCAT ${p.year}`} more={{ label: "Practice more, free", href: signupHref({ area: "medical", exam: "mdcat" }) }} />
        </section>
      ))}

      <p className="note">
        Each province sets its own MDCAT paper on the same PMDC syllabus, and this is the paper UHS published. The questions are rewritten in our own words, and the answers and explanations are our own working, since UHS published no answer key.
      </p>
    </Shell>
  );
}
