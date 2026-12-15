import Shell from "@/components/public/Shell";
import { faqData, ld, mdcat, mdcatNeeded, merit, meritKmu } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { bdsMerit, bdsUhs } from "@/lib/college-admission";
import { numsBds } from "@/lib/merit-nums";
import "../../../landing-new.css";
import "../../../public.css";

/* BDS (dentistry) closing merit in one place: Punjab's public dental colleges from the UHS BDS list (lib/college-admission.ts),
   Khyber Pakhtunkhwa's from KMU (lib/public.ts meritKmu.bds) and the NUMS dental colleges (lib/merit-nums.ts). Sindh
   fills BDS seats by district like MBBS, so it has no college-wise figure. */
const fmt = (n: number) => n.toFixed(2);
const kmu = [...meritKmu.bds].sort((a, b) => b[2] - a[2]);
const uhsLowMbbs = merit.colleges.at(-1)!;
const kmuLowMbbs = meritKmu.colleges.at(-1)!;
const all = [...bdsMerit.map((x) => x[2]), ...kmu.map((x) => x[2]), ...numsBds.colleges.map((x) => x[1])];
const top = Math.max(...all), low = Math.min(...all);

export const metadata = pageMeta({
  title: "BDS Merit List 2026: Closing Merit of Dental Colleges",
  description: `BDS closing merit in Pakistan's public dental colleges: Punjab (UHS), KPK (KMU) and NUMS, from ${fmt(low)} to ${fmt(top)}. Why BDS now closes as high as MBBS, and the MDCAT marks each college needed.`,
  path: "/mdcat/merit-list/bds",
  updated: "2026-12-15",
});

const faqs = [
  { q: "What is the closing merit for BDS in Punjab?", a: `In the ${bdsUhs.label} (session 2025-26, ${bdsUhs.seats} open merit seats) Punjab's four public dental colleges closed between ${fmt(bdsMerit.at(-1)![2])} at ${bdsMerit.at(-1)![0]} and ${fmt(bdsMerit[0]![2])} at ${bdsMerit[0]![0]}. The 2026-27 BDS list comes after the MBBS lists.` },
  { q: "Is BDS merit lower than MBBS?", a: `Not any more in public colleges. Punjab's BDS list closed at ${fmt(bdsMerit.at(-1)![2])}, above the last public MBBS college in the same session. With so few dental seats, a public BDS seat is about as hard to get as a public MBBS seat. In KPK, BDS closed between ${fmt(kmu.at(-1)![2])} and ${fmt(kmu[0]![2])} against ${fmt(kmuLowMbbs[2])} for the last MBBS college.` },
  { q: "What is the minimum MDCAT score for BDS?", a: `${mdcat.pass.bds}% (${Math.ceil((mdcat.mcqs * mdcat.pass.bds) / 100)} out of ${mdcat.mcqs}) under PMDC's rules, against ${mdcat.pass.mbbs}% for MBBS. That makes you eligible; a public seat needs far more because seats go by aggregate.` },
  { q: "How many MDCAT marks do I need for BDS?", a: `With 90% in FSc and 95% in matric, about ${mdcatNeeded(bdsMerit.at(-1)![2], 90, 95)} out of ${mdcat.mcqs} reached the lowest public dental college in Punjab, and ${mdcatNeeded(bdsMerit[0]![2], 90, 95)} reached de'Montmorency.` },
  { q: "What about BDS merit in Sindh?", a: "Sindh's public universities fill BDS seats by district quota, as they do for MBBS, so there is no single closing merit per dental college. The district lists come with the MBBS lists of DUHS, JSMU, LUMHS and SMBBMU." },
  { q: "Do private dental colleges have a merit list?", a: "Yes. In Punjab, UHS admits to private BDS seats through privatebds.uhs.edu.pk, which opens after the MBBS lists (18 December 2026 to 1 January 2027 this session). Private BDS closes much lower than public BDS." },
];

export default function BdsMerit() {
  const trail = [{ name: "Home", href: "/" }, { name: "Merit lists", href: "/mdcat/merit-list" }, { name: "BDS", href: "/mdcat/merit-list/bds" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>BDS merit list{" "}<br /><span>closing merit of public dental colleges</span></h1>
        <p className="asof">UHS, KMU and NUMS lists. Checked 15 December 2026.</p>
      </header>

      <div className="pub-stats">
        <div><b>{fmt(top)}</b> <span>highest dental college</span></div>
        <div><b>{fmt(low)}</b> <span>lowest dental college</span></div>
        <div><b>{fmt(uhsLowMbbs[2])}</b> <span>last public MBBS college, Punjab 2026</span></div>
        <div><b>{mdcat.pass.bds}%</b> <span>MDCAT pass mark for BDS</span></div>
      </div>

      <h2>Punjab (UHS)</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>Dental college</th><th className="n">Closing merit</th><th className="n">MDCAT at 90% / 95%</th></tr></thead>
        <tbody>{bdsMerit.map(([n, c, v]) => <tr key={n}><td>{n}<small>{c}</small></td><td className="n">{fmt(v)}</td><td className="n">{mdcatNeeded(v, 90, 95)}</td></tr>)}</tbody>
      </table></div>
      <p className="note">{bdsUhs.label}, session 2025-26, {bdsUhs.seats} open merit seats. &quot;MDCAT at 90% / 95%&quot; is the score out of {mdcat.mcqs} that reached it with 90% in FSc and 95% in matric.</p>

      <h2>Khyber Pakhtunkhwa (KMU)</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>Dental college</th><th className="n">Closing merit</th><th className="n">MDCAT at 90% / 95%</th></tr></thead>
        <tbody>{kmu.map(([n, c, v]) => <tr key={n}><td>{n}<small>{c}</small></td><td className="n">{fmt(v)}</td><td className="n">{mdcatNeeded(v, 90, 95)}</td></tr>)}</tbody>
      </table></div>
      <p className="note">KMU {meritKmu.now.round}, session {meritKmu.now.session}, {meritKmu.now.date}. The dental sections sit inside the medical college of the same town.</p>

      {numsBds.colleges.length > 0 && <>
        <h2>NUMS dental colleges</h2>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th>Dental college</th><th className="n">Closing merit</th></tr></thead>
          <tbody>{numsBds.colleges.map(([n, v]) => <tr key={n}><td>{n}</td><td className="n">{fmt(v)}</td></tr>)}</tbody>
        </table></div>
        <p className="note">{numsBds.label}. NUMS counts its own test in the aggregate, so its figures are not comparable with UHS or KMU.</p>
      </>}

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">MBBS lists: <a href="/mdcat/merit-list">all merit lists</a>. All dental colleges: <a href="/medical-colleges/dental">dental colleges in Pakistan</a>. The degree itself: <a href="/guides/bds-in-pakistan">BDS in Pakistan</a>. Your own numbers: <a href="/mdcat/college-predictor">which college can I get</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
