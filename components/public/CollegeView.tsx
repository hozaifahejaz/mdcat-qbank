import Shell from "@/components/public/Shell";
import { collegePages, collegePath, marksTable, type CollegePage } from "@/lib/college-pages";
import { entry, faqData, ld, mdcat, mdcatNeeded, meritPrivate } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";

/* One medical college, government or private: who runs it, its teaching hospitals as PMDC lists them, who admits to
   it, and, where a list has been published, its closing merit, rank and the MDCAT marks that reach it, then the
   colleges near it on merit or in the same city. */
const updated = "2026-12-10";
const pct = (n: number) => `${n.toFixed(2)}%`;
const list = (xs: string[]) => (xs.length < 2 ? xs.join("") : `${xs.slice(0, -1).join(", ")} and ${xs.at(-1)}`);

export function collegeMeta(c: CollegePage) {
  const m = c.merit;
  const kind = c.kind === "private" ? "private" : "government";
  return pageMeta({
    title: (m
      ? [`${c.name} Merit 2026: Closing Merit and Admission`, `${c.name} Closing Merit 2026`, `${c.name} Merit 2026`]
      : [`${c.name}: Admission, Hospitals and Seats`, `${c.name}, ${c.city}: Admission`, `${c.name}`]).find((t) => t.length <= 60) ?? c.name,
    description: m
      ? `${c.name}, ${c.city}: MBBS closed at ${pct(m.now)} on open merit (${m.nowLabel})${m.before ? `, against ${pct(m.before)} a year earlier` : ""}. Teaching hospitals, marks you need and how ${c.body ?? "admission"} works.`
      : `${c.name} is a ${kind} medical college in ${c.city}, ${c.province}${c.seats ? ` with ${c.seats} MBBS seats a year` : ""}. Teaching hospitals, who admits to it and what MDCAT score you need.`,
    path: collegePath(c),
    updated,
  });
}

export default function CollegeView({ c }: { c: CollegePage }) {
  const m = c.merit;
  const priv = c.kind === "private";
  const kindWord = priv ? "private" : "government";
  const fp = priv ? 85 : 95;
  const rows = priv ? [95, 90, 85, 80, 75] : undefined;
  const at = m ? mdcatNeeded(m.now, fp, fp) : 0;
  const change = m?.before ? m.now - m.before : null;
  const same = m ? collegePages.filter((x) => x.merit?.list === m.list).sort((a, b) => b.merit!.now - a.merit!.now) : [];
  const i = same.indexOf(c);
  const near = m ? same.slice(Math.max(0, i - 3), i + 4).filter((x) => x !== c) : collegePages.filter((x) => x !== c && x.city === c.city).slice(0, 8);
  const hospitals = [...c.own, ...c.aff];
  const trail = [{ name: "Home", href: "/" }, { name: "Medical colleges", href: "/medical-colleges" }, { name: c.name, href: collegePath(c) }];
  const admits = c.body
    ? `${c.body} admits to it on the aggregate: ${c.body === "NUMS" ? "the NUMS test" : c.body === "AKU" ? "AKU's own test" : "MDCAT"} ${mdcat.weights.mdcat}%, FSc ${mdcat.weights.hssc}% and matric ${mdcat.weights.ssc}%.`
    : `It admits on the aggregate PMDC sets (MDCAT ${mdcat.weights.mdcat}%, FSc ${mdcat.weights.hssc}%, matric ${mdcat.weights.ssc}%); check the college's own admission notice for how to apply.`;
  const faqs = [
    ...(m ? [{ q: `What is the closing merit of ${c.name}?`, a: `MBBS on open merit closed at ${pct(m.now)} (${m.nowLabel}).${m.before ? ` A year earlier it closed at ${pct(m.before)}.` : ""} Later lists close a little lower as seats move.` }] : []),
    ...(m ? [{ q: `How many MDCAT marks do I need for ${c.name}?`, a: at <= mdcat.mcqs ? `With ${fp}% in both FSc and matric, about ${at} out of ${mdcat.mcqs} reaches this year's closing merit. The table on this page gives other FSc marks.` : `With ${fp}% in FSc and matric even full marks would not reach this year's closing merit; higher FSc marks are needed.` }] : []),
    { q: `How do I get admission to ${c.name}?`, a: `Pass the MDCAT with at least ${mdcat.pass.mbbs}% for MBBS, with at least ${entry.hssc}% in FSc pre-medical or equivalent. ${admits}` },
    ...(hospitals.length ? [{ q: `Which hospital is attached to ${c.name}?`, a: `PMDC lists ${list(hospitals)} as its teaching ${hospitals.length > 1 ? "hospitals" : "hospital"}.` }] : []),
    ...(priv && c.body === "UHS" ? [{ q: `What is the fee at ${c.name}?`, a: `Students selected on the UHS list pay Rs ${meritPrivate.confirm.toLocaleString("en-GB")} to UHS to confirm the seat, then the rest of the year's fee to the college, within PMDC's cap for private colleges. Check the college's own fee notice for the exact figure.` }] : []),
    ...(m ? [{ q: `Where does ${c.name} rank on merit?`, a: `It closed ${ordinal(m.rank)} highest of ${m.of} ${priv ? "private" : "public"} MBBS colleges on the ${m.list.replace(" private", "")} list.` }] : []),
  ];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>{c.name}<br /><span>{m ? "merit and admission" : "admission and hospitals"}</span></h1>
        <p className="lede">A {kindWord} medical college in <b>{c.city}</b>, {c.province}.{c.body ? ` ${c.body} admits to it.` : ""}</p>
        <p className="asof">{m ? `${m.nowLabel}. ` : ""}PMDC&apos;s list of recognised colleges.</p>
      </header>

      {m ? (
        <div className="pub-stats">
          <div><b>{pct(m.now)}</b><span>closing merit, MBBS</span></div>
          {!priv ? <div><b>{m.before ? pct(m.before) : "n/a"}</b><span>a year earlier</span></div> : <div><b>{c.seats ?? "n/a"}</b><span>MBBS seats a year</span></div>}
          <div><b>{ordinal(m.rank)} of {m.of}</b><span>{priv ? "private, " : ""}on merit in {c.province === "Punjab" ? "Punjab" : "KPK"}</span></div>
          <div><b>{at <= mdcat.mcqs ? `${at} / ${mdcat.mcqs}` : "Over 180"}</b><span>MDCAT at {fp}% FSc and matric</span></div>
        </div>
      ) : (() => {
        const cells: [string | number, string][] = [[priv ? "Private" : "Public", "sector"]];
        if (c.seats) cells.push([c.seats, "MBBS seats a year"]);
        if (hospitals.length) cells.push([hospitals.length, `teaching ${hospitals.length === 1 ? "hospital" : "hospitals"}`]);
        if (c.body) cells.push([c.body, "admits to it"]);
        if (cells.length < 4) cells.push(["55%", "MDCAT pass mark for MBBS"]);
        if (cells.length < 4) cells.push(["65%", "FSc pre-medical needed"]);
        return <div className="pub-stats">{cells.slice(0, 4).map(([v, l]) => <div key={l}><b>{v}</b><span>{l}</span></div>)}</div>;
      })()}

      {c.note && <p className="note"><b>Note:</b> {c.note}.</p>}

      {m && (
        <>
          <h2>Closing merit</h2>
          <table className="pub-table">
            <thead><tr><th>List</th><th className="n">MBBS open merit</th></tr></thead>
            <tbody>
              <tr><td>{m.nowLabel}</td><td className="n">{pct(m.now)}</td></tr>
              {m.before && <tr><td>{m.beforeLabel}</td><td className="n">{pct(m.before)}</td></tr>}
              {m.bds && <tr><td>BDS at {m.bds.name}, {m.nowLabel}</td><td className="n">{pct(m.bds.merit)}</td></tr>}
            </tbody>
          </table>
          <p className="note">
            {change !== null && <>Merit is {change >= 0 ? "up" : "down"} {Math.abs(change).toFixed(2)} points on a year earlier. </>}
            Closing merit is the lowest aggregate selected on open merit.{" "}
            {priv ? <>Overseas seats are filled on a separate list. <a href={m.meritPath}>Every private college&apos;s merit</a>.</> : <>Reserved seats close lower. <a href={m.meritPath}>Every {m.list} college&apos;s merit</a>.</>}
          </p>

          <h2>MDCAT marks you need</h2>
          <p className="note">The MDCAT score out of {mdcat.mcqs} that reaches {pct(m.now)}, if your FSc and matric are both at the mark shown.</p>
          <table className="pub-table">
            <thead><tr><th>FSc and matric</th><th className="n">MDCAT needed</th></tr></thead>
            <tbody>
              {marksTable(m.now, rows).map((r) => <tr key={r.p}><td>{r.p}%</td><td className="n">{r.need > mdcat.mcqs ? "Out of reach" : `${r.need} / ${mdcat.mcqs}`}</td></tr>)}
            </tbody>
          </table>
          <p className="note">Put in your own marks with the <a href="/mdcat/marks-needed">marks needed calculator</a> or the <a href="/mdcat/aggregate-calculator">aggregate calculator</a>.</p>
        </>
      )}

      {hospitals.length > 0 && (
        <>
          <h2>Teaching hospitals</h2>
          <table className="pub-table">
            <thead><tr><th>Hospital</th><th>Link</th></tr></thead>
            <tbody>
              {c.own.map((h) => <tr key={h}><td>{h}</td><td>Own</td></tr>)}
              {c.aff.map((h) => <tr key={h}><td>{h}</td><td>Affiliated</td></tr>)}
            </tbody>
          </table>
          <p className="note">As PMDC lists them for this college.</p>
        </>
      )}

      <h2>Admission</h2>
      <p className="note">{admits} You need at least {entry.hssc}% in FSc pre-medical or an <a href="/ibcc-equivalence-calculator">IBCC equivalent</a> and {mdcat.pass.mbbs}% in the MDCAT for MBBS.{c.web && <> College website: <a href={c.web} rel="noopener nofollow">{c.web.replace(/^https?:\/\/(www\.)?/, "")}</a>.</>}</p>

      {near.length > 0 && (
        <>
          <h2>{m ? "Colleges near it on merit" : `Other colleges in ${c.city}`}</h2>
          <table className="pub-table">
            <thead><tr><th>College</th><th>City</th>{m && <th className="n">Closing merit</th>}</tr></thead>
            <tbody>
              {near.map((x) => <tr key={x.slug}><td><a href={collegePath(x)}>{x.name}</a></td><td>{x.city}</td>{m && <td className="n">{x.merit ? pct(x.merit.now) : ""}</td>}</tr>)}
            </tbody>
          </table>
        </>
      )}

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((x) => <details key={x.q}><summary>{x.q}</summary><p>{x.a}</p></details>)}
      </div>
      <p className="note">
        More: <a href={c.provincePath}>medical colleges in {c.province}</a>
        {c.place && `/medical-colleges/${c.place.slug}` !== c.provincePath && <>, <a href={`/medical-colleges/${c.place.slug}`}>in {c.place.name}</a></>}
        {priv && <>, <a href="/guides/mbbs-fee-in-pakistan">MBBS fee in Pakistan</a></>}
        , <a href="/mdcat">chapter-wise MDCAT MCQs</a>, <a href="/mdcat/past-papers">MDCAT past papers</a> and the <a href="/mdcat/full-mock-test">free full-length mock</a>.
      </p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld({ "@context": "https://schema.org", "@type": "CollegeOrUniversity", name: c.name, ...(c.web ? { url: c.web } : {}), address: { "@type": "PostalAddress", addressLocality: c.city, addressRegion: c.province, addressCountry: "PK" } })} />
    </Shell>
  );
}

function ordinal(n: number) {
  const s = n % 100 >= 11 && n % 100 <= 13 ? "th" : ["th", "st", "nd", "rd"][n % 10] ?? "th";
  return `${n}${s}`;
}
