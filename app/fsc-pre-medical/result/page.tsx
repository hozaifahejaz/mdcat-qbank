import Shell from "@/components/public/Shell";
import { entry, faqData, ld, mdcat, next, nextChecked } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { lahore2026 } from "@/lib/fsc-2026";
import "../../landing-new.css";
import "../../public.css";

/* /fsc-pre-medical/result: when FSc results come out, how to check them, the 2026 Lahore figures, and what the result
   means for MDCAT admission. Facts and sources: lib/fsc-2026.ts. */
const f = (n: number) => n.toLocaleString("en-GB");
const { part2, part1Stats } = lahore2026;

export const metadata = pageMeta({
  title: `FSc Result ${next.year}: Date, How to Check, 2026 Pre-Medical Figures`,
  description: `FSc ${next.year} result: not out yet (checked ${nextChecked}). Lahore board's 2026 2nd year result came on ${lahore2026.part2Result}: ${part2.premed.pct}% of ${f(part2.premed.appeared)} pre-medical students passed.`,
  path: "/fsc-pre-medical/result",
  updated: "2026-12-15",
});

const faqs = [
  { q: `When will the FSc ${next.year} result be announced?`, a: `Not announced yet (checked ${nextChecked}). In 2026 the Lahore board gave the 2nd year result on ${lahore2026.part2Result} and the 1st year result on ${lahore2026.part1Result}. Punjab boards plan to bring the 1st year result forward to the second week of August from ${next.year}.` },
  { q: "How do I check my FSc result?", a: `On your board's website by roll number, or by SMS. For the Lahore board, send your roll number to ${lahore2026.sms}. The result gazette PDF can also be searched by name.` },
  { q: "What FSc marks do I need for MBBS?", a: `At least ${entry.hssc}% in FSc pre-medical (or equivalent) for MBBS and BDS. FSc is 40% of the merit aggregate, the MDCAT ${mdcat.weights.mdcat}% and matric ${mdcat.weights.ssc}%.` },
  { q: "Can I improve my FSc marks?", a: "Yes, by sitting the papers again in a later exam (improvement). Read the FSc improvement guide for how it affects admission." },
];

export default function Result() {
  const trail = [{ name: "Home", href: "/" }, { name: "FSc pre-medical", href: "/fsc-pre-medical" }, { name: "Result", href: "/fsc-pre-medical/result" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>FSc result {next.year}{" "}<br /><span>date, how to check, and 2026 figures</span></h1>
        <p className="asof">The {next.year} results are not out yet. Checked {nextChecked}.</p>
      </header>

      <h2>Lahore board 2026 results</h2>
      <div className="pub-scroll">
        <table className="pub-table">
          <thead><tr><th></th><th>2nd year</th><th>1st year</th></tr></thead>
          <tbody>
            <tr><td>Announced</td><td>{lahore2026.part2Result}</td><td>{lahore2026.part1Result}</td></tr>
            <tr><td>Sat (all groups)</td><td>{f(part2.appeared)}</td><td>{f(part1Stats.appeared)}</td></tr>
            <tr><td>Passed (all groups)</td><td>{f(part2.passed)} ({part2.pct}%)</td><td>{f(part1Stats.passed)} ({part1Stats.pct}%)</td></tr>
            <tr><td>Pre-medical sat</td><td>{f(part2.premed.appeared)}</td><td>{f(part1Stats.premed.appeared)}</td></tr>
            <tr><td>Pre-medical passed</td><td>{f(part2.premed.passed)} ({part2.premed.pct}%)</td><td>{f(part1Stats.premed.passed)} ({part1Stats.premed.pct}%)</td></tr>
          </tbody>
        </table>
      </div>
      <p className="note">The Lahore board covers Lahore, Kasur, Sheikhupura and Nankana Sahib. Each Punjab board publishes its own gazette.</p>

      <h2>After the result</h2>
      <ol>
        <li>Check your marks are at least {entry.hssc}%, the least PMDC accepts for MBBS and BDS.</li>
        <li>Work out your merit with the <a href="/mdcat/aggregate-calculator">aggregate calculator</a>.</li>
        <li>If you studied A levels or abroad, get <a href="/ibcc-equivalence-calculator">IBCC equivalence</a>.</li>
        <li>Apply for rechecking within the board&apos;s deadline (15 days at Lahore in 2026) if a paper looks wrong.</li>
      </ol>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((x) => <details key={x.q} open><summary>{x.q}</summary><p>{x.a}</p></details>)}
      </div>
      <p className="note">See also the <a href="/guides/fsc-improvement-for-mdcat">FSc improvement guide</a>, the <a href="/fsc-pre-medical/date-sheet">FSc date sheet</a> and the <a href="/mdcat/result">MDCAT result</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
