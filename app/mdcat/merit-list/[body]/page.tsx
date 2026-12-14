import { notFound } from "next/navigation";
import { collegeHref } from "@/lib/college-pages";
import Shell from "@/components/public/Shell";
import { faqData, ld, mdcat, mdcatNeeded, merit, meritKmu } from "@/lib/public";
import { applyBy, bdsMerit, bdsUhs } from "@/lib/college-admission";
import { pageMeta } from "@/lib/public-meta";

const meritChecked = { date: "2026-12-06", text: "6 December 2026" };
import "../../../landing-new.css";
import "../../../public.css";

/* The closing merit of one admitting university's public medical colleges: this year's figure beside last year's, the
   MDCAT score each college would have needed, and reserved seats or BDS where published. Answers "UHS merit list
   2026" and "KMU closing merit" searches, which peak from November to January. */
export const dynamicParams = false;
export const generateStaticParams = () => [{ body: "uhs" }, { body: "kmu" }];

type Row = { name: string; city: string; now: number; before: number | null };
const fmt = (n: number) => `${n.toFixed(2)}%`;
const change = (r: Row) => (r.before === null ? "" : `${r.now >= r.before ? "+" : "−"}${Math.abs(r.now - r.before).toFixed(2)}`);
const profiles = [[90, 95], [95, 98]] as const;

const bodies = {
  uhs: {
    name: "UHS", region: "Punjab", calc: "/mdcat/aggregate-calculator/uhs", place: "/medical-colleges/lahore", placeName: "Lahore",
    title: "UHS Merit List 2026: MBBS and BDS Closing Merit by College",
    nowLabel: "2026", beforeLabel: "2025",
    source: `UHS first selection list for MBBS on open merit, ${merit.listed.now}, beside the first list of ${merit.listed.before}.`,
    rows: merit.colleges.map(([name, city, now, before]) => ({ name, city, now, before })) as Row[],
  },
  kmu: {
    name: "KMU", region: "Khyber Pakhtunkhwa", calc: "/mdcat/aggregate-calculator/kmu", place: "/medical-colleges/peshawar", placeName: "Peshawar",
    title: `KMU Merit List ${meritKmu.now.session}: Closing Merit for MBBS and BDS`,
    nowLabel: meritKmu.now.session, beforeLabel: meritKmu.session,
    source: `KMU ${meritKmu.now.round} closing aggregates for MBBS on open merit, ${meritKmu.now.date}, beside the final round of ${meritKmu.session}.`,
    rows: meritKmu.colleges.map(([name, city, now, before]) => ({ name, city, now, before })) as Row[],
  },
};
type Body = keyof typeof bodies;

function faqsFor(key: Body) {
  const b = bodies[key];
  const top = b.rows[0]!, low = b.rows.at(-1)!;
  const [f, m] = profiles[0];
  const list = [
    { q: `What is the ${b.name} closing merit for MBBS?`, a: `In the ${b.nowLabel} list, MBBS on open merit closed between ${fmt(low.now)} at ${low.name} and ${fmt(top.now)} at ${top.name}.` },
    { q: `Which college has the highest merit in ${b.region}?`, a: `${top.name}, ${top.city}, at ${fmt(top.now)}.${top.before !== null ? ` It closed at ${fmt(top.before)} the year before.` : ""}` },
    { q: "How many MDCAT marks do I need for a government medical college?", a: `With ${f}% in FSc and ${m}% in matric, you needed about ${mdcatNeeded(low.now, f, m)} out of ${mdcat.mcqs} for ${low.name} and ${Math.min(mdcatNeeded(top.now, f, m), 999)} for ${top.name} in ${b.nowLabel}. Lower FSc or matric marks raise the MDCAT score needed.` },
    { q: "What is closing merit?", a: "The aggregate of the last student admitted to a college. Aggregate = 50% MDCAT + 40% FSc + 10% matric, so it is the merit you had to beat for a seat." },
    { q: "Will the merit go down in later lists?", a: "Usually a little. As students move up to better colleges or leave, seats open and later lists admit students with slightly lower aggregates." },
  ];
  if (key === "uhs") list.push(
    { q: "When were the UHS 2026 selection lists released?", a: merit.lists.map((l) => `${l.name} list on ${l.date}${l.lowest ? `, lowest open merit ${fmt(l.lowest)}` : ""}.`).join(" ") },
    { q: "What is the UHS closing merit for BDS?", a: `In the ${bdsUhs.label} (session 2025-26, ${bdsUhs.seats} open merit seats), BDS closed between ${fmt(bdsMerit.at(-1)![2])} at ${bdsMerit.at(-1)![0]} and ${fmt(bdsMerit[0]![2])} at ${bdsMerit[0]![0]}: higher than the last MBBS colleges.` },
    { q: "Where do I apply for UHS MBBS and BDS admission?", a: `Government colleges: ${applyBy.UHS.portal} for MBBS and ${applyBy.UHS.bds} for BDS (form fee ${applyBy.UHS.fee}). Private colleges: ${applyBy["UHS private"].portal} and ${applyBy["UHS private"].bds}. One form covers every college; you rank them.` },
    { q: "What was the closing merit for reserved seats?", a: `In the 2026 first list: ${merit.reserved.map(([n, v]) => `${n.toLowerCase()} ${fmt(v)}`).join(", ")}.`.replace("overseas pakistanis", "overseas Pakistanis") },
  );
  if (key === "kmu") list.push(
    { q: "What is the KMU closing merit for BDS?", a: `In ${meritKmu.now.round} of ${meritKmu.now.session}, BDS on open merit closed between ${fmt(Math.min(...meritKmu.bds.map((r) => r[2])))} and ${fmt(Math.max(...meritKmu.bds.map((r) => r[2])))}.` },
  );
  return list;
}

export async function generateMetadata({ params }: { params: Promise<{ body: string }> }) {
  const key = (await params).body as Body;
  const b = bodies[key];
  if (!b) return {};
  const top = b.rows[0]!, low = b.rows.at(-1)!;
  return pageMeta({
    title: b.title,
    description: `${b.name} MBBS closing merit ${b.nowLabel}, ${fmt(low.now)} to ${fmt(top.now)}, for every public college in ${b.region}, with last year's merit and the MDCAT marks each needed.`,
    path: `/mdcat/merit-list/${key}`,
    updated: meritChecked.date,
  });
}

export default async function MeritList({ params }: { params: Promise<{ body: string }> }) {
  const key = (await params).body as Body;
  const b = bodies[key];
  if (!b) notFound();
  const faqs = faqsFor(key);
  const top = b.rows[0]!, low = b.rows.at(-1)!;
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Merit lists", href: "/mdcat/merit-list" }, { name: b.name, href: `/mdcat/merit-list/${key}` }];
  const need = (agg: number, f: number, m: number) => { const n = mdcatNeeded(agg, f, m); return n > mdcat.mcqs ? "Out of reach" : String(n); };
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>{b.name} merit list {b.nowLabel}{" "}<br /><span>closing merit of every public college</span></h1>
        <p className="lede">
          MBBS on open merit in {b.region} closed between <b>{fmt(low.now)}</b> and <b>{fmt(top.now)}</b> ({top.name}).
        </p>
        <p className="asof">{b.source} Checked {meritChecked.text}.</p>
      </header>

      <div className="pub-stats">
        <div><b>{fmt(top.now)}</b> <span>highest, {top.name.split(" ").slice(0, 2).join(" ")}</span></div>
        <div><b>{fmt(low.now)}</b> <span>lowest public college</span></div>
        <div><b>{b.rows.length}</b> <span>public MBBS colleges</span></div>
        {key === "uhs"
          ? <div><b>{merit.seats.toLocaleString("en-GB")}</b> <span>open merit seats</span></div>
          : <div><b>{meritKmu.bds.length}</b> <span>public BDS colleges</span></div>}
      </div>

      <h2>Closing merit by college</h2>
      <table className="pub-table tight">
        <thead><tr><th>College</th><th className="n">{b.nowLabel}</th><th className="n">{b.beforeLabel}</th></tr></thead>
        <tbody>
          {b.rows.map((r) => (
            <tr key={r.name}><td>{collegeHref(r.name) ? <a href={collegeHref(r.name)}>{r.name}</a> : r.name}<small>{r.city}</small></td><td className="n">{fmt(r.now)}{r.before !== null && <small>{change(r)}</small>}</td><td className="n">{r.before === null ? "" : fmt(r.before)}</td></tr>
          ))}
        </tbody>
      </table>
      <p className="note">{key === "uhs"
        ? "A blank means the college was not on last year's list. Later lists close a little lower as seats move."
        : `A blank means last year's figure is not confirmed. The ${meritKmu.now.session} figures are from round 1; later rounds close a little lower.`}</p>

      <h2>MDCAT marks you would have needed</h2>
      <p>The MDCAT score out of {mdcat.mcqs} that reaches each college&apos;s {b.nowLabel} closing merit, for two sets of FSc and matric marks.</p>
      <table className="pub-table tight">
        <thead><tr><th>College</th>{profiles.map(([f, m]) => <th key={f} className="n">FSc {f}%<small>matric {m}%</small></th>)}</tr></thead>
        <tbody>
          {b.rows.map((r) => <tr key={r.name}><td>{collegeHref(r.name) ? <a href={collegeHref(r.name)}>{r.name}</a> : r.name}</td>{profiles.map(([f, m]) => <td key={f} className="n">{need(r.now, f, m)}</td>)}</tr>)}
        </tbody>
      </table>
      <p className="note">Put in your own marks in the <a href={b.calc}>{b.name} aggregate calculator</a>. Next year&apos;s merit will differ, so aim a little above these.</p>

      {key === "uhs" && (
        <div className="pub-cols">
          <div>
            <h2>Selection lists 2026</h2>
            <table className="pub-table">
              <thead><tr><th>List</th><th className="n">Lowest open merit</th></tr></thead>
              <tbody>{merit.lists.map((l) => <tr key={l.name}><td>{l.name}<small>{l.date}</small></td><td className="n">{l.lowest === null ? "Not published" : fmt(l.lowest)}</td></tr>)}</tbody>
            </table>
          </div>
          <div>
            <h2>Reserved seats</h2>
            <table className="pub-table">
              <thead><tr><th>Seats for</th><th className="n">Closing merit</th></tr></thead>
              <tbody>{merit.reserved.map(([n, v]) => <tr key={n}><td>{n}</td><td className="n">{fmt(v)}</td></tr>)}</tbody>
            </table>
          </div>
        </div>
      )}

      {key === "uhs" && (
        <>
          <h2>BDS closing merit</h2>
          <table className="pub-table">
            <thead><tr><th>Dental college</th><th className="n">2025-26</th></tr></thead>
            <tbody>{bdsMerit.map(([n, c, v]) => <tr key={n}><td>{n}<small>{c}</small></td><td className="n">{fmt(v)}</td></tr>)}</tbody>
          </table>
          <p className="note">BDS on open merit, {bdsUhs.label}, {bdsUhs.seats} seats in Punjab&apos;s four public dental colleges. More in the <a href="/guides/bds-in-pakistan">BDS guide</a>.</p>
        </>
      )}

      {key === "kmu" && (
        <>
          <h2>BDS closing merit</h2>
          <table className="pub-table">
            <thead><tr><th>College</th><th className="n">{meritKmu.now.session}</th></tr></thead>
            <tbody>{[...meritKmu.bds].sort((x, y) => y[2] - x[2]).map(([n, c, v]) => <tr key={n}><td>{n}<small>{c}</small></td><td className="n">{fmt(v)}</td></tr>)}</tbody>
          </table>
          <p className="note">BDS on open merit, KMU {meritKmu.now.round}, {meritKmu.now.date}.</p>
        </>
      )}

      <p className="note">Each university posts the official lists on its own site; check yours there before you rely on a number. See the <a href={b.place}>medical colleges in {b.placeName}</a>, the <a href="/mdcat/merit-list">merit in other provinces</a> or start with the <a href="/mdcat/mock-test">free MDCAT mock test</a>.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
