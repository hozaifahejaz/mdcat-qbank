import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import { akuMathematics, bankById, REASONING } from "@/lib/banks";
import { checkedText, data, faqData, ld, round } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { hoursText, mockFormats, NEG_MARK } from "@/lib/site";
import "../../landing-new.css";
import "../../public.css";

/* The AKU test's format and what to study for it, for searches on its pattern, syllabus and maths. Format: AKU's MBBS
   admission information for 2026-27 (lib/site.ts mockFormats.aku). AKU publishes no chapter syllabus, so the lists
   here are the chapters of the AKU bank and the page says so. */
const aku = mockFormats.aku;
const all = aku.split.reduce((n, p) => n + p.count, 0);
const bank = bankById("aku")!;
const size = round(data.banks.aku ?? 0);
const science = bank.subjects.filter((s) => s.name !== "Mathematics");

export const metadata = pageMeta({
  title: "AKU Entry Test Pattern: Sections, Syllabus, Maths and the UCAT",
  description: `The Aga Khan University MBBS entry test pattern: ${all} MCQs in ${hoursText(aku.minutes)}, the two sections, negative marking, what to study and the maths reasoning topics.`,
  path: "/aku-test/pattern",
});

const faqs = [
  { q: "What is the pattern of the AKU entry test?", a: `${all} MCQs in ${hoursText(aku.minutes)} in two sections: Science Achievement with ${aku.negFirst} questions, and Science and Mathematics Reasoning with ${all - aku.negFirst}.` },
  { q: "Is there negative marking in the AKU test?", a: `Yes, in one section. A wrong answer in Science Achievement costs ${NEG_MARK} marks. Science and Mathematics Reasoning has no negative marking.` },
  { q: "What is the AKU test syllabus?", a: "AKU publishes no chapter list. The science questions are at FSc and A level standard in Biology, Chemistry and Physics, and the reasoning section tests working with numbers, data and short experiments." },
  { q: "What maths comes in the AKU entry test?", a: `Reasoning with numbers, not FSc mathematics: ${akuMathematics.slice(0, 6).join(", ").toLowerCase()} and more. A pre-medical student can prepare it with regular short practice.` },
  { q: "Does the AKU test have English?", a: "The MBBS test format for 2026-27 has the two science and reasoning sections only. Confirm the format for your year on aku.edu." },
  { q: "Will the AKU test pattern change in 2027?", a: "Possibly. AKU says it is likely to use the UCAT from the 2027 admission cycle, with details to follow. Until AKU publishes its 2027-28 admission information, the 2026-27 pattern on this page is the latest official one." },
  { q: "Are AKU past papers available?", a: "AKU does not publish its papers. It gives a sample test and a mathematics reasoning practice set on aku.edu, which show the question types." },
];

export default function AkuPattern() {
  const trail = [{ name: "Home", href: "/" }, { name: "AKU test", href: "/aku-test" }, { name: "Test pattern", href: "/aku-test/pattern" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>AKU entry test pattern{" "}<br /><span>sections, syllabus and maths</span></h1>
        <p className="lede">
          The Aga Khan University MBBS test is <b>{all} MCQs in {hoursText(aku.minutes)}</b>, in two sections. Only the first has negative marking.
        </p>
        <p className="asof">Format from AKU&apos;s admission information for 2026-27. Checked {checkedText}.</p>
        <p className="asof">AKU says it is likely to use the UCAT from the 2027 cycle. <a href="/aku-test/ucat">What is official so far</a>.</p>
      </header>

      <div className="pub-stats">
        <div><b>{all}</b> <span>MCQs in all</span></div>
        <div><b>{hoursText(aku.minutes)}</b> <span>to finish</span></div>
        <div><b>{aku.negFirst}</b> <span>Science Achievement</span></div>
        <div><b>{all - aku.negFirst}</b> <span>Science and Maths Reasoning</span></div>
      </div>

      <h2>The two sections</h2>
      <table className="pub-table">
        <thead><tr><th>Section</th><th className="n">MCQs</th><th>Wrong answer</th></tr></thead>
        <tbody>
          <tr><td>Science Achievement</td><td className="n">{aku.negFirst}</td><td>Minus {NEG_MARK}</td></tr>
          <tr><td>Science and Mathematics Reasoning</td><td className="n">{all - aku.negFirst}</td><td>No penalty</td></tr>
        </tbody>
        <tfoot><tr><td>Total</td><td className="n">{all}</td><td>{hoursText(aku.minutes)}</td></tr></tfoot>
      </table>
      <p className="note">In Science Achievement, guess only when you can rule out an option or two. In the reasoning section, answer everything.</p>

      <section>
        <h2 className="with-mark"><PubMark subject="Mathematics" size="sm" />Maths reasoning: {akuMathematics.length} topics</h2>
        <div className="pub-grid">
          {akuMathematics.map((c, i) => <div key={c} className="tile"><b><span className="num">{i + 1}</span>{c}</b></div>)}
        </div>
      </section>

      {science.map((s) => {
        const chapters = s.chapters.filter((c) => c !== REASONING);
        return (
          <section key={s.name}>
            <h2 className="with-mark"><PubMark subject={s.name} size="sm" />{s.name}: {chapters.length} chapters</h2>
            <div className="pub-grid">
              {chapters.map((c, i) => <div key={c} className="tile"><b><span className="num">{i + 1}</span>{c}</b></div>)}
            </div>
          </section>
        );
      })}
      <p className="note">AKU publishes no chapter list. These are the chapters of our AKU bank, {size} MCQs built on the FSc syllabus and AKU&apos;s own practice material. Confirm the format for your year on <a href="https://www.aku.edu/admissions" rel="noopener">aku.edu/admissions</a>.</p>
      <p className="note">Try the <a href="/aku-test/sample-questions">free AKU sample questions</a>. See also <a href="/guides/mdcat-vs-nums-vs-aku">MDCAT vs NUMS vs AKU</a> and <a href="/aku-test/ucat">AKU and the UCAT</a>.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
