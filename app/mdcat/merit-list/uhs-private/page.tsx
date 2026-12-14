import Shell from "@/components/public/Shell";
import { collegeHref } from "@/lib/college-pages";
import { faqData, ld, mdcat, mdcatNeeded, merit, meritPrivate } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../../../landing-new.css";
import "../../../public.css";

/* Closing merit of Punjab's private medical colleges in every UHS private list (latest first), with the MDCAT score each would
   have needed. Answers "UHS private merit list" and "private medical college merit" searches. */
const p = meritPrivate;
const fmt = (n: number) => `${n.toFixed(2)}%`;
const last = p.lists.at(-1)!, second = p.lists.at(-2);
/* Every college with its first-list, middle and latest closing, sorted by the latest list. */
const rows = p.colleges.map(([name, city, first, seats]) => ({ name, city, first, mid: second?.closing[name], now: last.closing[name] ?? first, seats }))
  .sort((a, b) => b.now - a.now);
const top = rows[0]!, low = rows.at(-1)!;
const fell = rows.filter((r) => r.now < r.first).length;
const rs = (n: number) => `Rs ${n.toLocaleString("en-GB")}`;

export const metadata = pageMeta({
  title: `UHS Private Merit List 2026 (${last.name} List): College-wise Closing Merit`,
  description: `UHS private ${last.name} list, ${last.date}: ${top.name} closed at ${fmt(top.now)}, ${low.name} at ${fmt(low.now)}. All ${p.colleges.length} Punjab private colleges, 1st to ${last.name} list, and the MDCAT marks each needed.`,
  path: "/mdcat/merit-list/uhs-private",
  updated: "2026-12-14",
});

const faqs = [
  { q: "Which UHS private merit list is the latest?", a: `The ${last.name} selection list, published on ${last.date}. No later list was on UHS's private admissions portal when we checked on ${p.checkedLists}. Each list refills seats left by students who moved to a public college or did not pay.` },
  { q: "What is the closing merit of private medical colleges in Punjab?", a: `In the ${last.name} list of ${last.date}, MBBS on open merit closed between ${fmt(low.now)} at ${low.name}, ${low.city} and ${fmt(top.now)} at ${top.name}, ${top.city}. In the first list of ${p.listed} the range was ${fmt(Math.min(...rows.map((r) => r.first)))} to ${fmt(Math.max(...rows.map((r) => r.first)))}.` },
  { q: "How many MDCAT marks do I need for a private medical college?", a: `With 85% in FSc and matric, about ${mdcatNeeded(low.now, 85, 85)} out of ${mdcat.mcqs} reached the last private college in the ${last.name} list, and ${mdcatNeeded(top.now, 85, 85)} reached ${top.name}.` },
  { q: "Does merit go down in later lists?", a: `Yes. Closing merit fell at ${fell} of ${rows.length} colleges between the first and the ${last.name} list, by up to ${(Math.max(...rows.map((r) => r.first - r.now))).toFixed(1)} points, because seats freed by students who leave are refilled from further down.` },
  { q: "How many private MBBS seats are there in Punjab?", a: `The first list filled ${p.seats.toLocaleString("en-GB")} open merit seats and ${p.overseas} overseas seats across ${p.colleges.length} colleges.` },
  { q: "What do I pay when selected?", a: `${rs(p.confirm)} to UHS to confirm the seat by the deadline on the list, then the rest of the year's fee to the college, within PMDC's cap for private colleges.` },
  { q: "Is private merit lower than government merit?", a: `Yes. The last public MBBS seat on open merit went at ${fmt(merit.colleges.at(-1)![2])} in the first list, while private colleges closed from ${fmt(top.now)} down to ${fmt(low.now)} in the ${last.name} list.` },
];

export default function UhsPrivate() {
  const trail = [{ name: "Home", href: "/" }, { name: "Merit lists", href: "/mdcat/merit-list" }, { name: "UHS private", href: "/mdcat/merit-list/uhs-private" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>UHS private merit list 2026{" "}<br /><span>{last.name} list, college by college</span></h1>
        <p className="lede">In the <b>{last.name} list of {last.date}</b>, MBBS on open merit at Punjab&apos;s <b>{p.colleges.length} private colleges</b> closed between <b>{fmt(low.now)}</b> and <b>{fmt(top.now)}</b>.</p>
        <p className="asof">UHS private selection lists 1 to {p.lists.length + 1}, checked {p.checkedLists}. No later list yet.</p>
      </header>

      <div className="pub-stats">
        <div><b>{fmt(top.now)}</b> <span>highest, {top.name}</span></div>
        <div><b>{fmt(low.now)}</b> <span>lowest, {low.name}</span></div>
        <div><b>{p.seats.toLocaleString("en-GB")}</b> <span>open merit seats, plus {p.overseas} overseas</span></div>
        <div><b>{rs(p.confirm)}</b> <span>to confirm a seat</span></div>
      </div>

      <h2>Closing merit by college</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>College</th><th className="n">{last.name} list</th>{second && <th className="n">{second.name} list</th>}<th className="n">1st list</th><th className="n">MDCAT at 85%</th><th className="n">Seats</th></tr></thead>
        <tbody>
          {rows.map(({ name, city, first, mid, now, seats }) => (
            <tr key={name}><td>{collegeHref(name) ? <a href={collegeHref(name)}>{name}</a> : name}<small>{city}</small></td><td className="n"><b>{fmt(now)}</b></td>{second && <td className="n">{mid ? fmt(mid) : "-"}</td>}<td className="n">{fmt(first)}</td><td className="n">{mdcatNeeded(now, 85, 85)}</td><td className="n">{seats}</td></tr>
          ))}
        </tbody>
      </table></div>
      <p className="note">Closing merit is the aggregate of the last student placed on open merit. &quot;MDCAT at 85%&quot; is the score out of {mdcat.mcqs} that reached the {last.name} list with 85% in both FSc and matric. Seats are open merit and overseas seats on the first list. Lists: 1st {p.listed}, {p.lists.map((l) => `${l.name} ${l.date}`).join(", ")}; source privatembbs.uhs.edu.pk.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">Government colleges: <a href="/mdcat/merit-list/uhs">UHS merit list</a>. Your own numbers: <a href="/mdcat/marks-needed">marks needed calculator</a> and <a href="/mdcat/aggregate-calculator/uhs">UHS aggregate calculator</a>. Fees: <a href="/guides/mbbs-fee-in-pakistan">MBBS fee in Pakistan</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
