import Shell from "@/components/public/Shell";
import { collegeIndexed, collegePages, collegePath, marksTable, type CollegePage } from "@/lib/college-pages";
import { entry, faqData, ld, mdcat, mdcatNeeded, meritPrivate, provinces } from "@/lib/public";
import { firstFit, pageMeta, titleFits } from "@/lib/public-meta";
import { collegeFees } from "@/lib/college-fees";
import { applyBy, admissionChecked } from "@/lib/college-admission";
import { lumhs, sindhRange } from "@/lib/merit-sindh";

/* One medical college, government or private: who runs it, its teaching hospitals as PMDC lists them, who admits to
   it, and, where a list has been published, its closing merit, rank and the MDCAT marks that reach it, then the
   colleges near it on merit or in the same city. */
const updated = "2026-12-10";
const pct = (n: number) => `${n.toFixed(2)}%`;
/* "Islamabad, Islamabad" reads as a slip: name the province only when it differs from the city. */
const where = (c: CollegePage) => (c.city === c.province ? c.city : `${c.city}, ${c.province}`);
const list = (xs: string[]) => (xs.length < 2 ? xs.join("") : `${xs.slice(0, -1).join(", ")} and ${xs.at(-1)}`);

/* A college with no published closing merit of its own: the range its province's lists closed at, so the page still
   says what score to aim for. Only lists already on the site are used. */
export function meritRefs(c: CollegePage) {
  if (c.merit) return [];
  return [...new Set(collegePages.filter((x) => x.province === c.province && x.merit).map((x) => x.merit!.list))].map((l) => {
    const xs = collegePages.filter((x) => x.merit?.list === l).map((x) => x.merit!.now);
    const first = collegePages.find((x) => x.merit?.list === l)!.merit!;
    return { list: l, label: first.nowLabel, path: first.meritPath, hi: Math.max(...xs), lo: Math.min(...xs), n: xs.length };
  });
}

const rs = (n: number) => `Rs ${n.toLocaleString("en-GB")}`;

/* Search snippets: Google rewrites a description that has no facts in it (it pulled "1teaching hospital 55%MDCAT pass
   mark" from the figure tiles), so the description leads with what people search a college for: private or
   government, seats, who admits, merit and, where the college publishes it, the fee. "Fee" goes in the title only
   when the page has the college's own figure. */
export function collegeMeta(c: CollegePage) {
  const m = c.merit;
  const sector = c.kind === "private" ? "Private" : "Government";
  const fee = collegeFees[c.slug];
  /* Only a list this college is admitted through, of its own sector: a NUMS or government college never quotes the
     UHS private range. */
  const ref = meritRefs(c).find((r) => r.list.startsWith(c.body ?? "-") && r.list.includes("private") === (c.kind === "private"));
  const facts = [
    /* The name first: without it 26 colleges with the same city, sector and seats shared one description. */
    `${c.name}: ${sector.toLowerCase()} medical college in ${where(c)}`,
    c.seats ? `${c.seats} MBBS seats` : "",
    m ? "" : c.body === "AKU" ? "own admission test" : c.body ? `admission through ${c.body}` : "",
  ].filter(Boolean).join(", ");
  /* "UHS private 3rd list, 3 December 2026" -> "UHS 3rd list, 3 Dec 2026", so the line fits a snippet. */
  const short = (l: string) => l.replace(" private", "").replace(/(\d+) ([A-Z][a-z]{2})[a-z]* (\d{4})/, "$1 $2 $3");
  const meritLine = m
    ? `MBBS closed at ${pct(m.now)} (${short(m.nowLabel)})${m.before ? `, ${pct(m.before)} a year earlier` : m.earlier?.length ? `, ${pct(m.earlier.at(-1)!.merit)} in the first list` : ""}.`
    : ref ? `${ref.list} 2026 lists closed at ${pct(ref.lo)} to ${pct(ref.hi)}.` : "";
  const feeLine = fee ? `First-year fee ${rs(fee.year)} (${fee.session}).` : "";
  const titles = m
    ? [...(m.before ? [`${c.name} Closing Merit 2026 and 2025, MBBS`, `${c.name} Closing Merit 2026 and 2025`] : []), `${c.name} Closing Merit 2026 and Admission`, `${c.name} Closing Merit 2026`, `${c.name} Merit 2026`]
    : fee
    ? [`${c.name}, ${c.city}: Fee ${fee.session}, Merit and Seats`, `${c.name}: Fee ${fee.session}, Merit and Seats`, `${c.name}: Fee Structure ${fee.session}`, `${c.name}: Fee and Admission`]
    : [`${c.name}, ${c.city}: Merit, Seats and Admission`, `${c.name}, ${c.city}: Admission and Merit`, `${c.name}: Merit, Seats and Admission`, `${c.name}: Admission and Merit`];
  return pageMeta({
    title: titles.find(titleFits) ?? c.name,
    /* Fullest first; the merit and the fee matter more than the wording around them, so they are the last to go. */
    description: firstFit([
      [`${facts}.`, meritLine, feeLine, "Marks needed, hospitals and how to apply."],
      [`${facts}.`, meritLine, feeLine],
      [`${c.name}, ${c.city}: ${sector.toLowerCase()}${c.seats ? `, ${c.seats} MBBS seats` : ""}.`, meritLine, feeLine],
      [`${c.name}, ${c.city}.`, meritLine, feeLine],
      [`${facts}.`, meritLine],
      [`${facts}.`, "Marks needed, hospitals and how to apply."],
      [`${facts}.`],
    ].map((parts) => parts.filter(Boolean).join(" "))),
    path: collegePath(c),
    updated,
    index: collegeIndexed(c, !!fee),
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
  const refs = meritRefs(c);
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
  const fee = collegeFees[c.slug];
  const kpBig = ["Khyber Medical College", "Khyber Girls Medical College", "Ayub Medical College"].includes(c.name);
  /* Which portal the student applies on: UHS runs separate public and private forms; KMU's form is for public colleges. */
  const apply = c.body === "UHS" ? applyBy[priv ? "UHS private" : "UHS"] : c.body === "KMU" && !priv ? applyBy.KMU : undefined;
  const isLumhs = c.name === "Liaquat University of Medical and Health Sciences";
  const faqs = [
    { q: `Is ${c.name} private or government?`, a: `${c.name} is a ${kindWord} medical college in ${where(c)}, on PMDC's list of recognised colleges.${c.body ? ` ${c.body === "AKU" ? "It runs its own admission test." : `${c.body} admits to it.`}` : ""}` },
    ...(fee ? [{ q: `What is the fee structure of ${c.name}?`, a: `${rs(fee.year)} for the first year of MBBS in ${fee.session}, as the college publishes it.${fee.note ? ` ${fee.note}` : ""}` }] : []),
    ...(m ? [{ q: `What is the closing merit of ${c.name}?`, a: `MBBS on open merit closed at ${pct(m.now)} (${m.nowLabel}).${m.earlier?.length ? ` Earlier lists: ${m.earlier.map((e) => `${pct(e.merit)} (${e.label})`).join(", ")}.` : ""}${m.before ? ` A year earlier it closed at ${pct(m.before)}.` : ""} Later lists close lower as seats move.` }] : []),
    ...(m ? [{ q: `How many MDCAT marks do I need for ${c.name}?`, a: at <= mdcat.mcqs ? `With ${fp}% in both FSc and matric, about ${at} out of ${mdcat.mcqs} reaches this year's closing merit. The table on this page gives other FSc marks.` : `With ${fp}% in FSc and matric even full marks would not reach this year's closing merit; higher FSc marks are needed.` }] : []),
    { q: `How do I get admission to ${c.name}?`, a: aku ? `Apply to AKU directly and sit its admission test. ${admits}` : `Pass the MDCAT with at least ${mdcat.pass.mbbs}% for MBBS, with at least ${entry.hssc}% in FSc pre-medical or equivalent. ${admits}` },
    ...(hospitals.length ? [{ q: `Which hospital is attached to ${c.name}?`, a: `PMDC lists ${list(hospitals)} as its teaching ${hospitals.length > 1 ? "hospitals" : "hospital"}.` }] : []),
    ...(!priv && c.province === "Khyber Pakhtunkhwa" ? [{ q: `What is the fee structure of ${c.name}?`, a: `${kpBig ? "Rs 102,000" : "Rs 87,000"} in all for the first year of MBBS on open merit (KMU admission policy for public colleges, 2025-26).` }] : []),
    ...(!priv && c.province === "Punjab" && !fee ? [{ q: `What is the fee structure of ${c.name}?`, a: "Punjab's government medical colleges charge about Rs 18,000 a year for MBBS on open merit." }] : []),
    ...(apply ? [{ q: `Where is the admission portal for ${c.name}?`, a: `There is no separate form for the college: apply on ${c.body}'s portal, ${apply.portal}${apply.bds ? ` (BDS: ${apply.bds})` : ""}, and rank ${c.name} among your choices.${apply.window ? ` The ${apply.session} form was open ${apply.window}.` : ""}${apply.fee ? ` The form fee is ${apply.fee}.` : ""}` }] : []),
    ...(isLumhs ? [{ q: "What was the closing merit at LUMHS?", a: `LUMHS fills its MBBS seats district by district. In the 2026-27 final lists the last candidate selected scored ${sindhRange.low.toFixed(2)}% to ${sindhRange.top.toFixed(2)}%, depending on the district.` }] : []),
    ...(aku && !fee ? [{ q: `What is the fee structure of ${c.name}?`, a: "AKU sets its own fee and publishes it with its admission information each year, along with its financial aid. Check aku.edu for the current figure." }] : []),
    ...(priv && c.body !== "UHS" && !aku && !fee ? [{ q: `What is the fee structure of ${c.name}?`, a: `It sets its own fee within PMDC's cap on private tuition: Rs 1.8 million a year, Rs 1.89 million for 2025-26. Check the college's own fee notice for the exact figure.` }] : []),
    ...(priv && c.body === "UHS" && !fee ? [{ q: `What is the fee structure of ${c.name}?`, a: `Students selected on the UHS list pay Rs ${meritPrivate.confirm.toLocaleString("en-GB")} to UHS to confirm the seat, then the rest of the year's fee to the college, within PMDC's cap for private colleges. Check the college's own fee notice for the exact figure.` }] : []),
    ...(m ? [{ q: `Where does ${c.name} rank on merit?`, a: `${m.rank === 1 ? "It had the highest closing merit" : `It closed ${ordinal(m.rank)} highest`} of the ${m.of} ${priv ? "private" : "public"} MBBS colleges on the ${m.list.replace(" private", "")} list.` }] : []),
  ];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>{c.name}{" "}<br /><span>{m ? "merit and admission" : "merit, seats and admission"}</span></h1>
        <p className="lede">A {kindWord} medical college in <b>{c.city}</b>{c.city !== c.province && <>, {c.province}</>}.{c.body ? ` ${c.body} admits to it.` : ""}</p>
        <p className="asof">Sources: {m ? `${m.nowLabel} and ` : ""}PMDC&apos;s list of recognised colleges.</p>
      </header>

      {m ? (
        <div className="pub-stats">
          <div><b>{pct(m.now)}</b> <span>closing merit, MBBS</span></div>
          {!priv ? <div><b>{m.before ? pct(m.before) : "n/a"}</b> <span>a year earlier</span></div> : <div><b>{c.seats ?? "n/a"}</b> <span>MBBS seats a year</span></div>}
          <div><b>{ordinal(m.rank)} of {m.of}</b> <span>{priv ? "private, " : ""}on merit in {c.province === "Punjab" ? "Punjab" : "KPK"}</span></div>
          <div><b>{at <= mdcat.mcqs ? `${at} / ${mdcat.mcqs}` : "Over 180"}</b> <span>MDCAT at {fp}% FSc and matric</span></div>
        </div>
      ) : (() => {
        const cells: [string | number, string][] = [[priv ? "Private" : "Government", "medical college"]];
        if (c.seats) cells.push([c.seats, "MBBS seats a year"]);
        if (hospitals.length) cells.push([hospitals.length, `teaching ${hospitals.length === 1 ? "hospital" : "hospitals"}`]);
        if (c.body) cells.push([c.body, "admits to it"]);
        if (cells.length < 4) cells.push(["55%", "MDCAT pass mark for MBBS"]);
        if (cells.length < 4) cells.push([`${entry.hssc}%`, "FSc pre-medical needed"]);
        return <div className="pub-stats">{cells.slice(0, 4).map(([v, l]) => <div key={l}><b>{v}</b> <span>{l}</span></div>)}</div>;
      })()}

      {c.note && <p className="note"><b>Note:</b> {c.note}.</p>}

      {m && (
        <>
          <h2>Closing merit</h2>
          <table className="pub-table">
            <thead><tr><th>List</th><th className="n">MBBS open merit</th></tr></thead>
            <tbody>
              <tr><td>{m.nowLabel}</td><td className="n">{pct(m.now)}</td></tr>
              {m.earlier?.map((e) => <tr key={e.label}><td>{e.label}</td><td className="n">{pct(e.merit)}</td></tr>)}
              {m.before && <tr><td>{m.beforeLabel}</td><td className="n">{pct(m.before)}</td></tr>}
              {m.bds && <tr><td>BDS at {m.bds.name}, {m.bds.label ?? m.nowLabel}</td><td className="n">{pct(m.bds.merit)}</td></tr>}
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

      {apply && (
        <>
          <h2>How to apply</h2>
          <p className="note">Apply on {c.body}&apos;s {priv ? "private" : "public"} college portal, <b>{apply.portal}</b>{apply.bds && <> (BDS: <b>{apply.bds}</b>)</>}. There is no separate form for {c.name}.{apply.window && <> The {apply.session} MBBS form was open {apply.window}{apply.bdsWindow && <>; BDS {apply.bdsWindow}</>}.</>}{apply.fee && <> Form fee: {apply.fee}.</>}</p>
          <ol>{apply.steps.map((x) => <li key={x}>{x}</li>)}</ol>
          <p className="note">From {c.body}&apos;s <a href={apply.source} rel="noopener nofollow">admission notice</a>, read {admissionChecked}. Dates change each year.</p>
        </>
      )}

      {isLumhs && (
        <>
          <h2>Closing merit by district</h2>
          <p className="note">LUMHS fills MBBS seats district by district, so each district closes at its own merit. 2026-27 final lists:</p>
          <table className="pub-table">
            <thead><tr><th>District</th><th className="n">Seats</th><th className="n">Last selected</th></tr></thead>
            <tbody>{[...lumhs].sort((a, b) => b[2] - a[2]).map(([d, n, v]) => <tr key={d}><td>{d}</td><td className="n">{n}</td><td className="n">{pct(v)}</td></tr>)}</tbody>
          </table>
          <p className="note">More, with last year&apos;s figures: <a href="/mdcat/merit-list/sindh">Sindh MBBS merit list</a>.</p>
        </>
      )}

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

      {fee ? (
        <>
          <h2>Fee structure {fee.session}</h2>
          <table className="pub-table">
            <thead><tr><th>Charge</th><th className="n">Rs</th></tr></thead>
            <tbody>
              {(fee.items ?? []).map(([k, v]) => <tr key={k}><td>{k}</td><td className="n">{v.toLocaleString("en-GB")}</td></tr>)}
              <tr><td><b>First year, MBBS</b></td><td className="n"><b>{fee.year.toLocaleString("en-GB")}</b></td></tr>
            </tbody>
          </table>
          <p className="note">{fee.note ? `${fee.note} ` : ""}From the <a href={fee.source} rel="noopener nofollow">college&apos;s published fee</a>, read {fee.checked}. Fees change each session; check before you pay.{priv ? <> PMDC&apos;s cap and what it leaves out: <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a>.</> : null}</p>
        </>
      ) : priv ? (
        <>
          <h2>Fee structure</h2>
          <ul>
            <li>PMDC caps private MBBS tuition at Rs 1.89 million a year for 2025-26 (Rs 1.8 million plus the 5% rise it allowed).</li>
            <li>A college may charge more only with PMDC&apos;s approval.</li>
            <li>Hostel, transport and exam fees are extra.</li>
          </ul>
          <p className="note">{c.name} has not published its own fee here yet, so check its fee notice before you pay. What the cap leaves out: <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a>.</p>
        </>
      ) : c.province === "Punjab" ? (
        <>
          <h2>Fee structure</h2>
          <p className="note">Government medical colleges in Punjab charge about Rs 18,000 a year for MBBS. See the <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a> for the full picture.</p>
        </>
      ) : c.province === "Khyber Pakhtunkhwa" ? (
        <>
          <h2>Fee structure</h2>
          <p className="note">On open merit, the first year of MBBS costs {kpBig ? "Rs 102,000 in all charges (tuition Rs 51,500)" : "Rs 87,000 in all charges (tuition Rs 36,500)"} at {c.name}, from KMU&apos;s admission policy for public colleges, 2025-26.{kpBig ? " Khyber Medical College, Khyber Girls Medical College and Ayub Medical College charge more than the other public colleges, which take Rs 87,000." : " Khyber Medical College, Khyber Girls Medical College and Ayub Medical College charge Rs 102,000."} Self-finance seats cost far more. See the <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a>.</p>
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
        Read next: <a href={c.provincePath}>medical colleges in {c.province}</a>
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
