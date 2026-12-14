import Shell from "@/components/public/Shell";
import { collegePages, collegePath, marksTable, type CollegePage } from "@/lib/college-pages";
import { entry, faqData, ld, mdcat, mdcatNeeded, meritPrivate, provinces } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";

/* One medical college, government or private: who runs it, its teaching hospitals as PMDC lists them, who admits to
   it, and, where a list has been published, its closing merit, rank and the MDCAT marks that reach it, then the
   colleges near it on merit or in the same city. */
const updated = "2026-12-10";
const pct = (n: number) => `${n.toFixed(2)}%`;
/* "Islamabad, Islamabad" reads as a slip: name the province only when it differs from the city. */
const where = (c: CollegePage) => (c.city === c.province ? c.city : `${c.city}, ${c.province}`);
const list = (xs: string[]) => (xs.length < 2 ? xs.join("") : `${xs.slice(0, -1).join(", ")} and ${xs.at(-1)}`);

export function collegeMeta(c: CollegePage) {
  const m = c.merit;
  const kind = c.kind === "private" ? "private" : "government";
  return pageMeta({
    title: (m
      ? [...(m.before ? [`${c.name} Closing Merit 2026 and 2025, MBBS`, `${c.name} Closing Merit 2026 and 2025`] : []), `${c.name} Closing Merit 2026 and Admission`, `${c.name} Closing Merit 2026`, `${c.name} Merit 2026`]
      : [`${c.name}, ${c.city}: Admission, Seats and Fee`, `${c.name}, ${c.city}: Admission and Fee`, `${c.name}, ${c.city}: Admission`, `${c.name}: Admission and Fee`, `${c.name}`]).find((t) => t.length <= 60) ?? c.name,
    description: m
      ? `${c.name}, ${c.city}: MBBS closed at ${pct(m.now)} on open merit (${m.nowLabel})${m.before ? `, against ${pct(m.before)} a year earlier` : ""}. Teaching hospitals, marks you need and how ${c.body ?? "admission"} works.`
      : `${c.name} is a ${kind} medical college in ${where(c)}${c.seats ? ` with ${c.seats} MBBS seats a year` : ""}. ${c.body === "AKU" ? "How AKU selects, its teaching hospital and fee." : `${kind === "private" ? "The PMDC fee cap, teaching" : "Teaching"} hospitals, who admits to it and the merit to aim for.`}`,
    path: collegePath(c),
    updated,
  });
}

export default function CollegeView({ c }: { c: CollegePage }) {
  const m = c.merit;
  const priv = c.kind === "private";
  const mdcatProv = provinces.find((x) => x.region === c.province);
  const kindWord = priv ? "private" : "government";
  const fp = priv ? 85 : 95;
  const rows = priv ? [95, 90, 85, 80, 75] : undefined;
  const at = m ? mdcatNeeded(m.now, fp, fp) : 0;
  const change = m?.before ? m.now - m.before : null;
  const same = m ? collegePages.filter((x) => x.merit?.list === m.list).sort((a, b) => b.merit!.now - a.merit!.now) : [];
  const i = same.indexOf(c);
  const near = m ? same.slice(Math.max(0, i - 3), i + 4).filter((x) => x !== c) : collegePages.filter((x) => x !== c && x.city === c.city).slice(0, 8);
  const hospitals = [...c.own, ...c.aff];
  /* A college with no published closing merit of its own: the range its province's lists closed at, so the page still
     says what score to aim for. Only lists already on the site are used. */
  const refs = m ? [] : [...new Set(collegePages.filter((x) => x.province === c.province && x.merit).map((x) => x.merit!.list))].map((l) => {
    const xs = collegePages.filter((x) => x.merit?.list === l).map((x) => x.merit!.now);
    const first = collegePages.find((x) => x.merit?.list === l)!.merit!;
    return { list: l, label: first.nowLabel, path: first.meritPath, hi: Math.max(...xs), lo: Math.min(...xs), n: xs.length };
  });
  const others = near.length ? near : collegePages.filter((x) => x !== c && x.province === c.province).slice(0, 8);
  const trail = [{ name: "Home", href: "/" }, { name: "Medical colleges", href: "/medical-colleges" }, { name: c.name, href: collegePath(c) }];
  // AKU runs its own selection and publishes no aggregate weights: its test shortlists, then interviews decide
  // (AKU's MBBS admission information, aku.edu).
  const aku = c.body === "AKU";
  const admits = aku
    ? "AKU selects its own students: its admission test shortlists candidates, who are then interviewed, and the final decision weighs the interviews, references and the MDCAT result. AKU asks for at least 70% in HSSC (FSc) or the equivalent. Check aku.edu for this year's dates."
    : c.body
    ? `${c.body} admits to it on the aggregate: ${c.body === "NUMS" ? "the NUMS test" : c.body === "AKU" ? "AKU's own test" : "MDCAT"} ${mdcat.weights.mdcat}%, FSc ${mdcat.weights.hssc}% and matric ${mdcat.weights.ssc}%.`
    : `It admits on the aggregate PMDC sets (MDCAT ${mdcat.weights.mdcat}%, FSc ${mdcat.weights.hssc}%, matric ${mdcat.weights.ssc}%); check the college's own admission notice for how to apply.`;
  const faqs = [
    ...(m ? [{ q: `What is the closing merit of ${c.name}?`, a: `MBBS on open merit closed at ${pct(m.now)} (${m.nowLabel}).${m.before ? ` A year earlier it closed at ${pct(m.before)}.` : ""} Later lists close a little lower as seats move.` }] : []),
    ...(m ? [{ q: `How many MDCAT marks do I need for ${c.name}?`, a: at <= mdcat.mcqs ? `With ${fp}% in both FSc and matric, about ${at} out of ${mdcat.mcqs} reaches this year's closing merit. The table on this page gives other FSc marks.` : `With ${fp}% in FSc and matric even full marks would not reach this year's closing merit; higher FSc marks are needed.` }] : []),
    { q: `How do I get admission to ${c.name}?`, a: aku ? `Apply to AKU directly and sit its admission test. ${admits}` : `Pass the MDCAT with at least ${mdcat.pass.mbbs}% for MBBS, with at least ${entry.hssc}% in FSc pre-medical or equivalent. ${admits}` },
    ...(hospitals.length ? [{ q: `Which hospital is attached to ${c.name}?`, a: `PMDC lists ${list(hospitals)} as its teaching ${hospitals.length > 1 ? "hospitals" : "hospital"}.` }] : []),
    ...(aku ? [{ q: `What is the fee at ${c.name}?`, a: "AKU sets its own fee and publishes it with its admission information each year, along with its financial aid. Check aku.edu for the current figure." }] : []),
    ...(priv && c.body !== "UHS" && !aku ? [{ q: `What is the fee at ${c.name}?`, a: `It sets its own fee within PMDC's cap on private tuition: Rs 1.8 million a year, Rs 1.89 million for 2025-26. Check the college's own fee notice for the exact figure.` }] : []),
    ...(priv && c.body === "UHS" ? [{ q: `What is the fee at ${c.name}?`, a: `Students selected on the UHS list pay Rs ${meritPrivate.confirm.toLocaleString("en-GB")} to UHS to confirm the seat, then the rest of the year's fee to the college, within PMDC's cap for private colleges. Check the college's own fee notice for the exact figure.` }] : []),
    ...(m ? [{ q: `Where does ${c.name} rank on merit?`, a: `It closed ${ordinal(m.rank)} highest of ${m.of} ${priv ? "private" : "public"} MBBS colleges on the ${m.list.replace(" private", "")} list.` }] : []),
  ];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>{c.name}{" "}<br /><span>{m ? "merit and admission" : "admission and hospitals"}</span></h1>
        <p className="lede">A {kindWord} medical college in <b>{c.city}</b>{c.city !== c.province && <>, {c.province}</>}.{c.body ? ` ${c.body} admits to it.` : ""}</p>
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

      {refs.length > 0 && (
        <>
          <h2>Merit to aim for</h2>
          <p className="note">No college-wise closing merit has been published for {c.name}. These are the ranges the {c.province} lists closed at, as a guide.</p>
          <table className="pub-table">
            <thead><tr><th>List</th><th className="n">Highest</th><th className="n">Lowest</th></tr></thead>
            <tbody>
              {refs.map((r) => <tr key={r.list}><td><a href={r.path}>{r.label}</a> ({r.n} colleges)</td><td className="n">{pct(r.hi)}</td><td className="n">{pct(r.lo)}</td></tr>)}
            </tbody>
          </table>
        </>
      )}

      {priv ? (
        <>
          <h2>Fee</h2>
          <p className="note">PMDC caps the yearly tuition of private medical colleges at Rs 1.8 million, Rs 1.89 million for the 2025-26 session after the 5% rise it allowed; a college may charge more only with PMDC&apos;s approval. Hostel, transport and exam fees are extra. Check {c.name}&apos;s own fee notice for its figure, and the <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a> for what the cap leaves out.</p>
        </>
      ) : c.province === "Punjab" ? (
        <>
          <h2>Fee</h2>
          <p className="note">Government medical colleges in Punjab charge about Rs 18,000 a year for MBBS. See the <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a> for the full picture.</p>
        </>
      ) : null}

      {others.length > 0 && (
        <>
          <h2>{m ? "Colleges near it on merit" : near.length ? `Other colleges in ${c.city}` : `Other colleges in ${c.province}`}</h2>
          <table className="pub-table">
            <thead><tr><th>College</th><th>City</th>{m && <th className="n">Closing merit</th>}</tr></thead>
            <tbody>
              {others.map((x) => <tr key={x.slug}><td><a href={collegePath(x)}>{x.name}</a></td><td>{x.city}</td>{m && <td className="n">{x.merit ? pct(x.merit.now) : ""}</td>}</tr>)}
            </tbody>
          </table>
        </>
      )}

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((x) => <details key={x.q} open><summary>{x.q}</summary><p>{x.a}</p></details>)}
      </div>
      <p className="note">
        More: <a href={c.provincePath}>medical colleges in {c.province}</a>
        {c.place && `/medical-colleges/${c.place.slug}` !== c.provincePath && <>, <a href={`/medical-colleges/${c.place.slug}`}>in {c.place.name}</a></>}
        {mdcatProv && <>, <a href={`/mdcat/${mdcatProv.slug}`}>MDCAT {mdcatProv.short}</a></>}
        , <a href="/guides/mbbs-fee-in-pakistan">MBBS fee in Pakistan</a>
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
