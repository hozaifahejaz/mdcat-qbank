import Shell from "@/components/public/Shell";
import { checkedText, faqData, ld, mdcat, nums } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../../landing-new.css";
import "../../public.css";

const need = (p: number) => Math.ceil((nums.mcqs * p) / 100);
const w = mdcat.weights;

export const metadata = pageMeta({
  title: "NUMS MDCAT Paper Pattern 2027: MCQs, Time, Passing Marks",
  description: `NUMS MDCAT paper pattern: ${nums.mcqs} MCQs in ${nums.time}, marks per subject, passing marks for MBBS and BDS, negative marking and the psychological test.`,
  path: "/nums-mdcat/paper-pattern",
});

const faqs = [
  { q: "How many MCQs are in the NUMS MDCAT?", a: `${nums.mcqs} MCQs in ${nums.time}: ${nums.split.map(([s, n]) => `${s} ${n}`).join(", ")}. A psychological test of 50 items follows.` },
  { q: "What are the NUMS passing marks?", a: `${mdcat.pass.mbbs}% for MBBS and ${mdcat.pass.bds}% for BDS under PMDC's rules, which is ${need(mdcat.pass.mbbs)} and ${need(mdcat.pass.bds)} marks out of ${nums.mcqs}. Passing makes you eligible; seats go by aggregate.` },
  { q: "Does the NUMS MDCAT have negative marking?", a: "No. A wrong answer costs nothing, so answer every question." },
  { q: "Is the NUMS test out of 200 or 150?", a: `The subject paper announced for 2026 has ${nums.mcqs} MCQs. Older papers had 200, so check the year of any past paper or guide you are reading.` },
  { q: "Does the psychological test count toward merit?", a: "NUMS holds it as a separate part after the subject paper. Check the NUMS admission notice for your year for how it is used." },
  { q: "Which colleges take the NUMS test?", a: "Army Medical College, the CMH medical colleges and the other colleges affiliated with NUMS." },
];

export default function NumsPattern() {
  const trail = [{ name: "Home", href: "/" }, { name: "NUMS MDCAT", href: "/nums-mdcat" }, { name: "Paper pattern", href: "/nums-mdcat/paper-pattern" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>NUMS MDCAT paper pattern{" "}<br /><span>MCQs, time and passing marks</span></h1>
        <p className="lede">
          The NUMS MDCAT is <b>{nums.mcqs} MCQs in {nums.time}</b> with no negative marking, followed by a psychological test of 50 items.
        </p>
        <p className="asof">Pattern as announced by NUMS for its 2026 test, held on {nums.held2026}. Checked {checkedText}.</p>
      </header>

      <div className="pub-stats">
        <div><b>{nums.mcqs}</b> <span>MCQs, one mark each</span></div>
        <div><b>{nums.time.replace(" hours", " h").replace(" minutes", " min")}</b> <span>for the subject paper</span></div>
        <div><b>{need(mdcat.pass.mbbs)}</b> <span>marks to pass for MBBS</span></div>
        <div><b>None</b> <span>negative marking</span></div>
      </div>

      <div className="pub-cols">
        <div>
          <h2>Marks per subject</h2>
          <table className="pub-table">
            <thead><tr><th>Subject</th><th className="n">MCQs</th><th className="n">Share</th></tr></thead>
            <tbody>{nums.split.map(([s, n]) => <tr key={s}><td>{s}</td><td className="n">{n}</td><td className="n">{Math.round((n / nums.mcqs) * 100)}%</td></tr>)}</tbody>
            <tfoot><tr><td>Total</td><td className="n">{nums.mcqs}</td><td className="n">100%</td></tr></tfoot>
          </table>
        </div>
        <div>
          <h2>Passing marks</h2>
          <table className="pub-table">
            <thead><tr><th>Degree</th><th className="n">Percent</th><th className="n">Marks</th></tr></thead>
            <tbody>
              <tr><td>MBBS</td><td className="n">{mdcat.pass.mbbs}%</td><td className="n">{need(mdcat.pass.mbbs)}</td></tr>
              <tr><td>BDS</td><td className="n">{mdcat.pass.bds}%</td><td className="n">{need(mdcat.pass.bds)}</td></tr>
            </tbody>
            <tfoot><tr><td colSpan={3}>Aggregate: NUMS test {w.mdcat}%, FSc {w.hssc}%, matric {w.ssc}%</td></tr></tfoot>
          </table>
        </div>
      </div>
      <p className="note">See every unit in the <a href="/nums-mdcat/syllabus">NUMS syllabus</a>, work out your merit with the <a href="/mdcat/aggregate-calculator/nums">NUMS aggregate calculator</a> or compare with the <a href="/guides/mdcat-vs-nums-vs-aku">MDCAT and AKU tests</a>.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
