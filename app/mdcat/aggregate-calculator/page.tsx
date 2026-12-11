import Shell from "@/components/public/Shell";
import CalcPage, { CalcHero } from "@/components/public/CalcPage";
import { mdcat, merit } from "@/lib/public";
import { site } from "@/lib/site";
import { pageMeta } from "@/lib/public-meta";
import "../../landing-new.css";
import "../../public.css";
import "../../tools.css";

const w = mdcat.weights;

export const metadata = pageMeta({
  title: `MDCAT Merit and Aggregate Calculator ${site.season} (UHS, KMU, NUMS)`,
  description: `Aggregate = ${w.mdcat}% MDCAT + ${w.hssc}% FSc + ${w.ssc}% matric. Enter your marks to get your MBBS or BDS merit for ${site.season}, with a worked example and the 2026 closing merit of every public college in Punjab.`,
  path: "/mdcat/aggregate-calculator",
  updated: "2026-12-11",
});

const part = (n: number, total: number, weight: number) => ((n / total) * weight).toFixed(2);

const faqs = [
  { q: "Is the merit calculator the same as the aggregate calculator?", a: "Yes. Medical colleges rank applicants by aggregate, so your aggregate is your merit score. Each college then sets its own closing merit from the applicants it gets." },
  { q: "What is the MDCAT aggregate formula?", a: `Aggregate = (MDCAT marks ÷ MDCAT total × ${w.mdcat}) + (FSc marks ÷ FSc total × ${w.hssc}) + (matric marks ÷ matric total × ${w.ssc}). Under PMDC's admission rules for the 2026-27 session, the MDCAT counts for ${w.mdcat}%, FSc or an equivalent for ${w.hssc}% and matric or an equivalent for ${w.ssc}%.` },
  { q: "What was the MDCAT aggregate formula in 2022 and 2023?", a: `The same weights: MDCAT ${w.mdcat}%, FSc ${w.hssc}% and matric ${w.ssc}%, as in UHS's own formula and every year's admission rules since. What changed is the MDCAT total: the 2022 and 2023 papers had 200 MCQs, so a 2022 score is divided by 200, not ${mdcat.mcqs}. For example, 170 out of 200 adds ${part(170, 200, w.mdcat)} to the aggregate.` },
  { q: "Do private medical colleges use the same formula?", a: "Yes. PMDC's rules for 2026-27 apply the same weights to public and private colleges. A university may still publish extra rules, so check its own merit policy." },
  { q: "What if I did A levels or another equivalent?", a: "Use the equivalence marks issued by IBCC as your FSc and matric marks, with the total IBCC gives." },
  { q: "How much does my FSc result add to the aggregate?", a: `FSc counts for ${w.hssc}%. For example, 1,000 out of 1,200 in FSc adds ${part(1000, 1200, w.hssc)} to your aggregate and 1,100 out of 1,200 adds ${part(1100, 1200, w.hssc)}.` },
  { q: "How do I calculate my aggregate for MDCAT?", a: `Divide each result by its total, multiply by its weight and add the three: MDCAT ÷ ${mdcat.mcqs} × ${w.mdcat}, plus FSc ÷ 1,200 × ${w.hssc}, plus matric ÷ 1,200 × ${w.ssc}. The worked example on this page shows each step.` },
  { q: "What are the MDCAT passing marks?", a: `At least ${mdcat.pass.mbbs}% for MBBS and ${mdcat.pass.bds}% for BDS, which is ${Math.ceil((mdcat.mcqs * mdcat.pass.mbbs) / 100)} and ${Math.ceil((mdcat.mcqs * mdcat.pass.bds) / 100)} out of ${mdcat.mcqs}. Passing makes you eligible; seats go by aggregate.` },
  { q: "What aggregate do I need for MBBS?", a: `It changes every year and differs by province and college. In Punjab's public colleges the 2026 first list closed between ${merit.colleges.at(-1)![2].toFixed(2)}% and ${merit.colleges[0]![2].toFixed(2)}% on open merit. Private colleges close lower. Compare your aggregate with the closing merit table on this page.` },
  { q: "What was the MDCAT closing merit in 2026?", a: `In the UHS first selection list of ${merit.listed.now}, MBBS on open merit closed at ${merit.colleges.at(-1)![2].toFixed(2)}% across ${merit.colleges.length} public colleges in Punjab. ${merit.colleges[0]![0]} was highest at ${merit.colleges[0]![2].toFixed(2)}%.` },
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
