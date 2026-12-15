import Shell from "@/components/public/Shell";
import { faqData, ld } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { akuAdmission, akuFee, akuFeeChecked, akuFeeSource, akuForeign2027, akuHostel, akuInfoSource, akuYears } from "@/lib/aku-fee";
import "../../landing-new.css";
import "../../public.css";

/* AKU MBBS fee for the class joining in January 2027, year by year, and how admission works (lib/aku-fee.ts). */
const rs = (n: number) => `Rs ${n.toLocaleString("en-GB")}`;
const yearly = (i: number) => akuFee.filter((f) => f[1] === "Yearly").reduce((n, f) => n + f[2][i]!, 0);
const once = akuFee.filter((f) => f[1] === "Once").reduce((n, f) => n + f[2][0]!, 0) - akuFee.find((f) => f[0] === "Graduation")![2][0]!;
const first = yearly(0) + once;
const five = akuYears.reduce((n, _, i) => n + yearly(i), 0);

export const metadata = pageMeta({
  title: "AKU MBBS Fee 2027: Aga Khan University Fee Structure",
  description: `Aga Khan University MBBS fee for the 2027 class: about ${rs(first)} in the first year (tuition ${rs(akuFee[0]![2][0]!)} plus university fee ${rs(akuFee[1]![2][0]!)}), every charge year by year, scholarships, hostel and who can apply.`,
  path: "/aku-test/fee",
  updated: akuFeeChecked.date,
});

const faqs = [
  { q: "What is the fee of AKU MBBS?", a: `For students joining in January 2027, tuition is ${rs(akuFee[0]![2][0]!)} and the university fee ${rs(akuFee[1]![2][0]!)} a year, ${rs(akuFee[0]![2][0]! + akuFee[1]![2][0]!)} together. With admission and the other charges the first year comes to about ${rs(first)}, before hostel.` },
  { q: "How much is the full five-year MBBS at AKU?", a: `The yearly charges alone add up to about ${rs(five)} over the five years in AKU's table, as fees rise every year. One-time charges and hostel come on top.` },
  { q: "Does AKU give scholarships?", a: "Yes. AKU admits on merit first and then offers financial help on need: its admission information promises at least five full merit-cum-need entrance scholarships, and needy students can apply for loans and grants." },
  { q: "What is the AKU hostel fee?", a: `${rs(akuHostel.month)} a month for MBBS students in 2027, plus an air-conditioning charge of ${rs(akuHostel.ac)}.` },
  { q: "What is the fee for foreign students at AKU?", a: `Foreign nationals and non-resident Pakistanis pay in US dollars: USD ${akuForeign2027.tuition.toLocaleString("en-GB")} tuition and USD ${akuForeign2027.university.toLocaleString("en-GB")} university fee for 2027.` },
  { q: "Who can apply to AKU MBBS?", a: `At least ${akuAdmission.hssc}% in FSc pre-medical (or the A level or foreign equivalents AKU lists), at most ${akuAdmission.attempts} attempts, and the AKU admission test. A valid MDCAT is also required for final selection. The application fee is ${rs(akuAdmission.fee)}.` },
];

export default function AkuFee() {
  const trail = [{ name: "Home", href: "/" }, { name: "AKU test", href: "/aku-test" }, { name: "Fee", href: "/aku-test/fee" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>AKU MBBS fee 2027{" "}<br /><span>Aga Khan University fee structure</span></h1>
        <p className="asof">AKU fee structure for the 2027 class. Checked {akuFeeChecked.text}.</p>
      </header>

      <div className="pub-stats">
        <div><b>{rs(akuFee[0]![2][0]! + akuFee[1]![2][0]!)}</b> <span>tuition and university fee, 2027</span></div>
        <div><b>{rs(first)}</b> <span>first year with one-time charges</span></div>
        <div><b>{akuAdmission.hssc}%</b> <span>FSc needed to apply</span></div>
      </div>

      <h2>Fee year by year</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>Charge</th>{akuYears.map((y) => <th key={y} className="n">{y}</th>)}</tr></thead>
        <tbody>
          {akuFee.map(([n, how, v]) => <tr key={n}><td>{n}<small>{how}</small></td>{v.map((x, i) => <td key={i} className="n">{x.toLocaleString("en-GB")}</td>)}</tr>)}
          <tr><td><b>Yearly charges</b></td>{akuYears.map((_, i) => <td key={i} className="n"><b>{yearly(i).toLocaleString("en-GB")}</b></td>)}</tr>
        </tbody>
      </table></div>
      <p className="note">Rupees, Pakistani students. Each column is the fee AKU lists for that year; a student pays a one-time charge once, at the rate of the year it falls due. AKU marks every fee except tuition and university fee as tentative. Source: <a href={akuFeeSource} rel="nofollow">AKU fee structure</a>.</p>

      <h2>Admission 2026-27 at a glance</h2>
      <ul>
        <li>Applications: {akuAdmission.apply}. Application fee {rs(akuAdmission.fee)}.</li>
        <li>AKU admission test: {akuAdmission.test}, in {akuAdmission.centres.join(", ")} and centres abroad. Sections: science achievement (biology, chemistry, physics), science reasoning and mathematical reasoning.</li>
        <li>Shortlisted students sit two interviews in August. Classes start in {akuAdmission.classes}.</li>
        <li>A valid MDCAT is needed for final selection, on top of the AKU test.</li>
      </ul>
      <p className="note">From AKU&apos;s <a href={akuInfoSource} rel="nofollow">Admission Information 2026-2027</a>. AKU says it is likely to use the UCAT from the 2027 cycle: see <a href="/aku-test/ucat">AKU and the UCAT</a>.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">The test: <a href="/aku-test/pattern">AKU test pattern</a> and <a href="/aku-test/sample-questions">sample questions</a>. Other private colleges: <a href="/medical-colleges/lowest-fee">fees compared</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
