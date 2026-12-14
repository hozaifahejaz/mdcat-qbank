import { notFound } from "next/navigation";
import Shell from "@/components/public/Shell";
import { places } from "@/lib/colleges";
import { faqData, ld, mdcat, provinces as mdcatProvinces } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { govFees, privateFee } from "@/lib/fees";
import CollegeView, { collegeMeta } from "@/components/public/CollegeView";
import { collegePage, collegePages, collegePath, type CollegePage } from "@/lib/college-pages";
import "../../landing-new.css";
import "../../public.css";

/* /medical-colleges/<slug> is either a place (a city or a province: its government and private colleges, with closing
   merit where published and private MBBS seats) or one college (components/public/CollegeView.tsx). Both come from
   PMDC's college list in lib/college-directory.ts. */
export const dynamicParams = false;
export const generateStaticParams = () => [...places.map((p) => ({ place: p.slug })), ...collegePages.map((c) => ({ place: c.slug }))];
const updated = "2026-12-11";

type Params = Promise<{ place: string }>;
const findPlace = async (params: Params) => {
  const s = (await params).place;
  const place = places.find((p) => p.slug === s);
  if (!place) return null;
  const all = collegePages.filter((c) => (place.province ? c.province === place.province : place.cities.includes(c.city)));
  return { place, government: all.filter((c) => c.kind === "public"), privates: all.filter((c) => c.kind === "private") };
};
const pct = (n: number) => `${n.toFixed(2)}%`;
const byMerit = (a: CollegePage, b: CollegePage) => (b.merit?.now ?? 0) - (a.merit?.now ?? 0) || a.name.localeCompare(b.name);

export async function generateMetadata({ params }: { params: Params }) {
  const college = collegePage((await params).place);
  if (college) return collegeMeta(college);
  const f = await findPlace(params);
  if (!f) return {};
  const n = f.government.length + f.privates.length;
  const name = f.place.name;
  return pageMeta({
    title: [`Medical Colleges in ${name}: List, Merit and Fee`, `Medical Colleges in ${name}: Full List`].find((t) => t.length <= 60) ?? `Medical Colleges in ${name}`,
    description: `All ${n} MBBS colleges in ${name} on PMDC's list: ${f.government.length} government and ${f.privates.length} private, with closing merit where published, the fee and how admission works.`,
    path: `/medical-colleges/${f.place.slug}`,
    updated,
  });
}

function Table({ list, many }: { list: CollegePage[]; many: boolean }) {
  const withMerit = list.some((c) => c.merit);
  const withSeats = list.some((c) => c.seats);
  return (
    <div className="pub-scroll"><table className="pub-table">
      <thead><tr><th>College</th>{many && <th>City</th>}{withMerit && <th className="n">Closing merit</th>}{withSeats && <th className="n">MBBS seats</th>}</tr></thead>
      <tbody>
        {[...list].sort(byMerit).map((c) => (
          <tr key={c.slug}><td><a href={collegePath(c)}>{c.name}</a></td>{many && <td>{c.city}</td>}{withMerit && <td className="n">{c.merit ? pct(c.merit.now) : <small>Not listed</small>}</td>}{withSeats && <td className="n">{c.seats ?? ""}</td>}</tr>
        ))}
      </tbody>
    </table></div>
  );
}

export default async function Place({ params }: { params: Params }) {
  const college = collegePage((await params).place);
  if (college) return <CollegeView c={college} />;
  const f = await findPlace(params);
  if (!f) notFound();
  const { place, government, privates } = f;
  const seats = privates.reduce((n, c) => n + (c.seats ?? 0), 0);
  const total = government.length + privates.length;
  const many = !!place.province || place.cities.length > 1;
  const trail = [{ name: "Home", href: "/" }, { name: "Medical colleges", href: "/medical-colleges" }, { name: place.name, href: `/medical-colleges/${place.slug}` }];
  const ranked = [...government].filter((c) => c.merit).sort(byMerit);
  /* A FAQ answer that names 20 colleges in one sentence is unreadable; the tables above list them all. Name up to six,
     highest merit first where there is merit, and point to the table for the rest. */
  const names = (xs: typeof government) => {
    const sorted = [...xs].sort((x, y) => (y.merit?.now ?? -1) - (x.merit?.now ?? -1));
    const n = (c: (typeof xs)[number]) => (many ? `${c.name} (${c.city})` : c.name);
    if (sorted.length <= 6) return `${sorted.length > 1 ? `${sorted.slice(0, -1).map(n).join(", ")} and ${n(sorted.at(-1)!)}` : n(sorted[0]!)}.`;
    const top = sorted.slice(0, 4);
    return `${xs.length} colleges. ${top.some((c) => c.merit) ? "The highest on merit" : "Among them"}: ${top.map(n).join(", ")}. All ${xs.length} are in the table above.`;
  };
  const faqs = [
    { q: `How many medical colleges are in ${place.name}?`, a: `${total} MBBS colleges on PMDC's list: ${government.length} government and ${privates.length} private.` },
    ...(government.length ? [{ q: `Which are the government medical colleges in ${place.name}?`, a: names(government) }] : []),
    ...(privates.length ? [{ q: `Which are the private medical colleges in ${place.name}?`, a: names(privates) }] : []),
    ...(ranked.length ? [{ q: `Which government medical college in ${place.name} has the highest merit?`, a: `${ranked[0]!.name}, which closed at ${pct(ranked[0]!.merit!.now)} on open merit (${ranked[0]!.merit!.nowLabel}).` }] : []),
    { q: `How do I get admission to a medical college in ${place.name}?`, a: `Pass the MDCAT with at least ${mdcat.pass.mbbs}% for MBBS, then apply through the admitting university. Seats go by aggregate: MDCAT ${mdcat.weights.mdcat}%, FSc ${mdcat.weights.hssc}%, matric ${mdcat.weights.ssc}%.` },
  ];
  const region = place.province ?? [...government, ...privates][0]?.province;
  const gfee = govFees.find((x) => x.region === region);
  const prov = mdcatProvinces.find((x) => x.region === region);
  const feeLine = `${gfee ? `A government seat${place.province ? "" : ` in ${region}`} costs ${gfee.first.replace(/^About/, "about")} for the 1st year. ` : ""}A private college may charge up to ${privateFee.cap} a year in tuition, or up to ${privateFee.approved} where PMDC has approved it.`;
  faqs.splice(faqs.length - 1, 0, { q: `What is the MBBS fee in ${place.name}?`, a: feeLine });
  const cities = places.filter((p) => !p.province && p !== place);
  const provinces = places.filter((p) => p.province && p !== place);
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>Medical colleges in {place.name}{" "}<br /><span>government and private</span></h1>
        <p className="lede">{place.name} has <b>{total} MBBS colleges</b> on PMDC&apos;s list: {government.length} government and {privates.length} private.</p>
        <p className="asof">PMDC&apos;s list of recognised colleges, with merit from the 2026-27 lists. Checked 10 December 2026.</p>
      </header>

      <div className="pub-stats three">
        <div><b>{government.length}</b> <span>government</span></div>
        <div><b>{privates.length}</b> <span>private</span></div>
        <div><b>{seats ? seats.toLocaleString("en-GB") : "—"}</b> <span>private MBBS seats a year</span></div>
      </div>

      {government.length > 0 && (
        <>
          <h2>Government medical colleges</h2>
          <Table list={government} many={many} />
        </>
      )}
      {privates.length > 0 && (
        <>
          <h2>Private medical colleges</h2>
          <Table list={privates} many={many} />
          <p className="note">Confirm a college&apos;s recognition on <a href="https://pmdc.pk" rel="noopener">pmdc.pk</a> on the day you apply.</p>
        </>
      )}
      <p className="note">Closing merit is MBBS on open merit in the latest first list. Open a college for its teaching hospitals, merit and the MDCAT marks it needs.</p>

      <h2>MBBS fee in {place.name}</h2>
      <p>{feeLine} Hostel, transport and examination fees come on top. Ask a college for its fee in writing before you pay; the figures and the colleges allowed more are in the <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a>.</p>

      <h2>{place.province ? "Other provinces" : "Other cities"}</h2>
      <div className="pub-grid">
        {(place.province ? provinces : cities).map((p) => <a key={p.slug} className="tile" href={`/medical-colleges/${p.slug}`}><b>{p.name}</b></a>)}
        <a className="tile" href="/medical-colleges"><b>All of Pakistan</b></a>
      </div>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((x) => <details key={x.q} open><summary>{x.q}</summary><p>{x.a}</p></details>)}
      </div>
      <p className="note">{prov && <>The MDCAT in {prov.name} is held by {prov.body}: <a href={`/mdcat/${prov.slug}`}>MDCAT {prov.short}, merit and past papers</a>. </>}Work out your merit with the <a href="/mdcat/aggregate-calculator">aggregate calculator</a> and start with the <a href="/mdcat/mock-test">free MDCAT mock test</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
