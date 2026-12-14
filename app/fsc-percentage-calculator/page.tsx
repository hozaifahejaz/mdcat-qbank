import Shell from "@/components/public/Shell";
import Percent from "@/components/public/Percent";
import { ToolHead, ToolHero } from "@/components/public/Drawn";
import { entry, faqData, ld, mdcat } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../landing-new.css";
import "../public.css";
import "../tools.css";

const w = mdcat.weights;
const rows = [70, 75, 80, 85, 90, 95];

export const metadata = pageMeta({
  title: "FSc Percentage Calculator: Marks to Percentage for MBBS",
  description: `Turn your FSc marks into a percentage, see if you meet the ${entry.hssc}% needed for MBBS and BDS, and how much your FSc result adds to your medical aggregate.`,
  path: "/fsc-percentage-calculator",
  updated: "2026-12-11",
});

const faqs = [
  { q: "How do I calculate my FSc percentage?", a: "Divide your marks by the total on your result card and multiply by 100. For example, 1,080 out of 1,200 is 90%." },
  { q: "What FSc percentage is needed for MBBS?", a: `At least ${entry.hssc}% in FSc pre-medical or an equivalent to be eligible for the MDCAT and for MBBS or BDS. A public college seat needs far more, because FSc is ${w.hssc}% of your aggregate.` },
  { q: "How much does FSc add to my aggregate?", a: `Your FSc percentage times ${w.hssc / 100}. 90% in FSc adds ${(90 * w.hssc / 100).toFixed(0)} to your aggregate and 80% adds ${(80 * w.hssc / 100).toFixed(0)}.` },
  { q: "Should I use 1,100 or 1,200 as the total?", a: "Use the total printed on your own result card. The Punjab boards' current scheme is 1,200 (555 a year plus 90 for practicals); the older scheme, still used by some boards, is 1,100." },
];

export default function FscPercentage() {
  const trail = [{ name: "Home", href: "/" }, { name: "FSc pre-medical", href: "/fsc-pre-medical" }, { name: "Percentage calculator", href: "/fsc-percentage-calculator" }];
  return (
    <Shell trail={trail} plain={false}>
      <div className="tl">
        <ToolHero kicker="1st year, 2nd year or both" title="FSc percentage" accent="calculator" left="calculator" right="pencil"
          sub={<>Enter your marks and the total on your result card. <b>{entry.hssc}%</b> is the least for MBBS and BDS.</>} />

        <Percent label="FSc or HSSC" total={1200} eg="e.g. 1080" lines={[{ name: "Eligible for MBBS and BDS", pct: entry.hssc }]} />
        <p className="tl-note">Then add your MDCAT and matric in the <a href="/mdcat/aggregate-calculator">aggregate calculator</a>, or read about <a href="/fsc-pre-medical">FSc pre-medical</a>. O and A level students: <a href="/ibcc-equivalence-calculator">IBCC equivalence calculator</a>.</p>

        <section className="tl-sec">
          <ToolHead title="What FSc adds to your aggregate" sub={`FSc counts for ${w.hssc}%.`} />
          <table className="pub-table tl-merit">
            <thead><tr><th>FSc percentage</th><th className="n">Out of 1,200</th><th className="n">Adds to aggregate</th></tr></thead>
            <tbody>
              {rows.map((p) => <tr key={p}><td>{p}%</td><td className="n">{Math.round(12 * p).toLocaleString("en-GB")}</td><td className="n">{((p * w.hssc) / 100).toFixed(1)}</td></tr>)}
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
