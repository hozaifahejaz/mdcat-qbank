import Shell from "@/components/public/Shell";
import Aggregate from "@/components/public/Aggregate";
import { abs, checkedText, faqData, ld, mdcat, universities } from "@/lib/public";
import { site } from "@/lib/site";
import { pageMeta } from "@/lib/public-meta";
import "../../landing-new.css";
import "../../public.css";

const w = mdcat.weights;

export const metadata = pageMeta({
  title: `MDCAT Aggregate Calculator ${site.season} (Merit Calculator for UHS, NUMS, KMU)`,
  description: `Free MDCAT aggregate and merit calculator for ${site.season}. Enter your MDCAT, FSc and matric marks to get your MBBS or BDS aggregate with the PMDC formula: MDCAT ${w.mdcat}%, FSc ${w.hssc}%, matric ${w.ssc}%. Works for UHS, NUMS, KMU and Sindh.`,
  path: "/mdcat/aggregate-calculator",
});

/* What an MDCAT score adds to the aggregate on its own, for the table under the calculator. */
const scores = [180, 170, 160, 150, 140, 130, 120].filter((n) => n <= mdcat.mcqs);
const part = (n: number, total: number, weight: number) => ((n / total) * weight).toFixed(2);

const faqs = [
  { q: "Is the merit calculator the same as the aggregate calculator?", a: "Yes. Medical colleges rank applicants by aggregate, so your aggregate is your merit score. Each college then sets its own closing merit from the applicants it gets." },
  { q: "What is the MDCAT aggregate formula?", a: `Aggregate = (MDCAT marks ÷ MDCAT total × ${w.mdcat}) + (FSc marks ÷ FSc total × ${w.hssc}) + (matric marks ÷ matric total × ${w.ssc}). Under PMDC's admission rules for the 2026-27 session, the MDCAT counts for ${w.mdcat}%, FSc or an equivalent for ${w.hssc}% and matric or an equivalent for ${w.ssc}%.` },
  { q: "Do private medical colleges use the same formula?", a: "Yes. PMDC's rules for 2026-27 apply the same weights to public and private colleges. A university may still publish extra rules, so check its own merit policy." },
  { q: "What if I did A levels or another equivalent?", a: "Use the equivalence marks issued by IBCC as your FSc and matric marks, with the total IBCC gives." },
  { q: "How much does my FSc result add to the aggregate?", a: `FSc counts for ${w.hssc}%. For example, 1,000 out of 1,200 in FSc adds ${part(1000, 1200, w.hssc)} to your aggregate and 1,100 out of 1,200 adds ${part(1100, 1200, w.hssc)}.` },
  { q: "How do I calculate my aggregate for MDCAT?", a: `Divide each result by its total, multiply by its weight and add the three: MDCAT ÷ ${mdcat.mcqs} × ${w.mdcat}, plus FSc ÷ 1,200 × ${w.hssc}, plus matric ÷ 1,200 × ${w.ssc}. The worked example on this page shows each step.` },
  { q: "What are the MDCAT passing marks?", a: `At least ${mdcat.pass.mbbs}% for MBBS and ${mdcat.pass.bds}% for BDS, which is ${Math.ceil((mdcat.mcqs * mdcat.pass.mbbs) / 100)} and ${Math.ceil((mdcat.mcqs * mdcat.pass.bds) / 100)} out of ${mdcat.mcqs}. Passing makes you eligible; seats go by aggregate.` },
  { q: "What aggregate do I need for MBBS?", a: "It changes every year with the paper and the number of applicants, and it differs by province and college. Compare your aggregate with last year's closing merit of the colleges you are aiming for." },
];

export default function Calculator() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Aggregate calculator", href: "/mdcat/aggregate-calculator" }];
  return (
    <Shell trail={trail} plain={false}>
      <header className="pub-head">
        <h1>MDCAT aggregate and merit calculator</h1>
        <p className="lede">
          Your MBBS or BDS aggregate is <b>MDCAT {w.mdcat}%, FSc {w.hssc}% and matric {w.ssc}%</b>.
          Enter your marks and the calculator does the rest. Nothing you type leaves your device.
        </p>
      </header>

      <Aggregate weights={w} mdcatTotal={mdcat.mcqs} />

      <h2>Calculator by university</h2>
      <div className="pub-grid">
        {universities.map((u) => (
          <a key={u.slug} className="tile" href={`/mdcat/aggregate-calculator/${u.slug}`}><b>{u.name} aggregate calculator<small>{u.region} · {u.test} out of {u.total}</small></b></a>
        ))}
      </div>

      <h2>How to calculate your MDCAT aggregate</h2>
      <div className="prose">
        <p>Each of the three results is turned into a percentage and multiplied by its weight, then the three are added.</p>
        <p>For example, 162 out of {mdcat.mcqs} in the MDCAT, 1,080 out of 1,200 in FSc and 1,100 out of 1,200 in matric gives (162 ÷ {mdcat.mcqs} × {w.mdcat}) + (1,080 ÷ 1,200 × {w.hssc}) + (1,100 ÷ 1,200 × {w.ssc}) = 45.00 + 36.00 + 9.17 = <b>90.17%</b>.</p>
        <p>Because the MDCAT carries half the aggregate, one more correct MCQ adds about {(w.mdcat / mdcat.mcqs).toFixed(2)} to your aggregate. That is why <a href="/mdcat">chapter-wise MCQ practice</a> pays off more than anything else in the last months.</p>
      </div>

      <h2>What your MDCAT score adds</h2>
      <table className="pub-table">
        <thead><tr><th>MDCAT marks (out of {mdcat.mcqs})</th><th className="n">Adds to your aggregate</th></tr></thead>
        <tbody>{scores.map((n) => <tr key={n}><td>{n}</td><td className="n">{part(n, mdcat.mcqs, w.mdcat)}</td></tr>)}</tbody>
      </table>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q}><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">Weights are from PMDC&apos;s admission rules for the 2026-27 session, checked on {checkedText}. Colleges announce their merit criteria each year, so confirm with the college before you rely on a number.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld({
        "@context": "https://schema.org",
        "@type": "WebApplication",
        name: "MDCAT aggregate calculator",
        url: abs("/mdcat/aggregate-calculator"),
        applicationCategory: "EducationalApplication",
        operatingSystem: "Any",
        offers: { "@type": "Offer", price: "0", priceCurrency: "PKR" },
        publisher: { "@type": "Organization", name: site.name, url: site.url },
      })} />
    </Shell>
  );
}
