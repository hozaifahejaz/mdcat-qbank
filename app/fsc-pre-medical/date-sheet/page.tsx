import Shell from "@/components/public/Shell";
import { faqData, ld, mdcat, next, nextChecked } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { lahore2026 } from "@/lib/fsc-2026";
import "../../landing-new.css";
import "../../public.css";

/* /fsc-pre-medical/date-sheet: when the FSc exams are. The 2027 date sheets are not out; the page shows how 2026 ran
   at the Lahore board and what has been announced for 2027. Facts and sources: lib/fsc-2026.ts. */
export const metadata = pageMeta({
  title: `FSc Date Sheet ${next.year}: 1st and 2nd Year (Punjab Boards)`,
  description: `FSc ${next.year} date sheet: not issued yet (checked ${nextChecked}). In 2026 Punjab's 2nd year papers began on ${lahore2026.part2Start} and 1st year ran ${lahore2026.part1}, with practicals in July.`,
  path: "/fsc-pre-medical/date-sheet",
  updated: "2026-12-15",
});

const faqs = [
  { q: `When will the FSc ${next.year} date sheet come out?`, a: `Not yet (checked ${nextChecked}). In 2026 the Lahore board issued its intermediate date sheet in early May, about two weeks before the first paper.` },
  { q: "When do FSc exams usually start in Punjab?", a: `In 2026, 2nd year (Part II) papers began on ${lahore2026.part2Start} and 1st year (Part I) ran ${lahore2026.part1}. All nine Punjab boards follow one schedule.` },
  { q: "When are the FSc practicals?", a: `After the theory papers. In 2026 the Lahore board held them in July: ${lahore2026.practicals.map(([s, d]) => `${s} ${d}`).join(", ")}.` },
  { q: "Will the FSc exams clash with the MDCAT?", a: `They did not in 2026: FSc ended in July and the MDCAT was on ${mdcat.held2026}. The ${next.year} MDCAT date is not announced; see MDCAT ${next.year}.` },
];

export default function DateSheet() {
  const trail = [{ name: "Home", href: "/" }, { name: "FSc pre-medical", href: "/fsc-pre-medical" }, { name: "Date sheet", href: "/fsc-pre-medical/date-sheet" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>FSc date sheet {next.year}{" "}<br /><span>1st and 2nd year, Punjab boards</span></h1>
        <p className="asof">The {next.year} date sheets are not out yet. Checked {nextChecked}.</p>
      </header>

      <h2>How 2026 ran (Lahore board)</h2>
      <div className="pub-scroll">
        <table className="pub-table">
          <tbody>
            <tr><td>2nd year (Part II) papers</td><td>From {lahore2026.part2Start}</td></tr>
            <tr><td>1st year (Part I) papers</td><td>{lahore2026.part1}</td></tr>
            {lahore2026.practicals.map(([s, d]) => <tr key={s}><td>{s} practical</td><td>{d}</td></tr>)}
            <tr><td>2nd year result</td><td>{lahore2026.part2Result}</td></tr>
            <tr><td>1st year result</td><td>{lahore2026.part1Result}</td></tr>
          </tbody>
        </table>
      </div>

      <h2>What is known about {next.year}</h2>
      <ul>
        <li>Punjab boards plan to announce 1st year results in the second week of August from {next.year}, earlier than in 2026.</li>
        <li>Papers will mix easy, hard and very hard questions from a new item bank, and marks will be given for each correct step.</li>
        <li>The nine boards plan e-sheets for four science subjects in {next.year}. Which subjects, and how students will answer, has not been announced.</li>
      </ul>
      <p className="note">For the paper pattern and marks in each section, see the <a href="/fsc-pre-medical/pairing-scheme">FSc pairing scheme and paper pattern</a>.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">Next: the <a href="/fsc-pre-medical/result">FSc result</a> and <a href="/mdcat/2027">MDCAT {next.year}</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
