import Shell from "@/components/public/Shell";
import { boardPath, boards, faqData, ld, next, nextChecked, paperPath, papers } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { uhs2026 } from "@/lib/test-day-2026";
import "../../landing-new.css";
import "../../public.css";

/* /mdcat/answer-key: when the MDCAT keys come out and how to check your answers, with links to every paper the site
   has solved (each with its answer key). Facts and sources: lib/test-day-2026.ts. */
const uhs = [...papers].sort((a, b) => b.year - a.year);

export const metadata = pageMeta({
  title: `MDCAT Answer Key ${next.year} and Past Years (UHS, KMU, Sindh)`,
  description: `MDCAT ${next.year} answer key: not out yet (checked ${nextChecked}). UHS put its 2026 keys for codes A to D online the night of the test. Solved papers with keys from ${uhs.at(-1)!.year} to ${uhs[0]!.year}.`,
  path: "/mdcat/answer-key",
  updated: "2026-12-15",
});

const faqs = [
  { q: `When will the MDCAT ${next.year} answer key be released?`, a: `After the test, which is not announced yet (checked ${nextChecked}). In 2026 UHS put its keys online on ${uhs2026.key}, the same day as the test.` },
  { q: "Why are there several answer keys?", a: `Each paper comes in versions with the same questions in a different order. UHS used codes ${uhs2026.codes.join(", ")} in 2026. Use the key for the code printed on your paper.` },
  { q: "What if I think the key is wrong?", a: `Use the body's review process. In 2026 UHS opened a recount and review portal to ${uhs2026.reviewTo}; applications were decided within five working days, and the university's decision was final.` },
  { q: "Can I work out my score from the key?", a: "Yes. There is no negative marking, so count your right answers out of 180. Your MDCAT score is 50% of the merit aggregate." },
];

export default function AnswerKey() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Answer key", href: "/mdcat/answer-key" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MDCAT answer key {next.year}{" "}<br /><span>and every past key we have solved</span></h1>
        <p className="asof">The MDCAT {next.year} keys are not out yet. Checked {nextChecked}.</p>
      </header>

      <h2>How the 2026 keys came out</h2>
      <ul>
        <li>UHS held the test on {uhs2026.test} and put the keys for codes {uhs2026.codes.join(", ")} online {uhs2026.key}.</li>
        <li>PMDC told universities to publish the official key, give candidates a carbon copy of their answer sheet, and offer rechecking.</li>
        <li>The UHS result followed on {uhs2026.result}. See the <a href="/mdcat/result">result page</a>.</li>
      </ul>

      <h2>Solved papers with answer keys</h2>
      <div className="pub-scroll">
        <table className="pub-table">
          <thead><tr><th>Paper</th><th>Questions</th></tr></thead>
          <tbody>
            {uhs.map((p) => <tr key={p.year}><td><a href={paperPath(p.year)}>UHS MDCAT {p.year}</a></td><td>{p.total}</td></tr>)}
            {boards.map((b) => <tr key={`${b.body}${b.year}`}><td><a href={boardPath(b.body!, b.year)}>{b.body} MDCAT {b.year}</a></td><td>{b.total}</td></tr>)}
          </tbody>
        </table>
      </div>
      <p className="note">Every paper page shows the answer and an explanation for each question.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
