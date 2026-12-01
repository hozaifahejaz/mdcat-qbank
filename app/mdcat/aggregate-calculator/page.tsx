import Shell from "@/components/public/Shell";
import CalcPage, { CalcHero } from "@/components/public/CalcPage";
import { mdcat } from "@/lib/public";
import { site } from "@/lib/site";
import { pageMeta } from "@/lib/public-meta";
import "../../landing-new.css";
import "../../public.css";
import "../../tools.css";

const w = mdcat.weights;

export const metadata = pageMeta({
  title: `MDCAT Aggregate Calculator ${site.season} (Merit Calculator for UHS, NUMS, KMU)`,
  description: `Free MDCAT aggregate and merit calculator for ${site.season}. Enter your MDCAT, FSc and matric marks to get your MBBS or BDS aggregate with the PMDC formula: MDCAT ${w.mdcat}%, FSc ${w.hssc}%, matric ${w.ssc}%. Works for UHS, NUMS, KMU and Sindh.`,
  path: "/mdcat/aggregate-calculator",
});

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
      <CalcHero />
      <CalcPage faqs={faqs} />
    </Shell>
  );
}
