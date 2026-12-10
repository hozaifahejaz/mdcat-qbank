import { notFound } from "next/navigation";
import Shell from "@/components/public/Shell";
import CalcPage, { CalcHero } from "@/components/public/CalcPage";
import { mdcat, universities, universityBySlug } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { site } from "@/lib/site";
import "../../../landing-new.css";
import "../../../public.css";
import "../../../tools.css";

/* One page per admitting university, so "UHS aggregate calculator" and the like find a page made for them. The
   formula is PMDC's for every one of them (lib/public.ts universities); what differs is the test and who it admits. */
export const dynamicParams = false;
export const generateStaticParams = () => universities.map((u) => ({ uni: u.slug }));

type Params = Promise<{ uni: string }>;
const w = mdcat.weights;

/* Titles in the words students search with, which differ by university. */
const titles: Record<string, string> = {
  uhs: `UHS Aggregate Calculator ${site.season}: MDCAT Merit for Punjab`,
  kmu: `KMU Aggregate Calculator ${site.season}: MBBS and BDS Merit in KPK`,
  sindh: `Sindh MDCAT Aggregate Calculator ${site.season} (DUHS, LUMHS)`,
  nums: `NUMS Aggregate Calculator ${site.season} for MBBS and BDS`,
};

export async function generateMetadata({ params }: { params: Params }) {
  const u = universityBySlug((await params).uni);
  if (!u) return {};
  return pageMeta({
    title: titles[u.slug] ?? `${u.name} Aggregate Calculator ${site.season} for MBBS and BDS`,
    description: `Work out your ${u.name} aggregate for MBBS or BDS admission in ${u.region}: ${u.test} ${w.mdcat}%, FSc ${w.hssc}%, matric ${w.ssc}%. Free, instant, with the formula explained step by step.`,
    path: `/mdcat/aggregate-calculator/${u.slug}`,
  });
}

export default async function UniCalculator({ params }: { params: Params }) {
  const u = universityBySlug((await params).uni);
  if (!u) notFound();
  const path = `/mdcat/aggregate-calculator/${u.slug}`;
  const trail = [
    { name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" },
    { name: "Aggregate calculator", href: "/mdcat/aggregate-calculator" }, { name: u.name, href: path },
  ];
  const faqs = [
    { q: `What is the ${u.name} aggregate formula?`, a: `${u.name} uses PMDC's weights: ${u.test} ${w.mdcat}%, FSc or equivalent ${w.hssc}% and matric or equivalent ${w.ssc}%. Aggregate = (${u.test} marks ÷ total × ${w.mdcat}) + (FSc marks ÷ FSc total × ${w.hssc}) + (matric marks ÷ matric total × ${w.ssc}).` },
    { q: `Who does ${u.name} admit on this aggregate?`, a: u.note },
    { q: `Do I need to pass the ${u.test} first?`, a: `Yes. You need at least ${mdcat.pass.mbbs}% in the test for MBBS and ${mdcat.pass.bds}% for BDS before your aggregate is counted at all.` },
    { q: "Is this the same as the merit calculator?", a: "Yes. Applicants are ranked by aggregate, so your aggregate is your merit. Each college's closing merit is the aggregate of the last student it admitted." },
  ];
  return (
    <Shell trail={trail} plain={false}>
      <CalcHero uni={u} />
      <CalcPage uni={u} faqs={faqs} />
    </Shell>
  );
}
