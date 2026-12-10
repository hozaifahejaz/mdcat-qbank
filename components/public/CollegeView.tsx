import Shell from "@/components/public/Shell";
import { collegePages, collegePath, marksTable, type CollegePage } from "@/lib/college-pages";
import { entry, faqData, ld, mdcat, mdcatNeeded } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";

/* One government medical college: its closing merit this year and last, where it stands in its province, the MDCAT
   marks that reach it at a few FSc and matric marks, who admits to it and the colleges near it on merit. */
const updated = "2026-12-07";
const pct = (n: number) => `${n.toFixed(2)}%`;

export function collegeMeta(c: CollegePage) {
  return pageMeta({
    title: [`${c.name} Merit 2026: Closing Merit and Admission`, `${c.name} Closing Merit 2026`, `${c.name} Merit 2026`].find((t) => t.length <= 60) ?? `${c.name} Merit 2026`,
    description: `${c.name}, ${c.city}: MBBS closed at ${pct(c.now)} on open merit (${c.nowLabel})${c.before ? `, against ${pct(c.before)} a year earlier` : ""}. Marks you need and how ${c.body} admits.`,
    path: collegePath(c),
    updated,
  });
}

export default function CollegeView({ c }: { c: CollegePage }) {
  const same = collegePages.filter((x) => x.body === c.body);
  const i = same.indexOf(c);
  const near = same.slice(Math.max(0, i - 3), i + 4).filter((x) => x !== c);
  const at95 = mdcatNeeded(c.now, 95, 95);
  const change = c.before ? c.now - c.before : null;
  const trail = [{ name: "Home", href: "/" }, { name: "Medical colleges", href: "/guides/medical-colleges-in-pakistan" }, { name: c.name, href: collegePath(c) }];
  const faqs = [
    { q: `What is the closing merit of ${c.name}?`, a: `MBBS on open merit closed at ${pct(c.now)} (${c.nowLabel}).${c.before ? ` A year earlier it closed at ${pct(c.before)}.` : ""} Later lists close a little lower as seats move.` },
    { q: `How many MDCAT marks do I need for ${c.name}?`, a: at95 <= mdcat.mcqs ? `With 95% in both FSc and matric, about ${at95} out of ${mdcat.mcqs} reaches this year's closing merit. The table on this page gives other FSc marks.` : `With 95% in FSc and matric even full marks would not reach this year's closing merit; higher FSc marks are needed.` },
    { q: `How do I get admission to ${c.name}?`, a: `Pass the MDCAT with at least ${mdcat.pass.mbbs}% for MBBS, with at least ${entry.hssc}% in FSc pre-medical, then apply to ${c.body}, which admits to ${c.region}'s public colleges by aggregate: MDCAT ${mdcat.weights.mdcat}%, FSc ${mdcat.weights.hssc}%, matric ${mdcat.weights.ssc}%.` },
    { q: `Where does ${c.name} rank on merit?`, a: `It closed ${ordinal(c.rank)} highest of ${c.of} public MBBS colleges on the ${c.body} list.` },
  ];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>{c.name}<br /><span>merit and admission</span></h1>
        <p className="lede">A government medical college in <b>{c.city}</b>, {c.region}. {c.body} admits to it on the MDCAT aggregate.</p>
        <p className="asof">{c.nowLabel}.</p>
      </header>

      <div className="pub-stats">
        <div><b>{pct(c.now)}</b><span>closing merit, MBBS</span></div>
        <div><b>{c.before ? pct(c.before) : "n/a"}</b><span>a year earlier</span></div>
        <div><b>{ordinal(c.rank)} of {c.of}</b><span>on merit in {c.region === "Punjab" ? "Punjab" : "KPK"}</span></div>
        <div><b>{at95 <= mdcat.mcqs ? `${at95} / ${mdcat.mcqs}` : "Over 180"}</b><span>MDCAT at 95% FSc and matric</span></div>
      </div>

      <h2>Closing merit</h2>
      <table className="pub-table">
        <thead><tr><th>List</th><th className="n">MBBS open merit</th></tr></thead>
        <tbody>
          <tr><td>{c.nowLabel}</td><td className="n">{pct(c.now)}</td></tr>
          {c.before && <tr><td>{c.beforeLabel}</td><td className="n">{pct(c.before)}</td></tr>}
          {c.bds && <tr><td>BDS at {c.bds.name}, {c.nowLabel}</td><td className="n">{pct(c.bds.merit)}</td></tr>}
        </tbody>
      </table>
      <p className="note">
        {change !== null && <>Merit is {change >= 0 ? "up" : "down"} {Math.abs(change).toFixed(2)} points on a year earlier. </>}
        Closing merit is the lowest aggregate selected on open merit. Reserved seats close lower. <a href={c.meritPath}>Every {c.body} college&apos;s merit</a>.
      </p>

      <h2>MDCAT marks you need</h2>
      <p className="note">The MDCAT score out of {mdcat.mcqs} that reaches {pct(c.now)}, if your FSc and matric are both at the mark shown.</p>
      <table className="pub-table">
        <thead><tr><th>FSc and matric</th><th className="n">MDCAT needed</th></tr></thead>
        <tbody>
          {marksTable(c.now).map((r) => <tr key={r.p}><td>{r.p}%</td><td className="n">{r.need > mdcat.mcqs ? "Out of reach" : `${r.need} / ${mdcat.mcqs}`}</td></tr>)}
        </tbody>
      </table>
      <p className="note">Put in your own marks with the <a href="/mdcat/marks-needed">marks needed calculator</a> or the <a href="/mdcat/aggregate-calculator">aggregate calculator</a>.</p>

      <h2>Colleges near it on merit</h2>
      <table className="pub-table">
        <thead><tr><th>College</th><th>City</th><th className="n">Closing merit</th></tr></thead>
        <tbody>
          {near.map((x) => <tr key={x.slug}><td><a href={collegePath(x)}>{x.name}</a></td><td>{x.city}</td><td className="n">{pct(x.now)}</td></tr>)}
        </tbody>
      </table>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((x) => <details key={x.q}><summary>{x.q}</summary><p>{x.a}</p></details>)}
      </div>
      <p className="note">
        More: <a href={c.province}>MDCAT in {c.region}</a>
        {c.place && <>, <a href={`/medical-colleges/${c.place.slug}`}>all medical colleges in {c.place.name}</a></>}
        , <a href="/mdcat">chapter-wise MDCAT MCQs</a>, <a href="/mdcat/past-papers">MDCAT past papers</a> and the <a href="/mdcat/full-mock-test">free full-length mock</a>.
      </p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld({ "@context": "https://schema.org", "@type": "CollegeOrUniversity", name: c.name, address: { "@type": "PostalAddress", addressLocality: c.city, addressRegion: c.region, addressCountry: "PK" } })} />
    </Shell>
  );
}

function ordinal(n: number) {
  const s = n % 100 >= 11 && n % 100 <= 13 ? "th" : ["th", "st", "nd", "rd"][n % 10] ?? "th";
  return `${n}${s}`;
}
