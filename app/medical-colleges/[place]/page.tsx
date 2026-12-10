import { notFound } from "next/navigation";
import Shell from "@/components/public/Shell";
import { collegesIn, places } from "@/lib/colleges";
import { faqData, ld, mdcat, merit } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import CollegeView, { collegeMeta } from "@/components/public/CollegeView";
import { collegeHref, collegePage, collegePages } from "@/lib/college-pages";
import "../../landing-new.css";
import "../../public.css";

/* Medical colleges of one city or region: its government colleges (with the UHS closing merit where the college is
   on that list), its private colleges with MBBS seats, and the same questions answered for that place. */
export const dynamicParams = false;
export const generateStaticParams = () => [...places.map((p) => ({ place: p.slug })), ...collegePages.map((c) => ({ place: c.slug }))];
const updated = "2026-12-01";

type Params = Promise<{ place: string }>;
const find = async (params: Params) => {
  const slug = (await params).place;
  const place = places.find((p) => p.slug === slug);
  return place ? { place, ...collegesIn(place) } : null;
};
const closing = (name: string) => merit.colleges.find(([n]) => name.startsWith(n) || n.startsWith(name))?.[2];

export async function generateMetadata({ params }: { params: Params }) {
  const college = collegePage((await params).place);
  if (college) return collegeMeta(college);
  const f = await find(params);
  if (!f) return {};
  const n = f.government.length + f.privates.length;
  return pageMeta({
    title: [`Medical Colleges in ${f.place.name}: Government and Private List`, `Medical Colleges in ${f.place.name}: Full List`].find((t) => t.length <= 60) ?? `Medical Colleges in ${f.place.name}`,
    description: `All ${n} medical colleges in ${f.place.name} on PMDC's lists: ${f.government.length} government and ${f.privates.length} private, with MBBS seats, closing merit where published and how admission works.`,
    path: `/medical-colleges/${f.place.slug}`,
    updated,
  });
}

export default async function Place({ params }: { params: Params }) {
  const college = collegePage((await params).place);
  if (college) return <CollegeView c={college} />;
  const f = await find(params);
  if (!f) notFound();
  const { place, government, privates } = f;
  const seats = privates.reduce((n, c) => n + c.seats, 0);
  const total = government.length + privates.length;
  const many = place.cities.length > 1 || !!place.region;
  const trail = [{ name: "Home", href: "/" }, { name: "Medical colleges", href: "/guides/medical-colleges-in-pakistan" }, { name: place.name, href: `/medical-colleges/${place.slug}` }];
  const withMerit = government.map(([name]) => ({ name, m: closing(name) })).filter((x) => x.m);
  const faqs = [
    { q: `How many medical colleges are in ${place.name}?`, a: `${total} on PMDC's lists: ${government.length} government and ${privates.length} private.` },
    ...(government.length ? [{ q: `Which are the government medical colleges in ${place.name}?`, a: `${government.map(([n, c]) => (many ? `${n} (${c})` : n)).join(", ")}.` }] : []),
    ...(privates.length ? [{ q: `How many private medical colleges are in ${place.name}?`, a: `${privates.length}, with ${seats.toLocaleString("en-GB")} MBBS seats a year between them.` }] : []),
    ...(withMerit.length ? [{ q: `What is the closing merit of medical colleges in ${place.name}?`, a: `In the UHS first list of ${merit.listed.now}, MBBS on open merit closed at ${withMerit.map((x) => `${x.m!.toFixed(2)}% at ${x.name}`).join(", ")}.` }] : []),
    { q: `How do I get admission to a medical college in ${place.name}?`, a: `Pass the MDCAT with at least ${mdcat.pass.mbbs}% for MBBS, then apply through the admitting university of your province. Seats go by aggregate: MDCAT ${mdcat.weights.mdcat}%, FSc ${mdcat.weights.hssc}%, matric ${mdcat.weights.ssc}%.` },
  ];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>Medical colleges in {place.name}<br /><span>government and private</span></h1>
        <p className="lede">
          {place.name} has <b>{total} medical colleges</b> on PMDC&apos;s lists: {government.length} government and {privates.length} private.
        </p>
        <p className="asof">Lists from PMDC, read on 1 December 2026.</p>
      </header>

      <div className="pub-stats three">
        <div><b>{government.length}</b><span>government</span></div>
        <div><b>{privates.length}</b><span>private</span></div>
        <div><b>{seats.toLocaleString("en-GB")}</b><span>private MBBS seats a year</span></div>
      </div>

      {government.length > 0 && (
        <>
          <h2>Government medical colleges</h2>
          <table className="pub-table">
            <thead><tr><th>College</th>{many && <th>City</th>}{withMerit.length > 0 && <th className="n">Closing merit 2026</th>}</tr></thead>
            <tbody>
              {(withMerit.length ? [...government].sort((x, y) => (closing(y[0]) ?? 0) - (closing(x[0]) ?? 0)) : government).map(([name, city]) => (
                <tr key={name}><td>{collegeHref(name) ? <a href={collegeHref(name)}>{name}</a> : name}</td>{many && <td>{city}</td>}{withMerit.length > 0 && <td className="n">{closing(name) ? `${closing(name)!.toFixed(2)}%` : <small>Not listed</small>}</td>}</tr>
              ))}
            </tbody>
          </table>
          {withMerit.length > 0 && <p className="note">Closing merit is MBBS on open merit in the UHS first list of {merit.listed.now}. <a href="/mdcat/aggregate-calculator#closing-merit">Every college&apos;s merit</a>.</p>}
        </>
      )}

      {privates.length > 0 && (
        <>
          <h2>Private medical colleges</h2>
          <table className="pub-table">
            <thead><tr><th>College</th>{many && <th>City</th>}<th className="n">MBBS seats</th></tr></thead>
            <tbody>
              {privates.map((c) => <tr key={c.name + c.city}><td>{c.name}</td>{many && <td>{c.city}</td>}<td className="n">{c.seats}</td></tr>)}
            </tbody>
          </table>
          <p className="note">Confirm a college&apos;s recognition on <a href="https://pmdc.pk" rel="noopener">pmdc.pk</a> on the day you apply. See what private colleges may charge in the <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a>.</p>
        </>
      )}

      <h2>Other cities</h2>
      <div className="pub-grid">
        {places.filter((p) => p !== place).map((p) => <a key={p.slug} className="tile" href={`/medical-colleges/${p.slug}`}><b>{p.name}</b></a>)}
        <a className="tile" href="/guides/medical-colleges-in-pakistan"><b>All of Pakistan</b></a>
      </div>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((x) => <details key={x.q}><summary>{x.q}</summary><p>{x.a}</p></details>)}
      </div>
      <p className="note">Work out your merit with the <a href="/mdcat/aggregate-calculator">aggregate calculator</a> and start with the <a href="/mdcat/mock-test">free MDCAT mock test</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
