import Shell from "@/components/public/Shell";
import { faqData, ld } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { collegePages, collegePath } from "@/lib/college-pages";
import { collegeFees } from "@/lib/college-fees";
import { govFees, privateFee } from "@/lib/fees";
import "../../landing-new.css";
import "../../public.css";

/* Private MBBS colleges ranked by the first-year fee they publish themselves (lib/college-fees.ts), cheapest first, with
   the public fee bands beside them. Only colleges with a published figure are ranked. */
const rows = Object.entries(collegeFees).map(([slug, f]) => ({ c: collegePages.find((p) => p.slug === slug), f }))
  .filter((r) => r.c).map((r) => ({ c: r.c!, f: r.f }));
const priv = rows.filter((r) => r.c.kind === "private").sort((a, b) => a.f.year - b.f.year);
const pub = rows.filter((r) => r.c.kind === "public").sort((a, b) => a.f.year - b.f.year);
const rs = (n: number) => `Rs ${n.toLocaleString("en-GB")}`;

export const metadata = pageMeta({
  title: "Lowest Fee Private Medical Colleges in Pakistan 2026-27",
  description: `Private MBBS colleges ranked by the first-year fee they publish, from ${rs(priv[0]!.f.year)} at ${priv[0]!.c.name}. PMDC's cap is ${privateFee.cap}; public colleges cost from ${govFees[0]!.first.replace("About ", "about ")} a year.`,
  path: "/medical-colleges/lowest-fee",
  updated: "2026-12-15",
});

const faqs = [
  { q: "Which private medical college has the lowest fee in Pakistan?", a: `Of the colleges that publish their fee, ${priv[0]!.c.name} (${priv[0]!.c.city}) is lowest at ${rs(priv[0]!.f.year)} for the first year (${priv[0]!.f.session}), then ${priv[1]!.c.name} at ${rs(priv[1]!.f.year)}. Many colleges publish no figure, so check those directly.` },
  { q: "What is the maximum fee a private medical college can charge?", a: `PMDC caps private MBBS tuition at ${privateFee.cap} a year for 2025-26, and has allowed ${privateFee.approvedCount} colleges up to ${privateFee.approved}. Admission, university and registration charges come on top.` },
  { q: "How much is the fee in a government medical college?", a: `Far less: ${govFees.map((g) => `${g.first.replace("About ", "about ")} in ${g.province}`).join(", ")} for the first year on open merit.` },
  { q: "Is a self-finance seat cheaper than a private college?", a: "Usually. Public colleges in Sindh sell self-finance seats for well under a private college's fee: at Dow Medical College it is Rs 768,895 for the first year. You still need to clear the self-finance merit." },
];

export default function LowestFee() {
  const trail = [{ name: "Home", href: "/" }, { name: "Medical colleges", href: "/medical-colleges" }, { name: "Lowest fee", href: "/medical-colleges/lowest-fee" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>Lowest fee private medical colleges{" "}<br /><span>first-year MBBS fee, cheapest first</span></h1>
        <p className="asof">From each college&apos;s own fee notice. Checked 14 December 2026.</p>
      </header>

      <div className="pub-stats">
        <div><b>{rs(priv[0]!.f.year)}</b> <span>lowest published, {priv[0]!.c.name}</span></div>
        <div><b>{privateFee.cap}</b> <span>PMDC tuition cap a year</span></div>
        <div><b>{priv.length}</b> <span>private colleges with a published fee</span></div>
      </div>

      <h2>Private colleges by fee</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>College</th><th className="n">First year</th><th>Session</th></tr></thead>
        <tbody>{priv.map(({ c, f }) => <tr key={c.slug}><td><a href={collegePath(c)}>{c.name}</a><small>{c.city}{f.note ? `. ${f.note}` : ""}</small></td><td className="n">{rs(f.year)}</td><td>{f.session}</td></tr>)}</tbody>
      </table></div>
      <p className="note">The first-year total each college lists for MBBS (tuition plus the charges it names). Hostel, transport and taxes the college lists separately are left out. A college that publishes no fee is not ranked: see <a href="/guides/mbbs-fee-in-pakistan">MBBS fee in Pakistan</a> for the PMDC cap that applies to it.</p>

      <h2>Public colleges, for comparison</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>College or province</th><th className="n">First year</th></tr></thead>
        <tbody>
          {pub.map(({ c, f }) => <tr key={c.slug}><td><a href={collegePath(c)}>{c.name}</a><small>{c.city}</small></td><td className="n">{rs(f.year)}</td></tr>)}
          {govFees.filter((g) => g.province !== "Sindh").map((g) => <tr key={g.province}><td>Public colleges in {g.province}</td><td className="n">{g.first}</td></tr>)}
        </tbody>
      </table></div>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">All private colleges: <a href="/medical-colleges/private">private medical colleges</a>. Private merit: <a href="/mdcat/merit-list/uhs-private">UHS private merit list</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
