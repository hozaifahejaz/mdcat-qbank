import Fold from "@/components/public/Fold";
import Shell from "@/components/public/Shell";
import { places } from "@/lib/colleges";
import { collegePages, collegePath, type CollegePage } from "@/lib/college-pages";
import type { Province } from "@/lib/college-directory";
import { abs, entry, faqData, ld, mdcat, provinces as mdcatProvinces } from "@/lib/public";

/* Lists of every MBBS college on PMDC's list: the whole country (/medical-colleges), or only government or only
   private colleges, grouped by province, with closing merit where published. */
const provinces: Province[] = ["Punjab", "Khyber Pakhtunkhwa", "Sindh", "Islamabad", "Balochistan", "Azad Kashmir"];
const pct = (n: number) => `${n.toFixed(2)}%`;
const byMerit = (a: CollegePage, b: CollegePage) => (b.merit?.now ?? 0) - (a.merit?.now ?? 0) || a.name.localeCompare(b.name);
const provinceSlug: Record<Province, string> = { "Punjab": "punjab", "Khyber Pakhtunkhwa": "kpk", "Sindh": "sindh", "Islamabad": "islamabad", "Balochistan": "balochistan", "Azad Kashmir": "azad-kashmir" };
/* The box above the lists: hides the rows that don't match, opens the provinces that have one, and puts everything back
   when it is cleared. Without script the lists are simply all there. */
const FIND = `(function(){var b=document.querySelector("[data-find-box]");if(!b)return;var i=b.querySelector("input"),none=b.querySelector("[data-find-none]"),rows=[].slice.call(document.querySelectorAll("tr[data-find]")),folds=[].slice.call(document.querySelectorAll("details.fold")),was=null;
i.addEventListener("input",function(){var q=i.value.toLowerCase().trim().split(/\\s+/).filter(Boolean),n=0;if(q.length&&!was)was=folds.map(function(d){return d.open});
rows.forEach(function(r){var ok=q.every(function(w){return r.dataset.find.indexOf(w)>=0});r.hidden=!ok;if(ok)n++});
folds.forEach(function(d,k){if(!q.length){d.hidden=false;if(was)d.open=was[k];return}var any=!!d.querySelector("tr[data-find]:not([hidden])");d.hidden=!any;d.open=any});if(!q.length)was=null;none.hidden=n>0})})()`;
/* The provinces with their own MDCAT page (/mdcat/<slug>): who holds the test there, merit formula and papers. */
const mdcatPage = (p: Province) => mdcatProvinces.find((x) => x.region === p);

export default function CollegeLists({ sector }: { sector?: "public" | "private" }) {
  const all = collegePages.filter((c) => !sector || c.kind === sector);
  const gov = collegePages.filter((c) => c.kind === "public"), priv = collegePages.filter((c) => c.kind === "private");
  const word = sector === "public" ? "government" : sector === "private" ? "private" : "";
  const path = sector === "public" ? "/medical-colleges/government" : sector === "private" ? "/medical-colleges/private" : "/medical-colleges";
  const trail = [{ name: "Home", href: "/" }, { name: "Medical colleges", href: "/medical-colleges" }, ...(sector ? [{ name: word, href: path }] : [])];
  const topGov = gov.filter((c) => c.merit).sort(byMerit).slice(0, 10);
  const topPriv = priv.filter((c) => c.merit).sort(byMerit).slice(0, 10);
  const faqs = [
    { q: `How many ${word ? `${word} ` : ""}medical colleges are in Pakistan?`, a: sector ? `${all.length} on PMDC's list: ${provinces.map((p) => `${all.filter((c) => c.province === p).length} in ${p}`).join(", ")}.` : `${all.length} MBBS colleges on PMDC's list: ${gov.length} government and ${priv.length} private.` },
    ...(sector !== "private" ? [{ q: "Which is the top government medical college in Pakistan by merit?", a: `On the 2026-27 lists, ${topGov[0]!.name} (${topGov[0]!.city}) closed highest at ${pct(topGov[0]!.merit!.now)} on open merit.` }] : []),
    ...(sector !== "public" ? [{ q: "Which private medical college has the highest merit in Punjab?", a: `${topPriv[0]!.name}, ${topPriv[0]!.city}, closed at ${pct(topPriv[0]!.merit!.now)} on the UHS private first list.` }] : []),
    { q: "How do I get admission to a medical college?", a: `Pass the MDCAT with at least ${mdcat.pass.mbbs}% for MBBS and have at least ${entry.hssc}% in FSc pre-medical. Seats go by aggregate: MDCAT ${mdcat.weights.mdcat}%, FSc ${mdcat.weights.hssc}%, matric ${mdcat.weights.ssc}%.` },
  ];
  const Top = ({ list, title }: { list: CollegePage[]; title: string }) => (
    <>
      <h2>{title}</h2>
      <div className="pub-scroll"><table className="pub-table fit">
        <thead><tr><th>Rank</th><th>College</th><th className="wide-only">City</th><th className="n">Closing merit</th></tr></thead>
        <tbody>{list.map((c, i) => <tr key={c.slug}><td>{i + 1}</td><td><a href={collegePath(c)}>{c.name}</a><small className="phone-only">{c.city}</small></td><td className="wide-only">{c.city}</td><td className="n">{pct(c.merit!.now)}</td></tr>)}</tbody>
      </table></div>
    </>
  );
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>{sector ? `${word[0]!.toUpperCase()}${word.slice(1)} medical colleges` : "Medical colleges"} in Pakistan{" "}<br /><span>{all.length} colleges, by province</span></h1>
        <p className="lede">{sector ? <>Every {word} MBBS college on PMDC&apos;s list, with closing merit where published, teaching hospitals and seats.</> : <>Pakistan has <b>{all.length} MBBS colleges</b> on PMDC&apos;s list: <b>{all.filter((c) => c.kind === "public").length} government</b> and <b>{all.filter((c) => c.kind === "private").length} private</b>, with closing merit where published, teaching hospitals and seats.</>}</p>
        <p className="asof">PMDC&apos;s list of recognised colleges, with merit from the 2026-27 lists. Checked 10 December 2026.</p>
      </header>

      <div className="pub-stats">
        {provinces.slice(0, 4).map((p) => <div key={p}><b>{all.filter((c) => c.province === p).length}</b> <span>in {p === "Khyber Pakhtunkhwa" ? "KPK" : p}</span></div>)}
      </div>

      {sector !== "private" && <Top list={topGov} title="Top government colleges by merit" />}
      {sector !== "public" && <Top list={topPriv} title="Top private colleges in Punjab by merit" />}
      <p className="note">The full ranking, with the top 10 in Punjab and in Khyber Pakhtunkhwa and how merit moved since 2025: <a href="/guides/top-medical-colleges-in-pakistan">top medical colleges in Pakistan by merit</a>.</p>

      {!sector && (
        <>
          <h2>How admission works</h2>
          <ul>
            <li>Every college admits on one aggregate: MDCAT {mdcat.weights.mdcat}%, FSc {mdcat.weights.hssc}% and matric {mdcat.weights.ssc}%.</li>
            <li>To apply you need at least {entry.hssc}% in FSc pre-medical and {mdcat.pass.mbbs}% in the MDCAT for MBBS ({mdcat.pass.bds}% for BDS).</li>
            <li>Each province&apos;s admitting university (UHS in Punjab, KMU in Khyber Pakhtunkhwa) fills government seats first, in order of aggregate.</li>
            <li>Private colleges use the same aggregate and fill after them, so government merit closes highest.</li>
          </ul>
          <p className="note">Work out yours with the <a href="/mdcat/aggregate-calculator">aggregate calculator</a>.</p>
        </>
      )}

      <div className="find-row" data-find-box>
        <label htmlFor="find-college">Find a college</label>
        <input id="find-college" type="search" placeholder="Name or city" autoComplete="off" />
        <p data-find-none hidden>No college on PMDC&apos;s list matches that.</p>
      </div>
      {provinces.map((p) => {
        const list = all.filter((c) => c.province === p).sort((a, b) => (a.kind === b.kind ? byMerit(a, b) : a.kind === "public" ? -1 : 1));
        if (!list.length) return null;
        return (
          <Fold key={p} title={p} note={`${list.length} colleges`}>
            {mdcatPage(p) && <p className="note">The MDCAT in {p} is held by {mdcatPage(p)!.body}: <a href={`/mdcat/${mdcatPage(p)!.slug}`}>MDCAT {mdcatPage(p)!.short}, merit and past papers</a>.</p>}
            <p className="note"><a href={`/medical-colleges/${provinceSlug[p]}`}>Medical colleges in {p}: seats, fees and merit</a></p>
            <div className="pub-scroll"><table className="pub-table fit">
              <thead><tr><th>College</th><th className="wide-only">City</th>{!sector && <th className="wide-only">Sector</th>}<th className="n">Closing merit</th></tr></thead>
              <tbody>{list.map((c) => <tr key={c.slug} data-find={`${c.name} ${c.city}`.toLowerCase()}><td><a href={collegePath(c)}>{c.name}</a><small className="phone-only">{c.city}{!sector && `, ${c.kind === "public" ? "government" : "private"}`}</small></td><td className="wide-only">{c.city}</td>{!sector && <td className="wide-only">{c.kind === "public" ? "Government" : "Private"}</td>}<td className="n">{c.merit ? pct(c.merit.now) : <span className="none">Not listed</span>}</td></tr>)}</tbody>
            </table></div>
          </Fold>
        );
      })}

      <script dangerouslySetInnerHTML={{ __html: FIND }} />

      <h2>By city</h2>
      <div className="pub-grid">
        {places.filter((p) => !p.province).map((p) => <a key={p.slug} className="tile" href={`/medical-colleges/${p.slug}`}><b>{p.name}</b></a>)}
      </div>
      <p className="note">
        {sector !== "public" && <><a href="/medical-colleges/government">Government colleges only</a>. </>}
        {sector !== "private" && <><a href="/medical-colleges/private">Private colleges only</a>. </>}
        Merit lists: <a href="/mdcat/merit-list/uhs">UHS</a>, <a href="/mdcat/merit-list/uhs-private">UHS private</a>, <a href="/mdcat/merit-list/kmu">KMU</a>. NUMS colleges: <a href="/nums-mdcat/colleges">list and admission</a>. Fees: <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a> and <a href="/medical-colleges/lowest-fee">lowest fee colleges</a>. Also: <a href="/medical-colleges/girls">girls medical colleges</a>, <a href="/medical-colleges/dental">dental colleges</a>.
      </p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((x) => <details key={x.q} open><summary>{x.q}</summary><p>{x.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld({ "@context": "https://schema.org", "@type": "ItemList", name: `${word ? `${word} ` : ""}medical colleges in Pakistan`, numberOfItems: all.length, itemListElement: all.map((c, i) => ({ "@type": "ListItem", position: i + 1, name: c.name, url: abs(collegePath(c)) })) })} />
    </Shell>
  );
}
