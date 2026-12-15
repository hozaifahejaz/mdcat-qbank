import Shell from "@/components/public/Shell";
import { faqData, ld, mdcat } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { bdsMerit, bdsUhs } from "@/lib/college-admission";
import { dentalChecked, dentalColleges, dentalSource } from "@/lib/dental-colleges";
import { meritKmu } from "@/lib/public";
import "../../landing-new.css";
import "../../public.css";

/* Every dental (BDS) college on PMDC's list (lib/dental-colleges.ts), by province, public first. */
const order = ["Punjab", "Sindh", "Khyber Pakhtunkhwa", "Islamabad", "Balochistan"];
const pub = dentalColleges.filter((d) => d[3] === "public"), priv = dentalColleges.filter((d) => d[3] === "private");
const byProvince = (list: typeof dentalColleges) => order.map((p) => ({ p, list: list.filter((d) => d[2] === p) })).filter((x) => x.list.length);
const merit = new Map<string, number>([...bdsMerit.map(([n, , v]) => [n, v] as [string, number]), ...meritKmu.bds.map(([n, , v]) => [n, v] as [string, number])]);
const meritFor = (name: string) => [...merit.entries()].find(([n]) => name.includes(n.replace("Dental Section", "").replace(/^Dental Institute, /, "").trim()) || n.includes(name))?.[1];

export const metadata = pageMeta({
  title: `Dental Colleges in Pakistan: All ${dentalColleges.length} BDS Colleges`,
  description: `All ${dentalColleges.length} dental colleges on PMDC's list: ${pub.length} public and ${priv.length} private, by province and city, with BDS closing merit where published and how admission works.`,
  path: "/medical-colleges/dental",
  updated: dentalChecked.date,
});

const faqs = [
  { q: "How many dental colleges are there in Pakistan?", a: `PMDC's list of recognised institutes (final list of 7 November 2025) has ${dentalColleges.length} dental colleges and dental sections: ${pub.length} public and ${priv.length} private. Many are dental sections inside a medical college.` },
  { q: "Which is the best government dental college in Pakistan?", a: `By merit, the hardest to get into in 2025-26 was de'Montmorency College of Dentistry, Lahore (${bdsMerit[0]![2].toFixed(2)}% in the ${bdsUhs.label}). Khyber College of Dentistry, Peshawar, and Dow Dental College, Karachi, are the other old public schools.` },
  { q: "Do I need MDCAT for BDS?", a: `Yes. BDS admission needs the same MDCAT as MBBS, with a lower pass mark: ${mdcat.pass.bds}% against ${mdcat.pass.mbbs}%. Seats then go by aggregate, so public BDS seats need a high score.` },
  { q: "How long is BDS in Pakistan?", a: "Four years of study and a one-year house job, after which you register with PMDC as a dental surgeon." },
  { q: "How do I apply to a dental college?", a: "Through the same university that admits to MBBS in your province: UHS in Punjab (public-bds.uhs.edu.pk and privatebds.uhs.edu.pk), KMU in KPK, the Sindh public universities in Sindh, and NUMS for its own colleges. Private colleges outside these systems admit on their own forms." },
];

function Table({ list }: { list: typeof dentalColleges }) {
  return (
    <div className="pub-scroll"><table className="pub-table">
      <thead><tr><th>Dental college</th><th>City</th><th className="n">Closing merit</th></tr></thead>
      <tbody>{list.map(([n, c, , , note]) => { const m = meritFor(n); return <tr key={n}><td>{n}{note && <small>{note}</small>}</td><td>{c}</td><td className="n">{m ? `${m.toFixed(2)}%` : ""}</td></tr>; })}</tbody>
    </table></div>
  );
}

export default function Dental() {
  const trail = [{ name: "Home", href: "/" }, { name: "Medical colleges", href: "/medical-colleges" }, { name: "Dental", href: "/medical-colleges/dental" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>Dental colleges in Pakistan{" "}<br /><span>every BDS college on PMDC&apos;s list</span></h1>
        <p className="asof">PMDC final list of 7 November 2025. Checked {dentalChecked.text}.</p>
      </header>

      <div className="pub-stats">
        <div><b>{dentalColleges.length}</b> <span>dental colleges and sections</span></div>
        <div><b>{pub.length}</b> <span>public</span></div>
        <div><b>{priv.length}</b> <span>private</span></div>
        <div><b>{mdcat.pass.bds}%</b> <span>MDCAT pass mark for BDS</span></div>
      </div>

      <h2>Public dental colleges</h2>
      {byProvince(pub).map(({ p, list }) => <section key={p}><h3>{p}</h3><Table list={list} /></section>)}
      <p className="note">Closing merit from the {bdsUhs.label} (Punjab) and KMU {meritKmu.now.round}, {meritKmu.now.session} (KPK). Fatima Jinnah Institute of Dental Sciences, Lahore, is not on PMDC&apos;s 2025 list but takes students through UHS. All figures: <a href="/mdcat/merit-list/bds">BDS merit list</a>.</p>

      <h2>Private dental colleges</h2>
      {byProvince(priv).map(({ p, list }) => <section key={p}><h3>{p}</h3><Table list={list} /></section>)}
      <p className="note">Source: <a href={dentalSource} rel="nofollow">PMDC, Recognised Institutes with attached Hospitals</a>. Recognition can change, so confirm a college on pmdc.pk before you pay.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">The degree itself: <a href="/guides/bds-in-pakistan">BDS in Pakistan</a>. MBBS colleges: <a href="/medical-colleges">all medical colleges</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
