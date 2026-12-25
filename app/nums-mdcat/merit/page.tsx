import Shell from "@/components/public/Shell";
import { faqData, ld, nums } from "@/lib/public";
import { firstFit, pageMeta } from "@/lib/public-meta";
import { numsFee } from "@/lib/colleges";
import { numsBds, numsFinal2025, numsLists2026, numsMbbs, numsMeritChecked, numsOverseas, numsQimsBalochistan } from "@/lib/merit-nums";
import "../../landing-new.css";
import "../../public.css";

/* NUMS closing merit by college, list by list (data and sources: lib/merit-nums.ts). */
const fmt = (n: number) => n.toFixed(2);
const latest = numsLists2026.at(-1)!;
const last = (c: (typeof numsMbbs)[number]) => c.closing.at(-1)!;
const sorted = [...numsMbbs].sort((a, b) => last(b) - last(a));
const top = sorted[0]!, low = sorted.at(-1)!;
const seats = numsMbbs.reduce((n, c) => n + c.seats, 0);

export const metadata = pageMeta({
  title: "NUMS Merit List 2026-27: Closing Merit by College",
  description: firstFit([
    `NUMS MBBS closing merit 2026-27, ${latest.name} list (${latest.date}): ${fmt(last(low))} at ${low.name} to ${fmt(last(top))} at ${top.name}. Every list, 2025-26 final merit, BDS and overseas seats.`,
    `NUMS MBBS closing merit 2026-27, ${latest.name} list (${latest.date}): ${fmt(last(low))} to ${fmt(last(top))} by college. Every list, 2025-26 final merit, BDS and overseas seats.`,
    `NUMS MBBS closing merit 2026-27, ${latest.name} list (${latest.date}): ${fmt(last(low))} to ${fmt(last(top))} by college, with every earlier list.`,
  ]),
  path: "/nums-mdcat/merit",
  updated: numsMeritChecked.date,
});

const faqs = [
  { q: "What is the NUMS closing merit for 2026-27?", a: `In the ${latest.name} open merit list (${latest.date}) NUMS's colleges closed between ${fmt(last(low))} at ${low.name} and ${fmt(last(top))} at ${top.name}. Each new list closes lower as students move up or leave.` },
  { q: "What was the NUMS closing merit in 2025?", a: `In the ${numsFinal2025.label} the last open merit seat went at between ${fmt(Math.min(...numsMbbs.map((c) => c.final2025)))} and ${fmt(Math.max(...numsMbbs.map((c) => c.final2025)))}. The 2026-27 lists are already above those figures, so final merit this year will probably end higher.` },
  { q: "How many NUMS merit lists are there?", a: `NUMS put out ${numsLists2026.length} open merit lists between ${numsLists2026[0]!.date} and ${latest.date}. In 2025-26 it went to a sixth and final list in late January, so more lists may follow.` },
  { q: "Is NUMS merit higher than UHS?", a: "The figures cannot be compared one to one: NUMS ranks on its own test, while UHS and KMU rank on the provincial MDCAT. NUMS colleges are private colleges run by the armed forces, so their open merit sits between UHS's public and private lists." },
  { q: "What is the NUMS merit for Balochistan domicile seats?", a: `Quetta Institute of Medical Sciences keeps separate seats for Balochistan domicile. In 2026-27 the last candidate added in the ${latest.name} list had ${fmt(numsQimsBalochistan.closing.at(-1)!)}, against ${fmt(numsQimsBalochistan.final2025)} at the end of 2025-26.` },
  { q: "How much do I pay NUMS when selected?", a: `Rs ${numsFee.open.toLocaleString("en-GB")} admission confirmation fee to NUMS within two days of selection on open merit (Rs ${numsFee.foreign.toLocaleString("en-GB")} on foreign seats); the rest of the fee goes to the college.` },
];

export default function NumsMerit() {
  const trail = [{ name: "Home", href: "/" }, { name: "NUMS MDCAT", href: "/nums-mdcat" }, { name: "Merit list", href: "/nums-mdcat/merit" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>NUMS merit list 2026-27{" "}<br /><span>closing merit by college</span></h1>
        <p className="asof">NUMS open merit lists 1 to {numsLists2026.length}, MBBS 2026-27. Checked {numsMeritChecked.text}.</p>
      </header>

      <div className="pub-stats">
        <div><b>{fmt(last(top))}</b> <span>highest, {top.name.replace(" Medical College", "").replace(" Institute of Medical Sciences", "")}</span></div>
        <div><b>{fmt(last(low))}</b> <span>lowest, {latest.name} list</span></div>
        <div><b>{seats}</b> <span>open merit seats</span></div>
        <div><b>{nums.mcqs}</b> <span>MCQs in the NUMS test</span></div>
      </div>

      <h2>MBBS closing merit, list by list</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>College</th>{numsLists2026.map((l) => <th key={l.name} className="n">{l.name}<small>{l.date.replace(" 2026", "")}</small></th>)}<th className="n">2025-26 final</th></tr></thead>
        <tbody>
          {sorted.map((c) => (
            <tr key={c.name}><td>{c.name}<small>{c.city}, {c.seats} seats</small></td>{c.closing.map((v, i) => <td key={i} className="n">{i === c.closing.length - 1 ? <b>{fmt(v)}</b> : fmt(v)}</td>)}<td className="n">{fmt(c.final2025)}</td></tr>
          ))}
        </tbody>
      </table></div>
      <p className="note">Closing merit is the aggregate of the last candidate on the college&apos;s open merit list. Quetta&apos;s seats here are its rest-of-country seats. 2025-26: NUMS {numsFinal2025.label}. Army Medical College is NUMS&apos;s own college and has no separate list here.</p>

      <h2>Quetta, Balochistan domicile seats</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>List</th><th className="n">Lowest added</th></tr></thead>
        <tbody>{numsLists2026.map((l, i) => <tr key={l.name}><td>{l.name} list<small>{l.date}</small></td><td className="n">{fmt(numsQimsBalochistan.closing[i]!)}</td></tr>)}</tbody>
      </table></div>

      <h2>Overseas and foreign seats</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>College</th><th className="n">1st list<small>7 Dec</small></th><th className="n">2nd list<small>11 Dec</small></th></tr></thead>
        <tbody>{numsOverseas.map(([n, a, b]) => <tr key={n}><td>{n}</td><td className="n">{fmt(a)}</td><td className="n">{b === null ? "" : fmt(b)}</td></tr>)}</tbody>
      </table></div>

      <h2>BDS</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>Dental college</th><th className="n">Closing merit</th></tr></thead>
        <tbody>{numsBds.colleges.map(([n, v]) => <tr key={n}><td>{n}</td><td className="n">{fmt(v)}</td></tr>)}</tbody>
      </table></div>
      <p className="note">{numsBds.label}. No 2026-27 BDS list yet.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">The colleges: <a href="/nums-mdcat/colleges">NUMS colleges and fees</a>. The test: <a href="/nums-mdcat/paper-pattern">NUMS paper pattern</a> and <a href="/nums-mdcat/past-papers">NUMS past papers</a>. Other provinces: <a href="/mdcat/merit-list">all merit lists</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
