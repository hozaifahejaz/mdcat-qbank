import Shell from "@/components/public/Shell";
import { ToolHead, ToolHero } from "@/components/public/Drawn";
import { faqData, ld } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { signupHref } from "@/lib/exams";
import { akuUcat as u } from "@/lib/aku-ucat";
import "../../landing-new.css";
import "../../public.css";
import "../../tools.css";

/* AKU and the UCAT, for students who have heard AKU is moving to the UCAT. Every fact is in lib/aku-ucat.ts with its
   source, and the page keeps what AKU has said apart from what other sites report. Update it when AKU publishes its
   2027-28 admission information. */
export const metadata = pageMeta({
  title: "AKU UCAT 2027: Is Aga Khan University Moving to the UCAT?",
  description: "What Aga Khan University has said about using the UCAT for MBBS admission from the 2027 cycle, what is still not confirmed, what the UCAT tests and how to prepare now.",
  path: "/aku-test/ucat",
  updated: u.checked,
});

const faqs = [
  { q: "Has AKU shifted to the UCAT?", a: `Not confirmed yet. AKU's admission information for 2026-27 says it is likely that from the 2027 admission cycle the university will administer the UCAT, with details on its website in due course. As of ${u.checkedText}, AKU has not published those details.` },
  { q: "Do I still need the MDCAT for AKU?", a: "Yes. For 2026-27 AKU asked every candidate, in Pakistan and overseas, for a valid MDCAT score to meet PMDC's requirements, and used it for final selection. That is a PMDC rule, so a change of AKU's own test does not remove it." },
  { q: "What is the UCAT?", a: `The University Clinical Aptitude Test, used by medical schools in the UK and elsewhere. The standard test is ${u.total} on a computer in four parts: Verbal Reasoning, Decision Making, Quantitative Reasoning and Situational Judgement. It tests reasoning and judgement, not science knowledge.` },
  { q: "When are AKU's 2027 admission dates?", a: "Other sites report applications from 15 February to 15 April 2027 and the test from 1 to 11 July 2027. We could not find these dates on aku.edu, so treat them as unconfirmed until AKU's key dates page lists them." },
];

export default function AkuUcat() {
  const trail = [{ name: "Home", href: "/" }, { name: "AKU test", href: "/aku-test" }, { name: "AKU and the UCAT", href: "/aku-test/ucat" }];
  return (
    <Shell trail={trail}>
      <div className="tl">
        <ToolHero kicker={`Updated ${u.checkedText}`} title="AKU and the UCAT" accent="What is official so far" left="papers" right="target"
          sub={<>AKU says it will likely use the UCAT from 2027. It isn&apos;t confirmed yet.</>}>
          <a className="x3-btn x3-blue x3-big" href={signupHref({ area: "medical", exam: "aku" })}>Start preparing free</a>
        </ToolHero>

        <div className="tl-facts">
          <div className="tl-fact x3-card"><small>UCAT for MBBS</small><b>Likely from 2027</b><span>Not confirmed yet.</span></div>
          <div className="tl-fact x3-card"><small>MDCAT</small><b>Still needed</b><span>A PMDC rule.</span></div>
          <div className="tl-fact x3-card"><small>2027 dates</small><b>Not out yet</b><span>Check aku.edu.</span></div>
          <div className="tl-fact x3-card"><small>UCAT length</small><b>Under 2 hours</b><span>No negative marking.</span></div>
        </div>

        <section className="tl-sec">
          <ToolHead title="What AKU has said" />
          <div className="pub-box">
            <p><b>&ldquo;{u.quote}&rdquo;</b></p>
          </div>
          <p className="note">From AKU&apos;s <a href={u.source} rel="noopener">admission information for 2026-27</a>. Checked {u.checkedText}.</p>
        </section>

        <section className="tl-sec">
          <ToolHead title="What the UCAT tests" sub="Reasoning and judgement, not science knowledge." />
          <div className="pub-scroll"><table className="pub-table">
            <thead><tr><th>Part</th><th className="n">Questions</th><th className="n">Minutes</th></tr></thead>
            <tbody>
              {u.parts.map((p) => <tr key={p.name}><td>{p.name}</td><td className="n">{p.qs}</td><td className="n">{p.min}</td></tr>)}
            </tbody>
          </table></div>
        </section>

        <section className="tl-sec">
          <ToolHead title="Questions" />
          <div className="pub-faq">
            {faqs.map((f) => <details key={f.q}><summary>{f.q}</summary><p>{f.a}</p></details>)}
          </div>
        </section>
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
