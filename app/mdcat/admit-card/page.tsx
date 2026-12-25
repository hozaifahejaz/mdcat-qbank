import Shell from "@/components/public/Shell";
import { faqData, ld, mdcat, next, nextChecked } from "@/lib/public";
import { pageMeta, firstFit } from "@/lib/public-meta";
import { numsAdmit2026, portals } from "@/lib/test-day-2026";
import "../../landing-new.css";
import "../../public.css";

/* /mdcat/admit-card: where each body puts its MDCAT admit card (roll number slip), how to get it, and what to check.
   The 2027 dates are not out; the page says so and shows how 2026 went. Facts and sources: lib/test-day-2026.ts. */
export const metadata = pageMeta({
  title: `MDCAT Admit Card ${next.year}: Roll Number Slip Download`,
  description: firstFit([`MDCAT ${next.year} roll number slip: not issued yet (checked ${nextChecked}). Where UHS, KMU, STS, BUMHS and NUMS put admit cards, how to download, and what to bring.`, `MDCAT ${next.year} roll number slip is not out yet (checked ${nextChecked}). Where each body posts admit cards, how to download, and what to bring.`]),
  path: "/mdcat/admit-card",
  updated: "2026-12-15",
});

const faqs = [
  { q: `When will the MDCAT ${next.year} admit card come out?`, a: `Not yet: the test date itself is not announced (checked ${nextChecked}). Admit cards usually come about a week before the test. In 2026 NUMS issued them on ${numsAdmit2026.issued} for its test on ${numsAdmit2026.test}.` },
  { q: "Is the roll number slip sent by post?", a: "No. Each body puts it on its online portal. Sign in with the details you registered with, download the PDF and print it." },
  { q: "What if my admit card has a mistake?", a: "Tell the body that holds your test (UHS, KMU, STS, BUMHS or NUMS) at once, through its helpline or portal, before test day. A wrong photo, name or CNIC can stop you at the gate." },
  { q: "What do I bring on test day?", a: `The printed admit card and your original CNIC or B-Form. Phones, smart watches and calculators are not allowed. The paper has ${mdcat.mcqs} MCQs in ${mdcat.hours} hours.` },
];

export default function AdmitCard() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Admit card", href: "/mdcat/admit-card" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MDCAT admit card {next.year}{" "}<br /><span>roll number slip: where and how</span></h1>
        <p className="asof">MDCAT {next.year} admit cards are not out yet. Checked {nextChecked}.</p>
      </header>

      <h2>Where each body puts its admit card</h2>
      <div className="pub-scroll">
        <table className="pub-table">
          <thead><tr><th>Body</th><th>For</th><th>Portal (2026)</th></tr></thead>
          <tbody>
            {portals.map((p) => <tr key={p.body}><td>{p.body}</td><td>{p.where}</td><td>{p.url}</td></tr>)}
          </tbody>
        </table>
      </div>
      <p className="note">These are the portals used in 2026. Check the body&apos;s own site when the {next.year} slips come out, and never pay anyone for an admit card.</p>

      <h2>How to download it</h2>
      <ol>
        <li>Open your body&apos;s portal from the table above.</li>
        <li>Sign in, or search with your CNIC, registration ID or email. NUMS also accepted the six-digit candidate ID or KuickPay ID in 2026.</li>
        <li>Download the PDF and print it on A4 paper. Keep a second copy.</li>
      </ol>

      <h2>Check these before test day</h2>
      <ul>
        <li>Your name, father&apos;s name and CNIC or B-Form number</li>
        <li>Your photograph</li>
        <li>Roll number</li>
        <li>Test centre address and reporting time</li>
      </ul>

      <h2>How 2026 went</h2>
      <p>PMDC moved the provincial MDCAT from 16 August to {mdcat.held2026}, so slips came out later than first planned. NUMS issued its admit cards on {numsAdmit2026.issued} for its own test on {numsAdmit2026.test}.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">Next: the <a href="/guides/mdcat-test-day">test day guide</a>, the <a href="/mdcat/answer-key">answer key</a> and the <a href="/mdcat/result">result</a>. For dates, see <a href="/mdcat/2027">MDCAT {next.year}</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
