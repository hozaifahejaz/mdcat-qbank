import Shell from "@/components/public/Shell";
import { collegeHref } from "@/lib/college-pages";
import { faqData, ld, mdcat, mdcatNeeded, merit, meritPrivate } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../../../landing-new.css";
import "../../../public.css";

/* Closing merit of Punjab's private medical colleges in the UHS private first list, with the MDCAT score each would
   have needed. Answers "UHS private merit list" and "private medical college merit" searches. */
const p = meritPrivate;
const fmt = (n: number) => `${n.toFixed(2)}%`;
const top = p.colleges[0]!, low = p.colleges.at(-1)!;
const rs = (n: number) => `Rs ${n.toLocaleString("en-GB")}`;

export const metadata = pageMeta({
  title: "UHS Private Merit List 2026: Punjab Private Medical Colleges",
  description: `Closing merit of all ${p.colleges.length} private medical colleges in Punjab in the UHS private first list of ${p.listed}: from ${fmt(top[2])} at ${top[0]} down to ${fmt(low[2])}.`,
  path: "/mdcat/merit-list/uhs-private",
  updated: "2026-12-10",
});

const faqs = [
  { q: "What is the closing merit of private medical colleges in Punjab?", a: `In the UHS private first list of ${p.listed}, MBBS on open merit closed between ${fmt(low[2])} at ${low[0]}, ${low[1]} and ${fmt(top[2])} at ${top[0]}, ${top[1]}.` },
  { q: "How many MDCAT marks do I need for a private medical college?", a: `With 85% in FSc and matric, about ${mdcatNeeded(low[2], 85, 85)} out of ${mdcat.mcqs} reached the last private college on the first list, and ${mdcatNeeded(top[2], 85, 85)} reached ${top[0]}.` },
  { q: "How many private MBBS seats are there in Punjab?", a: `The first list filled ${p.seats.toLocaleString("en-GB")} open merit seats and ${p.overseas} overseas seats across ${p.colleges.length} colleges.` },
  { q: "What do I pay when selected?", a: `${rs(p.confirm)} to UHS to confirm the seat by the deadline on the list, then the rest of the year's fee to the college, within PMDC's cap for private colleges.` },
  { q: "Is private merit lower than government merit?", a: `Yes. The last public MBBS seat on open merit went at ${fmt(merit.colleges.at(-1)![2])} in the first list, while private colleges closed from ${fmt(top[2])} down to ${fmt(low[2])}.` },
];

export default function UhsPrivate() {
  const trail = [{ name: "Home", href: "/" }, { name: "Merit lists", href: "/mdcat/merit-list" }, { name: "UHS private", href: "/mdcat/merit-list/uhs-private" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>UHS private merit list 2026{" "}<br /><span>Punjab&apos;s private medical colleges</span></h1>
        <p className="lede">MBBS on open merit at Punjab&apos;s <b>{p.colleges.length} private colleges</b> closed between <b>{fmt(low[2])}</b> and <b>{fmt(top[2])}</b> in the first list.</p>
        <p className="asof">UHS private first selection list, {p.listed}.</p>
      </header>

      <div className="pub-stats">
        <div><b>{fmt(top[2])}</b><span>highest, {top[0]}</span></div>
        <div><b>{fmt(low[2])}</b><span>lowest, {low[0]}</span></div>
        <div><b>{p.seats.toLocaleString("en-GB")}</b><span>open merit seats, plus {p.overseas} overseas</span></div>
        <div><b>{rs(p.confirm)}</b><span>to confirm a seat</span></div>
      </div>

      <h2>Closing merit by college</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>College</th><th className="n">Closing merit</th><th className="n">MDCAT at 85%</th><th className="n">Seats</th></tr></thead>
        <tbody>
          {p.colleges.map(([name, city, now, seats]) => (
            <tr key={name}><td>{collegeHref(name) ? <a href={collegeHref(name)}>{name}</a> : name}<small>{city}</small></td><td className="n">{fmt(now)}</td><td className="n">{mdcatNeeded(now, 85, 85)}</td><td className="n">{seats}</td></tr>
          ))}
        </tbody>
      </table></div>
      <p className="note">Closing merit is the aggregate of the last student placed on open merit. &quot;MDCAT at 85%&quot; is the score out of {mdcat.mcqs} that reached it with 85% in both FSc and matric. Seats are open merit and overseas seats on the list. Later lists close a little lower.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">Government colleges: <a href="/mdcat/merit-list/uhs">UHS merit list</a>. Your own numbers: <a href="/mdcat/marks-needed">marks needed calculator</a> and <a href="/mdcat/aggregate-calculator/uhs">UHS aggregate calculator</a>. Fees: <a href="/guides/mbbs-fee-in-pakistan">MBBS fee in Pakistan</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
