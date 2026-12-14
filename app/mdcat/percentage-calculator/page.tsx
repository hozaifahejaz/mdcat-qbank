import Shell from "@/components/public/Shell";
import Percent from "@/components/public/Percent";
import { ToolHead, ToolHero } from "@/components/public/Drawn";
import { faqData, ld, mdcat } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { site } from "@/lib/site";
import "../../landing-new.css";
import "../../public.css";
import "../../tools.css";

const need = (p: number) => Math.ceil((mdcat.mcqs * p) / 100);
const marks = [100, 110, 120, 130, 140, 150, 160, 165, 170, 175, 180];

export const metadata = pageMeta({
  title: `MDCAT Percentage Calculator ${site.season}: Marks to Percentage`,
  description: `Turn your MDCAT marks out of ${mdcat.mcqs} into a percentage and see if you pass for MBBS (${mdcat.pass.mbbs}%) or BDS (${mdcat.pass.bds}%). Free, instant, with a marks to percentage table.`,
  path: "/mdcat/percentage-calculator",
});

const faqs = [
  { q: "How do I calculate my MDCAT percentage?", a: `Divide your marks by ${mdcat.mcqs} and multiply by 100. For example, 150 out of ${mdcat.mcqs} is ${((150 / mdcat.mcqs) * 100).toFixed(2)}%.` },
  { q: "What percentage is needed to pass the MDCAT?", a: `${mdcat.pass.mbbs}% for MBBS, which is ${need(mdcat.pass.mbbs)} marks out of ${mdcat.mcqs}, and ${mdcat.pass.bds}% for BDS, which is ${need(mdcat.pass.bds)} marks.` },
  { q: "Is MDCAT percentage the same as aggregate?", a: `No. Your percentage is your MDCAT score alone. Your aggregate adds FSc and matric: MDCAT ${mdcat.weights.mdcat}%, FSc ${mdcat.weights.hssc}%, matric ${mdcat.weights.ssc}%. Colleges rank you by aggregate.` },
  { q: "How much is one MDCAT mark worth?", a: `One mark is ${(100 / mdcat.mcqs).toFixed(2)}% of the paper and adds about ${(mdcat.weights.mdcat / mdcat.mcqs).toFixed(2)} to your aggregate.` },
];

export default function PercentageCalculator() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Percentage calculator", href: "/mdcat/percentage-calculator" }];
  return (
    <Shell trail={trail} plain={false}>
      <div className="tl">
        <ToolHero kicker={`Out of ${mdcat.mcqs} marks`} title="MDCAT percentage" accent={`calculator ${site.season}`} left="calculator" right="target"
          sub={<>Enter your marks to get your percentage and see if you pass for <b>MBBS or BDS</b>.</>} />

        <Percent label="MDCAT" total={mdcat.mcqs} eg="e.g. 150" lines={[{ name: "Pass for MBBS", pct: mdcat.pass.mbbs }, { name: "Pass for BDS", pct: mdcat.pass.bds }]} />
        <p className="tl-note">Next, work out your merit with the <a href="/mdcat/aggregate-calculator">aggregate calculator</a>.</p>

        <section className="tl-sec">
          <ToolHead title="Marks to percentage" sub={`Out of ${mdcat.mcqs}.`} />
          <table className="pub-table tl-merit">
            <thead><tr><th>MDCAT marks</th><th className="n">Percentage</th><th className="n">Adds to aggregate</th></tr></thead>
            <tbody>
              {marks.map((m) => <tr key={m}><td>{m}</td><td className="n">{((m / mdcat.mcqs) * 100).toFixed(2)}%</td><td className="n">{((m / mdcat.mcqs) * mdcat.weights.mdcat).toFixed(2)}</td></tr>)}
            </tbody>
          </table>
        </section>

        <section className="tl-sec">
          <ToolHead title="Questions" />
          <div className="pub-faq">
            {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
          </div>
        </section>
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
