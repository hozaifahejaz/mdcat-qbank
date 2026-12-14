import Shell from "@/components/public/Shell";
import { faqData, ld, mdcat, mdcatNeeded } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { lumhs, sindhChecked, sindhRange } from "@/lib/merit-sindh";
import "../../../landing-new.css";
import "../../../public.css";

/* Sindh MBBS merit by district (data and sources: lib/merit-sindh.ts). */
const unis: [string, string, string][] = [
  ["DUHS, Karachi", "Dow Medical College, Dow International Medical College; BDS at Dow Dental College and DIKIOHS", "238 open merit (Karachi) of 350 MBBS seats at Dow Medical College"],
  ["JSMU, Karachi", "Sindh Medical College; BDS at Sindh Institute of Oral Health Sciences", "232 open merit (Karachi) and 46 interior Sindh of 350"],
  ["LUMHS, Jamshoro", "LUMHS's own MBBS, Bilawal Medical College and LIMHS Thatta", "294 district seats over 13 districts"],
  ["SMBBMU, Larkana", "Chandka Medical College, Ghulam Muhammad Mahar Medical College Sukkur; Bibi Aseefa Dental College", "183 and 93 district merit seats"],
  ["PUMHSW, Nawabshah", "Peoples University of Medical and Health Sciences for Women (MBBS for women)", "183 general merit seats over 23 districts"],
];

const fmt = (n: number) => n.toFixed(2);

export const metadata = pageMeta({
  title: "Sindh MBBS Merit List 2026-27: Closing Merit by District",
  description: `Sindh MBBS closing merit 2026-27 by district: LUMHS's ${lumhs.length} districts closed between ${fmt(sindhRange.low)} and ${fmt(sindhRange.top)}. How district quota works at DUHS, JSMU, LUMHS, SMBBMU and PUMHSW.`,
  path: "/mdcat/merit-list/sindh",
  updated: sindhChecked.date,
});

const faqs = [
  { q: "What is the closing merit for MBBS in Sindh?", a: `Sindh has no single closing merit: public seats are split by district. In LUMHS's 2026-27 final lists the last student selected scored between ${fmt(sindhRange.low)} (Tando Allahyar) and ${fmt(sindhRange.top)} (Tharparkar) across its ${lumhs.length} districts.` },
  { q: "Why is there no college-wise merit in Sindh?", a: "Sindh's public universities give each district a fixed number of seats, and you compete only with students of your own district domicile. Karachi's seats at DUHS and JSMU are open merit for Karachi domicile holders. So the cut-off differs by district, not by college." },
  { q: "How is the Sindh MBBS aggregate worked out?", a: `The same way as elsewhere: matric or O level 10%, FSc or A level 40% and MDCAT ${mdcat.weights.mdcat}%. The LUMHS lists show these three parts and their total for every candidate.` },
  { q: "How many MDCAT marks did I need in Sindh?", a: `With 85% in both FSc and matric, about ${mdcatNeeded(sindhRange.low, 85, 85)} out of ${mdcat.mcqs} reached the lowest LUMHS district in 2026-27 and ${mdcatNeeded(sindhRange.top, 85, 85)} the highest.` },
  { q: "Did Sindh merit go up in 2026-27?", a: "Yes, in the districts we can compare. Hyderabad rose from 85.71 to 87.72, Mirpurkhas from 86.30 to 88.90 and Matiari from 85.59 to 87.37 between the 2025-26 and 2026-27 final lists." },
];

export default function SindhMerit() {
  const trail = [{ name: "Home", href: "/" }, { name: "Merit lists", href: "/mdcat/merit-list" }, { name: "Sindh", href: "/mdcat/merit-list/sindh" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>Sindh MBBS merit list 2026-27{" "}<br /><span>closing merit by district</span></h1>
        <p className="lede">Sindh fills its public MBBS seats <b>district by district</b>. In LUMHS&apos;s final lists the last seat went at between <b>{fmt(sindhRange.low)}</b> and <b>{fmt(sindhRange.top)}</b>.</p>
        <p className="asof">LUMHS final merit lists, MBBS 2026-27. Checked {sindhChecked.text}.</p>
      </header>

      <div className="pub-stats">
        <div><b>{fmt(sindhRange.top)}</b> <span>highest district, Tharparkar</span></div>
        <div><b>{fmt(sindhRange.low)}</b> <span>lowest district, Tando Allahyar</span></div>
        <div><b>{sindhRange.seats}</b> <span>LUMHS district seats</span></div>
        <div><b>{mdcat.weights.mdcat}%</b> <span>MDCAT share of the aggregate</span></div>
      </div>

      <h2>LUMHS closing merit by district</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>District</th><th className="n">Seats</th><th className="n">2026-27</th><th className="n">MDCAT at 85%</th></tr></thead>
        <tbody>
          {lumhs.map(([d, seats, now, before]) => (
            <tr key={d}><td>{d}</td><td className="n">{seats}</td><td className="n">{fmt(now)}{before !== null && <small>2025-26: {fmt(before)}</small>}</td><td className="n">{mdcatNeeded(now, 85, 85)}</td></tr>
          ))}
        </tbody>
      </table></div>
      <p className="note">Closing merit is the total score of the last student within the district&apos;s seats on LUMHS&apos;s final list. &quot;MDCAT at 85%&quot; is the score out of {mdcat.mcqs} that reached it with 85% in both FSc and matric. The 2025-26 figure is shown under a district where we checked that year&apos;s list.</p>

      <h2>Which university admits where</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>University and colleges</th><th>Merit seats</th></tr></thead>
        <tbody>{unis.map(([u, c, s]) => <tr key={u}><td>{u}<small>{c}</small></td><td>{s}</td></tr>)}</tbody>
      </table></div>
      <p className="note">From the Sindh MBBS and BDS prospectus 2025-26. Each university also has reserved seats (underdeveloped areas, overseas, foreign students, disability, other provinces) that are not counted here.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">How the test works in the province: <a href="/mdcat/sindh">MDCAT in Sindh</a>. Other provinces: <a href="/mdcat/merit-list">all merit lists</a>. Your own numbers: <a href="/mdcat/marks-needed">marks needed calculator</a> and <a href="/mdcat/aggregate-calculator">aggregate calculator</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
