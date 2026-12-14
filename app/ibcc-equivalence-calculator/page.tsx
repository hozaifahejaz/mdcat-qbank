import Shell from "@/components/public/Shell";
import Ibcc from "@/components/public/Ibcc";
import { ToolHead, ToolHero } from "@/components/public/Drawn";
import { entry, faqData, ld, mdcat } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../landing-new.css";
import "../public.css";
import "../tools.css";

const w = mdcat.weights;
const table: [string, string][] = [["A*", "90 (higher in some subjects, set by IBCC each session)"], ["A", "85"], ["B", "75"], ["C", "65"], ["D", "55"], ["E", "45"]];

export const metadata = pageMeta({
  title: "IBCC Equivalence Calculator: O and A Level to Matric and FSc",
  description: "Turn your O level and A level grades into matric and FSc percentages on IBCC's grade table, see if you meet the 65% for MBBS, and what they add to your MDCAT aggregate.",
  path: "/ibcc-equivalence-calculator",
  updated: "2026-12-14",
});

const faqs = [
  { q: "How does IBCC convert O level grades to marks?", a: "Each grade has fixed marks: A* 90 (IBCC sets a higher A* figure for some subjects each session), A 85, B 75, C 65, D 55 and E 45. F and below do not count." },
  { q: "How is the matric equivalent worked out?", a: "Add the marks of eight O level subjects (English, Urdu, Islamiyat, Pakistan Studies, Mathematics, Physics, Chemistry and Biology) out of 800 and turn that into a percentage." },
  { q: "How is the FSc pre-medical equivalent worked out?", a: "Add the three A level subjects (Biology, Chemistry, Physics) to the eight O level subjects. The total is out of 1,100." },
  { q: "What equivalence do I need for MBBS?", a: `At least ${entry.hssc}% FSc pre-medical or equivalent, the same as FSc students. Your equivalence then counts for ${w.hssc}% of the aggregate and matric for ${w.ssc}%.` },
  { q: "How much is the IBCC equivalence fee?", a: "Rs 6,000 for each O level or A level equivalence, or Rs 12,000 for the urgent service, which IBCC offers only for O and A levels. Applicants abroad pay $100. The fee is not refunded." },
  { q: "How long does IBCC equivalence take?", a: "IBCC says 15 to 20 working days on the normal service. Track it on IBCC's equivalence portal (from ibcc.edu.pk) with your application number or CNIC." },
  { q: "Which documents do I need for IBCC equivalence?", a: "Original O and A level certificates with attested photocopies, your CNIC or B-Form, a parent's CNIC, the fee receipt and, if you studied abroad, your passport with the visas. Any earlier IBCC equivalence or provisional letter goes in too." },
  { q: "Can I get equivalence before my A level certificate comes?", a: "Yes. IBCC issues a provisional equivalence on your Statement of Results, valid for up to six months. After that it needs the original certificates." },
  { q: "Which A level subjects count as pre-medical?", a: "Physics, Chemistry and Biology at A level, each at grade E or above. Grades below E are not accepted." },
  { q: "Is this my official equivalence?", a: "No. Only the certificate IBCC issues counts for admission. Use this to know where you stand before you apply." },
];

export default function IbccPage() {
  const trail = [{ name: "Home", href: "/" }, { name: "FSc pre-medical", href: "/fsc-pre-medical" }, { name: "IBCC equivalence calculator", href: "/ibcc-equivalence-calculator" }];
  return (
    <Shell trail={trail} plain={false}>
      <div className="tl">
        <ToolHero kicker="O level and A level students" title="IBCC equivalence" accent="calculator" left="calculator" right="pencil"
          sub={<>Pick your grades to see your <b>matric and FSc</b> equivalent for MBBS admission.</>} />

        <Ibcc weights={w} />
        <p className="tl-note">Then add your MDCAT in the <a href="/mdcat/aggregate-calculator">aggregate calculator</a> or see the <a href="/mdcat/marks-needed">MDCAT marks you need</a>.</p>

        <section className="tl-sec">
          <ToolHead title="IBCC grade table" sub="Marks per subject, O and A level" />
          <table className="pub-table tl-merit">
            <thead><tr><th>Grade</th><th>Marks</th></tr></thead>
            <tbody>{table.map(([g, m]) => <tr key={g}><td>{g}</td><td>{m}</td></tr>)}</tbody>
          </table>
        </section>

        <section className="tl-sec">
          <ToolHead title="How to get the equivalence certificate" sub="From IBCC's own forms and FAQs" />
          <ul className="tl-list">
            <li>Apply on IBCC&apos;s equivalence portal (from <a href="https://ibcc.edu.pk" rel="noopener nofollow">ibcc.edu.pk</a>), or in person at the Islamabad head office or the Lahore, Karachi, Peshawar, Quetta or Bahawalpur office.</li>
            <li>Pay Rs 6,000 for each equivalence (Rs 12,000 urgent, O and A levels only).</li>
            <li>Show your original O and A level certificates with attested copies, your CNIC or B-Form and a parent&apos;s CNIC.</li>
            <li>Wait 15 to 20 working days on the normal service, and track the stage on the portal.</li>
          </ul>
          <p className="tl-note">Still waiting for A level results? IBCC gives a provisional equivalence on your Statement of Results, valid for six months. Read 14 December 2026; fees change, so check IBCC before you pay.</p>
        </section>

        <section className="tl-sec">
          <ToolHead title="Questions" />
          <div className="pub-faq">
            {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
          </div>
        </section>
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
