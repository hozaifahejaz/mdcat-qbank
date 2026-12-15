import Shell from "@/components/public/Shell";
import { faqData, ld, merit, meritKmu, meritPrivate } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { lumhs, sindhRange } from "@/lib/merit-sindh";
import { numsLists2026, numsMbbs } from "@/lib/merit-nums";

const meritChecked = { date: "2026-12-06", text: "6 December 2026" };
import "../../landing-new.css";
import "../../public.css";

/* MBBS merit lists across Pakistan in one place: the closing merit range in each province, with links to the full
   tables. Sindh publishes no college-wise closing merit, which the page says plainly. */
const fmt = (n: number) => `${n.toFixed(2)}%`;
const uhsTop = merit.colleges[0]!, uhsLow = merit.colleges.at(-1)!;
const kmuTop = meritKmu.colleges[0]!, kmuLow = meritKmu.colleges.at(-1)!;

export const metadata = pageMeta({
  title: "MBBS Merit List 2026: Closing Merit in Punjab and KPK",
  description: `MBBS closing merit 2026 in public medical colleges: Punjab ${fmt(uhsLow[2])} to ${fmt(uhsTop[2])}, KPK ${fmt(kmuLow[2])} to ${fmt(kmuTop[2])}, with every college and the MDCAT marks needed.`,
  path: "/mdcat/merit-list",
  updated: meritChecked.date,
});

const faqs = [
  { q: "What was the lowest MBBS merit in a government college in 2026?", a: `In Punjab, ${fmt(uhsLow[2])} at ${uhsLow[0]} in the UHS first list, falling to ${fmt(merit.lists[1]!.lowest!)} in the second list. In Khyber Pakhtunkhwa, ${fmt(kmuLow[2])} at ${kmuLow[0]} in KMU round 1.` },
  { q: "Which medical college has the highest merit in Pakistan?", a: `Among the public colleges with published figures, ${kmuTop[0]} (${fmt(kmuTop[2])}) and ${uhsTop[0]} (${fmt(uhsTop[2])}) closed highest in 2026.` },
  { q: "Is the merit the same in every province?", a: "No. Each province admits its own domicile holders on its own MDCAT, so merit in Punjab, Khyber Pakhtunkhwa and Sindh cannot be compared one to one." },
  { q: "What is the closing merit in Sindh?", a: `Sindh fills public seats by district, so merit differs by district rather than by college. In LUMHS's 2026-27 final lists the last student selected scored between ${fmt(sindhRange.low)} and ${fmt(sindhRange.top)} across its ${lumhs.length} districts. The Sindh merit page lists every district.` },
  { q: "When does the MDCAT merit list come out?", a: `About two months after the test. UHS put out its first 2026 MBBS list on ${merit.listed.now}, after a test held in September, and its 2025 list on ${merit.listed.before}. Second and third lists follow at about weekly gaps as seats move.` },
  { q: "What was the MDCAT closing merit in 2025?", a: `In Punjab's public colleges the 2025 first list closed from ${fmt(Math.max(...merit.colleges.filter((c) => c[3] !== null).map((c) => c[3]!)))} at the top college to ${fmt(Math.min(...merit.colleges.filter((c) => c[3] !== null).map((c) => c[3]!)))} at the last. The UHS page sets 2026 and 2025 side by side for every college.` },
  { q: "How is MBBS merit calculated?", a: "Aggregate = 50% MDCAT + 40% FSc + 10% matric, the same for public and private colleges under PMDC's rules for 2026-27." },
];

export default function MeritLists() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Merit lists", href: "/mdcat/merit-list" }];
  const rows = [
    { href: "/mdcat/merit-list/uhs", body: "UHS", region: "Punjab", list: `First list, ${merit.listed.now}`, top: uhsTop[2], low: uhsLow[2], n: merit.colleges.length },
    { href: "/mdcat/merit-list/kmu", body: "KMU", region: "Khyber Pakhtunkhwa", list: `Round 1, ${meritKmu.now.date}`, top: kmuTop[2], low: kmuLow[2], n: meritKmu.colleges.length },
    { href: "/mdcat/merit-list/uhs-private", body: "UHS private", region: "Punjab private", list: `First list, ${meritPrivate.listed}`, top: meritPrivate.colleges[0]![2], low: meritPrivate.colleges.at(-1)![2], n: meritPrivate.colleges.length },
  ];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MBBS merit lists 2026{" "}<br /><span>closing merit in Pakistan&apos;s public colleges</span></h1>
        <p className="lede">Public MBBS seats in Punjab closed at <b>{fmt(uhsLow[2])}</b> and in Khyber Pakhtunkhwa at <b>{fmt(kmuLow[2])}</b> on open merit.</p>
        <p className="asof">From the universities&apos; 2026-27 lists. Checked {meritChecked.text}.</p>
      </header>

      <h2>By province</h2>
      <table className="pub-table tight">
        <thead><tr><th>Province</th><th className="n">Highest</th><th className="n">Lowest</th></tr></thead>
        <tbody>
          {rows.map((r) => <tr key={r.body}><td><a href={r.href}>{r.region} ({r.body})</a><small>{r.n} colleges, {r.list}</small></td><td className="n">{fmt(r.top)}</td><td className="n">{fmt(r.low)}</td></tr>)}
          <tr><td><a href="/mdcat/merit-list/sindh">Sindh (LUMHS)</a><small>{lumhs.length} districts, final list 2026-27; Sindh merit goes by district</small></td><td className="n">{fmt(sindhRange.top)}</td><td className="n">{fmt(sindhRange.low)}</td></tr>
          <tr><td><a href="/nums-mdcat/merit">NUMS colleges</a><small>{numsMbbs.length} colleges, {numsLists2026.at(-1)!.name} list, {numsLists2026.at(-1)!.date}</small></td><td className="n">{fmt(Math.max(...numsMbbs.map((c) => c.closing.at(-1)!)))}</td><td className="n">{fmt(Math.min(...numsMbbs.map((c) => c.closing.at(-1)!)))}</td></tr>
          <tr><td><a href="/mdcat/merit-list/bds">BDS (dental)</a><small>UHS, KMU and NUMS dental colleges</small></td><td className="n"></td><td className="n"></td></tr>
        </tbody>
      </table>
      <p className="note">Open the <a href="/mdcat/merit-list/uhs">UHS merit list</a> the <a href="/mdcat/merit-list/kmu">KMU merit list</a> the <a href="/mdcat/merit-list/uhs-private">UHS private merit list</a> or the <a href="/mdcat/merit-list/sindh">Sindh merit list by district</a> for every college, last year&apos;s figure and the MDCAT marks each one needed. See the <a href="/mdcat/marks-needed">MDCAT marks needed</a> with your own FSc and matric, or read how the test works in <a href="/mdcat/punjab">Punjab</a>, <a href="/mdcat/kpk">KPK</a>, <a href="/mdcat/sindh">Sindh</a> and <a href="/mdcat/balochistan">Balochistan</a>.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
