import Shell from "@/components/public/Shell";
import { faqData, ld } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { collegePages, collegePath } from "@/lib/college-pages";
import { collegeFees } from "@/lib/college-fees";
import "../../landing-new.css";
import "../../public.css";

/* MBBS colleges that admit only women, as their names on PMDC's list say (lib/college-directory.ts). */
const names = ["Fatima Jinnah Medical College", "Khyber Girls Medical College", "Peoples University of Medical and Health Sciences for Women", "Women Medical College", "Sir Syed College of Medical Sciences for Girls"];
const list = names.map((n) => collegePages.find((c) => c.name === n)).filter((c) => !!c);
const pub = list.filter((c) => c.kind === "public"), priv = list.filter((c) => c.kind === "private");

export const metadata = pageMeta({
  title: "Medical Colleges for Girls in Pakistan: Women-Only MBBS",
  description: `The ${list.length} women-only MBBS colleges in Pakistan: ${pub.length} public and ${priv.length} private, in Lahore, Peshawar, Nawabshah, Abbottabad and Karachi, with closing merit and fees where published.`,
  path: "/medical-colleges/girls",
  updated: "2026-12-15",
});

const fjmc = list.find((c) => c.name.startsWith("Fatima Jinnah"));
const kgmc = list.find((c) => c.name.startsWith("Khyber Girls"));
const faqs = [
  { q: "Which medical colleges are only for girls in Pakistan?", a: `${list.map((c) => `${c.name} (${c.city})`).join(", ")}. The first three are public; the last two are private.` },
  { q: "What is the merit of Fatima Jinnah Medical College?", a: fjmc?.merit ? `${fjmc.merit.now.toFixed(2)}% in the ${fjmc.merit.nowLabel}, on open merit. Women compete with every Punjab applicant for it through UHS's single list.` : "See the UHS merit list." },
  { q: "What is the merit of Khyber Girls Medical College?", a: kgmc?.merit ? `${kgmc.merit.now.toFixed(2)}% in the ${kgmc.merit.nowLabel}.` : "See the KMU merit list." },
  { q: "Can girls apply to other medical colleges too?", a: "Yes. Every other medical college in Pakistan is co-educational, and many have more women than men. A women-only college is one choice among the colleges you rank on the admission form." },
];

function Rows({ cs }: { cs: typeof list }) {
  return (
    <div className="pub-scroll"><table className="pub-table">
      <thead><tr><th>College</th><th>City</th><th className="n">Closing merit</th><th className="n">First-year fee</th></tr></thead>
      <tbody>{cs.map((c) => { const fee = collegeFees[c.slug]; return (
        <tr key={c.slug}><td><a href={collegePath(c)}>{c.name}</a>{c.body && <small>Admits through {c.body}</small>}</td><td>{c.city}</td>
          <td className="n">{c.merit ? `${c.merit.now.toFixed(2)}%` : ""}</td><td className="n">{fee ? `Rs ${fee.year.toLocaleString("en-GB")}` : ""}</td></tr>); })}</tbody>
    </table></div>
  );
}

export default function Girls() {
  const trail = [{ name: "Home", href: "/" }, { name: "Medical colleges", href: "/medical-colleges" }, { name: "For girls", href: "/medical-colleges/girls" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>Medical colleges for girls{" "}<br /><span>women-only MBBS colleges in Pakistan</span></h1>
        <p className="asof">From PMDC&apos;s college list and the 2026-27 merit lists. Checked 15 December 2026.</p>
      </header>
      <h2>Public</h2>
      <Rows cs={pub} />
      <h2>Private</h2>
      <Rows cs={priv} />
      <p className="note">Closing merit is the last open merit aggregate on the university&apos;s 2026-27 list; Nawabshah fills seats by district, so it has no single figure. Fees are the college&apos;s own published first-year total. Each college&apos;s page has its hospitals and how to apply.</p>
      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">Every college: <a href="/medical-colleges">medical colleges in Pakistan</a>. Your chances: <a href="/mdcat/college-predictor">which college can I get</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
