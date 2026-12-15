import Shell from "@/components/public/Shell";
import { entry, faqData, ld, mdcat, next, nextChecked } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { uhs2026 } from "@/lib/test-day-2026";
import "../../landing-new.css";
import "../../public.css";

/* /mdcat/result: when the MDCAT result comes out, how to check it, and how the UHS 2026 result went.
   Facts and sources: lib/test-day-2026.ts. */
const f = (n: number) => n.toLocaleString("en-GB");
const pct = (n: number) => `${((n / uhs2026.appeared) * 100).toFixed(1)}%`;

export const metadata = pageMeta({
  title: `MDCAT Result ${next.year}: Date, How to Check, and 2026 Figures`,
  description: `MDCAT ${next.year} result: not out yet (checked ${nextChecked}). UHS announced 2026 on ${uhs2026.result}: ${f(uhs2026.appeared)} sat, ${f(uhs2026.passMbbs)} passed for MBBS. How to check and recheck.`,
  path: "/mdcat/result",
  updated: "2026-12-15",
});

const faqs = [
  { q: `When will the MDCAT ${next.year} result be announced?`, a: `A few days after the test, which is not announced yet (checked ${nextChecked}). In 2026 UHS held the test on ${uhs2026.test} and announced the result on ${uhs2026.result}.` },
  { q: "How do I check my MDCAT result?", a: "On the portal of the body that held your test (UHS, KMU, STS, BUMHS or NUMS), with your roll number or CNIC. Download the result card; you need it for admission." },
  { q: "What marks do I need to pass?", a: `${mdcat.pass.mbbs}% for MBBS and ${mdcat.pass.bds}% for BDS. Passing makes you eligible; a seat depends on your merit aggregate.` },
  { q: "How long is an MDCAT result valid?", a: `${entry.validYears} years, so a 2026 result can be used for admission in later sessions too.` },
  { q: "Can I get my result rechecked?", a: `Yes, through the body's review process. In 2026 UHS took recount applications online to ${uhs2026.reviewTo}, with a fee paid by bank challan, and decided them within five working days.` },
];

export default function Result() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Result", href: "/mdcat/result" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MDCAT result {next.year}{" "}<br /><span>date, how to check, and last year&apos;s figures</span></h1>
        <p className="asof">The MDCAT {next.year} result is not out yet. Checked {nextChecked}.</p>
      </header>

      <h2>UHS MDCAT 2026 result</h2>
      <p>UHS announced it on {uhs2026.result}, four days after the test.</p>
      <div className="pub-scroll">
        <table className="pub-table">
          <tbody>
            <tr><td>Registered</td><td>{f(uhs2026.registered)}</td></tr>
            <tr><td>Sat the test</td><td>{f(uhs2026.appeared)}</td></tr>
            <tr><td>Passed for MBBS ({mdcat.pass.mbbs}%)</td><td>{f(uhs2026.passMbbs)} ({pct(uhs2026.passMbbs)})</td></tr>
            <tr><td>Passed for BDS ({mdcat.pass.bds}%)</td><td>{f(uhs2026.passBds)} ({pct(uhs2026.passBds)})</td></tr>
            <tr><td>Scored 170 to 180</td><td>{f(uhs2026.top)} ({pct(uhs2026.top)})</td></tr>
          </tbody>
        </table>
      </div>
      <p className="note">Most students pass. What decides a public seat is the merit aggregate: see <a href="/mdcat/merit-list">closing merit</a> and work out yours with the <a href="/mdcat/aggregate-calculator">aggregate calculator</a> or the <a href="/mdcat/college-predictor">college predictor</a>.</p>

      <h2>After the result</h2>
      <ol>
        <li>Download and keep your result card.</li>
        <li>If you doubt your score, apply for recount before the body&apos;s deadline.</li>
        <li>Apply for admission on the university&apos;s portal (UHS, KMU, NUMS and the others open theirs after the result).</li>
      </ol>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((x) => <details key={x.q} open><summary>{x.q}</summary><p>{x.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
