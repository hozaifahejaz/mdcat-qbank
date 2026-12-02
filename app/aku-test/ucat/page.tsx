import Shell from "@/components/public/Shell";
import { Drawn, ToolHead, ToolHero } from "@/components/public/Drawn";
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
  { q: "Is the AKU test still held for the 2027 intake?", a: "AKU has not said. Until its 2027-28 admission information is out, nothing official has replaced the AKU test. Prepare for both the AKU test and the UCAT style of question, since the two overlap in reasoning." },
  { q: "Do I still need the MDCAT for AKU?", a: "Yes. For 2026-27 AKU asked every candidate, in Pakistan and overseas, for a valid MDCAT score to meet PMDC's requirements, and used it for final selection. That is a PMDC rule, so a change of AKU's own test does not remove it." },
  { q: "What is the UCAT?", a: `The University Clinical Aptitude Test, used by medical schools in the UK and elsewhere. The standard test is ${u.total} on a computer in four parts: Verbal Reasoning, Decision Making, Quantitative Reasoning and Situational Judgement. It tests reasoning and judgement, not science knowledge.` },
  { q: "Does the UCAT have negative marking?", a: "No. The UCAT has no negative marking, so answer every question. The current AKU test deducts marks for wrong answers in its Science Achievement section." },
  { q: "When are AKU's 2027 admission dates?", a: "Other sites report applications from 15 February to 15 April 2027 and the test from 1 to 11 July 2027. We could not find these dates on aku.edu, so treat them as unconfirmed until AKU's key dates page lists them." },
];

export default function AkuUcat() {
  const trail = [{ name: "Home", href: "/" }, { name: "AKU test", href: "/aku-test" }, { name: "AKU and the UCAT", href: "/aku-test/ucat" }];
  return (
    <Shell trail={trail}>
      <div className="tl">
        <ToolHero kicker={`Updated ${u.checkedText}`} title="AKU and the UCAT" accent="What is official so far" left="papers" right="target"
          sub={<>AKU says it will likely use the UCAT from the 2027 admission cycle. Here is what is settled, what is not, and how to prepare either way.</>}>
          <a className="x3-btn x3-blue x3-big" href={signupHref({ area: "medical", exam: "aku" })}>Start preparing free</a>
        </ToolHero>

        <div className="tl-facts">
          <div className="tl-fact x3-card"><span className="tl-pill">AKU says likely</span><small>UCAT for MBBS</small><b>From 2027</b><span>Details still to come.</span></div>
          <div className="tl-fact x3-card"><span className="tl-pill ok">PMDC rule</span><small>MDCAT</small><b>Still needed</b><span>For every candidate.</span></div>
          <div className="tl-fact x3-card"><span className="tl-pill">Not on aku.edu</span><small>2027 dates</small><b>Unconfirmed</b><span>Other sites say a July test.</span></div>
          <div className="tl-fact x3-card"><span className="tl-pill ok">UCAT rule</span><small>Negative marking</small><b>None</b><span>{u.total}, four parts.</span></div>
        </div>

        <section className="tl-sec">
          <ToolHead title="What AKU has said" sub="Word for word, from AKU's MBBS admission information for 2026-27." />
          <div className="pub-box">
            <p><b>&ldquo;{u.quote}&rdquo;</b></p>
            <p>That is the only official line on the change so far. It says <b>likely</b>, and it does not say which version of the UCAT, which parts, when or where. AKU&apos;s MBBS page still shows the 2026-27 cycle, which closed on 13 May 2026.</p>
          </div>
          <p className="note">Read it yourself on <a href={u.source} rel="noopener">aku.edu</a>. Checked {u.checkedText}.</p>
        </section>

        <section className="tl-sec">
          <ToolHead title="Official or not yet" sub="What you can rely on, and what is only reported." />
          <div className="pub-scroll"><table className="pub-table">
            <thead><tr><th>Question</th><th>Where it stands</th></tr></thead>
            <tbody>
              {u.status.map(([q, a]) => <tr key={q}><td>{q}</td><td>{a}</td></tr>)}
            </tbody>
          </table></div>
        </section>

        <section className="tl-sec">
          <ToolHead title="What the UCAT tests" sub="The standard UCAT used by UK medical schools. AKU may use a different version or only some parts." />
          <div className="pub-scroll"><table className="pub-table">
            <thead><tr><th>Part</th><th className="n">Questions</th><th className="n">Minutes</th><th>What it asks</th></tr></thead>
            <tbody>
              {u.parts.map((p) => <tr key={p.name}><td>{p.name}</td><td className="n">{p.qs}</td><td className="n">{p.min}</td><td>{p.what}</td></tr>)}
            </tbody>
            <tfoot><tr><td>Total</td><td className="n">{u.parts.reduce((n, p) => n + p.qs, 0)}</td><td className="n">{u.parts.reduce((n, p) => n + p.min, 0)}</td><td>Plus short instructions before each part</td></tr></tfoot>
          </table></div>
          <p className="note">Verbal Reasoning, Decision Making and Quantitative Reasoning are each scored 300 to 900. Situational Judgement is given as a band from 1 (highest) to 4. Source: <a href="https://www.ucat.ac.uk/ucat/test-format/" rel="noopener">ucat.ac.uk</a>.</p>
        </section>

        <section className="tl-sec">
          <ToolHead title="AKU test and UCAT side by side" />
          <div className="pub-scroll"><table className="pub-table">
            <thead><tr><th></th><th>AKU test (2026)</th><th>UCAT</th></tr></thead>
            <tbody>
              {u.compare.map(([k, a, b]) => <tr key={k}><td>{k}</td><td>{a}</td><td>{b}</td></tr>)}
            </tbody>
          </table></div>
        </section>

        <section className="tl-sec">
          <ToolHead title="How to prepare now" sub="Four steps that work whichever test AKU uses." />
          <ol className="tl-steps">
            {u.plan.map(([when, what, how], i) => (
              <li key={what}><i>{i + 1}</i><small>{when}</small><b>{what}</b><p>{how}</p></li>
            ))}
          </ol>
        </section>

        <section className="tl-sec">
          <ToolHead title="Start here" />
          <div className="tl-go">
            <a className="x3-card" href="/aku-test/pattern"><Drawn name="papers" /><b>AKU test pattern</b><span>Sections and maths topics</span></a>
            <a className="x3-card" href="/aku-test/sample-questions"><Drawn name="pencil" /><b>Sample questions</b><span>Free reasoning practice</span></a>
            <a className="x3-card" href="/mdcat/2027"><Drawn name="calendar" /><b>MDCAT 2027</b><span>Needed for AKU too</span></a>
          </div>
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
