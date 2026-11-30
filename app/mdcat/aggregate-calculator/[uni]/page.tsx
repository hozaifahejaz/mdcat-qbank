import { notFound } from "next/navigation";
import Shell from "@/components/public/Shell";
import Aggregate from "@/components/public/Aggregate";
import { abs, checkedText, faqData, ld, mdcat, universities, universityBySlug } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { site } from "@/lib/site";
import "../../../landing-new.css";
import "../../../public.css";

/* One page per admitting university, so "UHS aggregate calculator" and the like find a page made for them. The
   formula is PMDC's for every one of them (lib/public.ts universities); what differs is the test and who it admits. */
export const dynamicParams = false;
export const generateStaticParams = () => universities.map((u) => ({ uni: u.slug }));

type Params = Promise<{ uni: string }>;
const w = mdcat.weights;

export async function generateMetadata({ params }: { params: Params }) {
  const u = universityBySlug((await params).uni);
  if (!u) return {};
  return pageMeta({
    title: `${u.name} Aggregate Calculator ${site.season} for MBBS and BDS`,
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
  const eg = u.total === 180 ? 162 : 120;
  const egSum = (eg / u.total) * w.mdcat + (1080 / 1200) * w.hssc + (1100 / 1200) * w.ssc;
  const faqs = [
    { q: `What is the ${u.name} aggregate formula?`, a: `${u.name} uses PMDC's weights: ${u.test} ${w.mdcat}%, FSc or equivalent ${w.hssc}% and matric or equivalent ${w.ssc}%. Aggregate = (${u.test} marks ÷ total × ${w.mdcat}) + (FSc marks ÷ FSc total × ${w.hssc}) + (matric marks ÷ matric total × ${w.ssc}).` },
    { q: `Who does ${u.name} admit on this aggregate?`, a: u.note },
    { q: `Do I need to pass the ${u.test} first?`, a: `Yes. You need at least ${mdcat.pass.mbbs}% in the test for MBBS and ${mdcat.pass.bds}% for BDS before your aggregate is counted at all.` },
    { q: "Is this the same as the merit calculator?", a: "Yes. Applicants are ranked by aggregate, so your aggregate is your merit. Each college's closing merit is the aggregate of the last student it admitted." },
  ];
  return (
    <Shell trail={trail} plain={false}>
      <header className="pub-head">
        <h1>{u.name} aggregate calculator {site.season}</h1>
        <p className="lede">
          {u.full} ranks MBBS and BDS applicants by aggregate: <b>{u.test} {w.mdcat}%, FSc {w.hssc}% and matric {w.ssc}%</b>.
          Enter your marks below. Nothing you type leaves your device.
        </p>
      </header>

      <Aggregate weights={w} mdcatTotal={u.total} test={u.test} />

      <h2>Worked example</h2>
      <div className="prose">
        <p>
          {eg} out of {u.total} in the {u.test}, 1,080 out of 1,200 in FSc and 1,100 out of 1,200 in matric gives
          ({eg} ÷ {u.total} × {w.mdcat}) + (1,080 ÷ 1,200 × {w.hssc}) + (1,100 ÷ 1,200 × {w.ssc}) = <b>{egSum.toFixed(2)}%</b>.
        </p>
        <p>One more correct answer in the {u.test} adds about {(w.mdcat / u.total).toFixed(2)} to your aggregate, more than any other single thing you can still change. <a href={u.slug === "nums" ? "/nums-mdcat" : "/mdcat"}>Practice by chapter</a> or sit the <a href="/mdcat/mock-test">free mini mock</a>.</p>
      </div>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q}><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>

      <h2>Other universities</h2>
      <div className="pub-grid">
        {universities.filter((x) => x.slug !== u.slug).map((x) => (
          <a key={x.slug} className="tile" href={`/mdcat/aggregate-calculator/${x.slug}`}><b>{x.name} aggregate calculator<small>{x.region}</small></b></a>
        ))}
      </div>
      <p className="note">Weights from PMDC&apos;s admission rules for the 2026-27 session, checked on {checkedText}. {u.name} publishes its own admission policy each year; confirm with it before you rely on a number.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld({
        "@context": "https://schema.org",
        "@type": "WebApplication",
        name: `${u.name} aggregate calculator`,
        url: abs(path),
        applicationCategory: "EducationalApplication",
        operatingSystem: "Any",
        offers: { "@type": "Offer", price: "0", priceCurrency: "PKR" },
        publisher: { "@type": "Organization", name: site.name, url: site.url },
      })} />
    </Shell>
  );
}
