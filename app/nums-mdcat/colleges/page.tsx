import Shell from "@/components/public/Shell";
import { numsColleges, numsDesignated, numsFee } from "@/lib/colleges";
import { entry, faqData, ld, mdcat, nums } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../../landing-new.css";
import "../../public.css";

const rs = (n: number) => `Rs ${n.toLocaleString("en-GB")}`;
const w = mdcat.weights;
const seats = numsColleges.reduce((n, c) => n + (c.seats ?? 0), 0);

export const metadata = pageMeta({
  title: "NUMS Medical Colleges: List, Admission, Merit and Fee",
  description: `The ${numsColleges.length} medical colleges that admit on the NUMS MDCAT (Army Medical College, the CMH colleges, HITEC, Wah, KIMS, QIMS), how NUMS admission works, merit formula and the ${rs(numsFee.open)} confirmation fee.`,
  path: "/nums-mdcat/colleges",
  updated: "2026-12-07",
});

const faqs = [
  { q: "Which medical colleges come under NUMS?", a: `${numsColleges.length} colleges, led by Army Medical College, Rawalpindi, and the CMH colleges; all are in the table above. ${numsDesignated.join(", ")} also fill their designated seats through NUMS.` },
  { q: "How is NUMS merit worked out?", a: `NUMS test ${w.mdcat}%, FSc ${w.hssc}% and matric ${w.ssc}%, the same weights as the MDCAT. NUMS ranks every candidate on one list and fills colleges in order of preference.` },
  { q: "What is the NUMS admission fee?", a: `A confirmation fee of ${rs(numsFee.open)} for open merit (${rs(numsFee.foreign)} for overseas and dual national seats), paid to NUMS within two days of selection. The rest of the year's dues go to the college.` },
  { q: "Can I apply to NUMS colleges with my provincial MDCAT result?", a: "Open merit seats at NUMS colleges go on the NUMS MDCAT. Check the NUMS admission notice for your year before applying." },
  { q: "Do NUMS colleges publish closing merit?", a: "NUMS publishes selection lists by candidate, in rounds, on numspak.edu.pk, one per college. Merit falls a little with each list as seats move. The NUMS merit list page sets the last aggregate of every college side by side." },
];

export default function NumsColleges() {
  const trail = [{ name: "Home", href: "/" }, { name: "NUMS MDCAT", href: "/nums-mdcat" }, { name: "Colleges", href: "/nums-mdcat/colleges" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>NUMS medical colleges{" "}<br /><span>list, admission and fee</span></h1>
        <p className="lede"><b>{numsColleges.length} medical colleges</b> admit on the NUMS MDCAT: Army Medical College and the colleges affiliated with NUMS.</p>
        <p className="asof">From NUMS&apos;s 2026-27 selection lists and admission policy. Checked 7 December 2026.</p>
      </header>

      <div className="pub-stats">
        <div><b>{numsColleges.length}</b> <span>colleges on NUMS lists</span></div>
        <div><b>{seats.toLocaleString("en-GB")}+</b> <span>MBBS seats a year at the affiliated colleges</span></div>
        <div><b>{w.mdcat} / {w.hssc} / {w.ssc}</b> <span>test, FSc, matric weights</span></div>
        <div><b>{rs(numsFee.open)}</b> <span>confirmation fee</span></div>
      </div>

      <h2>The colleges</h2>
      <table className="pub-table">
        <thead><tr><th>College</th><th>City</th><th className="n">MBBS seats</th></tr></thead>
        <tbody>{numsColleges.map((c) => <tr key={c.name}><td>{c.name}</td><td>{c.city}</td><td className="n">{c.seats ?? ""}</td></tr>)}</tbody>
      </table>
      <p className="note">Seats are from PMDC&apos;s college list. {numsDesignated.join(", ")} fill their designated seats through NUMS as well.</p>

      <h2>How admission works</h2>
      <ol>
        <li>Sit the NUMS MDCAT ({nums.mcqs} MCQs in {nums.time}) and pass it: {mdcat.pass.mbbs}% for MBBS, {mdcat.pass.bds}% for BDS.</li>
        <li>Apply to NUMS with your college preferences. You need at least {entry.hssc}% in FSc pre-medical or an IBCC equivalent.</li>
        <li>NUMS ranks everyone by aggregate (test {w.mdcat}%, FSc {w.hssc}%, matric {w.ssc}%) and publishes selection lists in rounds.</li>
        <li>If selected, pay the {rs(numsFee.open)} confirmation fee to NUMS within two days, then the college&apos;s dues. Later lists can upgrade you to a college higher on your list.</li>
      </ol>
      <p className="note">Work out your NUMS aggregate with the <a href="/mdcat/aggregate-calculator/nums">NUMS aggregate calculator</a>. O and A level students can find their FSc equivalent with the <a href="/ibcc-equivalence-calculator">IBCC calculator</a>.</p>

      <h2>Fee</h2>
      <p>The confirmation fee goes to NUMS. The yearly tuition is set by each college within PMDC&apos;s cap for private colleges, so check the college&apos;s own fee notice. The <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a> explains the cap.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">Prepare with the <a href="/nums-mdcat/syllabus">NUMS syllabus</a>, the <a href="/nums-mdcat/paper-pattern">paper pattern</a> and the <a href="/nums-mdcat">NUMS question bank</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
