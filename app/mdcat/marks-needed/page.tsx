import Shell from "@/components/public/Shell";
import MarksNeeded from "@/components/public/MarksNeeded";
import { ToolHead, ToolHero } from "@/components/public/Drawn";
import { faqData, ld, mdcat, mdcatNeeded, merit, meritKmu } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { site } from "@/lib/site";
import "../../landing-new.css";
import "../../public.css";
import "../../tools.css";

/* "How many marks are needed in MDCAT for MBBS": FSc and matric marks in, the MDCAT score each public college's last
   closing merit asked for out. Uses the same closing merit as the merit list pages. */
const w = mdcat.weights;
const top = merit.colleges[0]!, low = merit.colleges.at(-1)!;
const groups = [
  { key: "punjab", name: "Punjab", label: `UHS first list, ${merit.listed.now}`, colleges: merit.colleges.map(([n, , a]) => [n, a] as [string, number]) },
  { key: "kpk", name: "KPK", label: `KMU ${meritKmu.now.round}, ${meritKmu.now.session}`, colleges: meritKmu.colleges.map(([n, , a]) => [n, a] as [string, number]) },
];
const eg = [[85, 90], [90, 95], [95, 98]] as const;

export const metadata = pageMeta({
  title: `MDCAT Marks Needed for MBBS ${site.season}: Calculator by College`,
  description: `Enter FSc and matric marks to see the MDCAT score out of ${mdcat.mcqs} that each government medical college in Punjab and KPK needed in 2026.`,
  path: "/mdcat/marks-needed",
  updated: "2026-12-07",
});

const faqs = [
  { q: "How many marks are needed in MDCAT for MBBS in a government college?", a: `It depends on your FSc and matric. With 90% in FSc and 95% in matric, the 2026 closing merit in Punjab needed about ${mdcatNeeded(low[2], 90, 95)} out of ${mdcat.mcqs} for ${low[0]} and ${mdcatNeeded(top[2], 90, 95)} for ${top[0]}.` },
  { q: "What is the minimum MDCAT score for MBBS?", a: `${Math.ceil((mdcat.mcqs * mdcat.pass.mbbs) / 100)} out of ${mdcat.mcqs} (${mdcat.pass.mbbs}%) to be eligible, and ${Math.ceil((mdcat.mcqs * mdcat.pass.bds) / 100)} (${mdcat.pass.bds}%) for BDS. Government colleges need far more because seats go by aggregate.` },
  { q: "How many marks are needed in MDCAT for a private medical college?", a: "Private colleges admit on the same aggregate but close much lower than government colleges, and the merit falls with each list. Check the private list of your university for the year; a score well above the pass mark is usually enough with good FSc marks." },
  { q: "How is the MDCAT score needed worked out?", a: `Aggregate = ${w.mdcat}% MDCAT + ${w.hssc}% FSc + ${w.ssc}% matric. Take the college's closing merit, subtract what your FSc and matric give, divide by ${w.mdcat / 100} and turn that percentage into marks out of ${mdcat.mcqs}.` },
  { q: "Will the same marks be enough next year?", a: "Not exactly. Closing merit moves by a few tenths each year with the paper and the number of applicants, so aim one or two marks above these figures." },
];

export default function MarksNeededPage() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Marks needed", href: "/mdcat/marks-needed" }];
  return (
    <Shell trail={trail} plain={false}>
      <div className="tl">
        <ToolHero kicker="MBBS · Punjab and KPK" title="MDCAT marks" accent="needed for MBBS" left="calculator" right="target"
          sub={<>Enter FSc and matric. See the <b>MDCAT score each college needed</b> in 2026.</>} />

        <MarksNeeded groups={groups} weights={w} total={mdcat.mcqs} pass={mdcat.pass.mbbs} />

        <section className="tl-sec">
          <ToolHead title="At a glance" sub={`MDCAT marks out of ${mdcat.mcqs} that reached the lowest and the highest public college in Punjab in 2026.`} />
          <table className="pub-table tight">
            <thead><tr><th>FSc and matric</th><th className="n">Lowest college</th><th className="n">{top[0].split(" ").slice(0, 2).join(" ")}</th></tr></thead>
            <tbody>
              {eg.map(([f, m]) => {
                const a = mdcatNeeded(low[2], f, m), b = mdcatNeeded(top[2], f, m);
                const s = (n: number) => (n > mdcat.mcqs ? "Out of reach" : String(n));
                return <tr key={f}><td>FSc {f}%<small>matric {m}%</small></td><td className="n">{s(a)}</td><td className="n">{s(b)}</td></tr>;
              })}
            </tbody>
          </table>
          <p className="tl-note">Every college&apos;s figures are on the <a href="/mdcat/merit-list/uhs">UHS</a> and <a href="/mdcat/merit-list/kmu">KMU</a> merit list pages. Know your MDCAT score already? Use the <a href="/mdcat/aggregate-calculator">aggregate calculator</a>.</p>
        </section>

        <section className="tl-sec">
          <ToolHead title="Questions" />
          <div className="pub-faq">
            {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
          </div>
          <p className="tl-note">Closing merit from the universities&apos; 2026-27 lists. Next year&apos;s will differ; start practicing with the <a href="/mdcat/mock-test">free MDCAT mock test</a>.</p>
        </section>
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
