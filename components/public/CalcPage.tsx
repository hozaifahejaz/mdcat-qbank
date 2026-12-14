import { Fragment } from "react";
import { collegeHref } from "@/lib/college-pages";
import Aggregate from "@/components/public/Aggregate";
import { ToolHead, ToolHero } from "@/components/public/Drawn";
import { abs, checkedText, faqData, ld, mdcat, merit, meritKmu, universities } from "@/lib/public";
import { site } from "@/lib/site";

const w = mdcat.weights;
type Uni = (typeof universities)[number];

/* The body of every aggregate calculator page: the general one (uni undefined) and one per university. A row of tabs
   switches between them, then the calculator, then the sum worked through as three parts, then a few questions. */
/* The head of a calculator page, kept apart so the page frame can place it in its top band. */
export function CalcHero({ uni }: { uni?: Uni }) {
  const test = uni?.test ?? "MDCAT";
  return (
    <div className="tl">
      <ToolHero kicker={uni ? `${uni.region} · MBBS and BDS` : "MBBS and BDS · all provinces"}
        title={uni ? `${uni.name} aggregate` : "MDCAT aggregate"} accent={`calculator ${site.season}`} left="calculator" right="target"
        sub={<><b>{test} {w.mdcat}%</b>, FSc {w.hssc}% and matric {w.ssc}%. Enter your marks; nothing leaves your device.</>} />
    </div>
  );
}
CalcHero.pageHead = true;

export default function CalcPage({ uni, faqs }: { uni?: Uni; faqs: { q: string; a: string }[] }) {
  const test = uni?.test ?? "MDCAT";
  const total = uni?.total ?? mdcat.mcqs;
  const eg = total === 180 ? 162 : 120;
  const parts = [
    { label: test, got: `${eg} / ${total}`, weight: w.mdcat, v: (eg / total) * w.mdcat },
    { label: "FSc", got: "1,080 / 1,200", weight: w.hssc, v: (1080 / 1200) * w.hssc },
    { label: "Matric", got: "1,100 / 1,200", weight: w.ssc, v: (1100 / 1200) * w.ssc },
  ];
  const sum = parts.reduce((n, p) => n + p.v, 0);
  const path = uni ? `/mdcat/aggregate-calculator/${uni.slug}` : "/mdcat/aggregate-calculator";
  return (
    <div className="tl">
      <nav className="tl-tabs" aria-label="Calculator for">
        <a href="/mdcat/aggregate-calculator" aria-current={uni ? undefined : "page"}>All</a>
        {universities.map((u) => <a key={u.slug} href={`/mdcat/aggregate-calculator/${u.slug}`} aria-current={u.slug === uni?.slug ? "page" : undefined}>{u.name}</a>)}
      </nav>

      <Aggregate weights={w} mdcatTotal={total} test={test} />

      <section className="tl-sec">
        <ToolHead title={`The ${test} aggregate formula`} sub={`Aggregate = (${test} marks ÷ ${total} × ${w.mdcat}) + (FSc marks ÷ FSc total × ${w.hssc}) + (matric marks ÷ matric total × ${w.ssc}). A worked example:`} />
        <div className="tl-sum">
          {parts.map((p, i) => (
            <Fragment key={p.label}>
              {i > 0 && <i>+</i>}
              <div className="x3-card"><small>{p.label} × {p.weight}%</small><b>{p.v.toFixed(2)}</b> <span>{p.got}</span></div>
            </Fragment>
          ))}
          <i>=</i>
          <div className="x3-card total"><small>Aggregate</small><b>{sum.toFixed(2)}%</b> <span>your merit</span></div>
        </div>
        <p className="tl-note">One more correct answer in the {test} adds about {(w.mdcat / total).toFixed(2)} to your aggregate. <a href="/mdcat/mock-test">Try the free mock test</a>.</p>
      </section>

      {(!uni || uni.slug === "uhs") && (
        <section className="tl-sec" id="closing-merit">
          <ToolHead title="Closing merit" sub={`The aggregate of the last student admitted to MBBS on open merit, UHS first list, ${merit.listed.now}.`} />
          <div>
            <table className="pub-table tl-merit">
              <thead><tr><th>College</th><th className="n">2026</th><th className="n">2025</th></tr></thead>
              <tbody>
                {merit.colleges.map(([name, city, now, before]) => (
                  <tr key={name}><td>{collegeHref(name) ? <a href={collegeHref(name)}>{name}</a> : name}<small>{city}</small></td><td className="n">{now.toFixed(2)}%</td><td className="n">{before === null ? "" : `${before.toFixed(2)}%`}</td></tr>
                ))}
              </tbody>
            </table>
          </div>
          <p className="tl-note">{merit.seats.toLocaleString("en-GB")} open merit seats in {merit.colleges.length} public colleges in Punjab. The 2025 column is the first list of {merit.listed.before}. Later lists close a little lower. <a href="/mdcat/merit-list/uhs">UHS merit list in full</a>.</p>
        </section>
      )}

      {uni?.slug === "kmu" && (
        <section className="tl-sec" id="closing-merit">
          <ToolHead title="Closing merit" sub={`The aggregate of the last student admitted to MBBS on open merit, KMU ${meritKmu.now.round} of ${meritKmu.now.session} and the final round of ${meritKmu.session}.`} />
          <table className="pub-table tl-merit">
            <thead><tr><th>College</th><th className="n">{meritKmu.now.session}</th><th className="n">{meritKmu.session}</th></tr></thead>
            <tbody>
              {meritKmu.colleges.map(([name, city, now, before]) => <tr key={name}><td>{collegeHref(name) ? <a href={collegeHref(name)}>{name}</a> : name}<small>{city}</small></td><td className="n">{now.toFixed(2)}%</td><td className="n">{before === null ? "" : `${before.toFixed(2)}%`}</td></tr>)}
            </tbody>
          </table>
          <p className="tl-note">Public colleges in Khyber Pakhtunkhwa. Later rounds close a little lower. <a href="/mdcat/merit-list/kmu">KMU merit list, BDS too</a>.</p>
        </section>
      )}
      {uni?.slug === "sindh" && (
        <p className="tl-note">Sindh&apos;s universities publish merit lists by candidate, not a closing merit for each college, so there is no table here. <a href="/medical-colleges/karachi">Medical colleges in Karachi</a>.</p>
      )}

      <section className="tl-sec">
        <ToolHead title="Questions" />
        <div className="pub-faq">
          {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
        </div>
        <p className="tl-note">Weights from PMDC&apos;s admission rules for 2026-27, checked {checkedText}. {uni ? uni.name : "Each university"} publishes its own policy each year; confirm before you rely on a number.</p>
      </section>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld({
        "@context": "https://schema.org",
        "@type": "WebApplication",
        name: `${uni ? uni.name : "MDCAT"} aggregate calculator`,
        url: abs(path),
        applicationCategory: "EducationalApplication",
        operatingSystem: "Any",
        offers: { "@type": "Offer", price: "0", priceCurrency: "PKR" },
        publisher: { "@type": "Organization", name: site.name, url: site.url },
      })} />
    </div>
  );
}
