import Shell from "@/components/public/Shell";
import PaperDeck from "@/components/public/PaperDeck";
import { samplePdfs } from "@/lib/paper-pdfs";
import StudyDeck from "@/components/public/StudyDeck";
import { akuMathematics, REASONING } from "@/lib/banks";
import { signupHref } from "@/lib/exams";
import { data, faqData, ld, round } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { mockFormats, NEG_MARK } from "@/lib/site";
import "../../landing-new.css";
import "../../public.css";

/* Free AKU questions with answers: three from each maths reasoning topic in two sets, and the science reasoning
   questions (a short experiment or table, then a question on it). From lib/public-data.json (the `aku` block). */
const aku = data.aku ?? {};
const maths = akuMathematics.map((c) => ({ c, ...(aku.Mathematics?.[c] ?? { total: 0, samples: [] }) })).filter((x) => x.samples.length);
const half = Math.ceil(maths.length / 2);
const sets = [maths.slice(0, half), maths.slice(half)];
const science = ["Biology", "Chemistry", "Physics"].flatMap((s) => aku[s]?.[REASONING]?.samples.slice(0, 2) ?? []);
const count = maths.reduce((n, m) => n + m.samples.length, 0) + science.length;
const size = round(data.banks.aku ?? 0);
const format = mockFormats.aku;
const all = format.split.reduce((n, p) => n + p.count, 0);

export const metadata = pageMeta({
  title: "AKU Entry Test Sample Questions with Answers",
  description: `${count} free sample questions for the Aga Khan University MBBS entry test with answers and explanations: mathematics reasoning by topic and science reasoning.`,
  path: "/aku-test/sample-questions",
  updated: "2026-12-01",
});

const faqs = [
  { q: "Where can I find AKU entry test sample questions?", a: `This page has ${count} free questions in the style of the AKU test, each with the answer and an explanation. AKU also gives a sample test and a mathematics reasoning practice set on aku.edu.` },
  { q: "What kind of maths is in the AKU test?", a: `Reasoning with numbers: ${akuMathematics.slice(0, 5).join(", ").toLowerCase()} and similar topics. It does not need FSc mathematics.` },
  { q: "What is science reasoning in the AKU test?", a: "A short account of an experiment, a table of results or a described set-up, followed by a question on it. It tests reading data and drawing a conclusion more than memory." },
  { q: "Are these real AKU past paper questions?", a: "No. AKU does not publish its papers. These are our own questions, written to the question types of AKU's published practice material." },
];

export default function AkuSamples() {
  const trail = [{ name: "Home", href: "/" }, { name: "AKU test", href: "/aku-test" }, { name: "Sample questions", href: "/aku-test/sample-questions" }];
  const start = signupHref({ area: "medical", exam: "aku" });
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>AKU entry test sample questions{" "}<br /><span>with answers and explanations</span></h1>
        <p className="lede">
          <b>{count} free questions</b> for the Aga Khan University MBBS test: mathematics reasoning topic by topic, then science reasoning.
        </p>
      </header>

      {/* One player with a tab per set (2026-12-12): replaces three players stacked one under another. */}
      <StudyDeck
        title="The AKU test in numbers"
        facts={[
          { n: count, label: "Free questions here" },
          { n: all, label: "MCQs in the test", href: "/aku-test/pattern" },
          { n: NEG_MARK, label: "Off for a wrong answer in section 1" },
        ]}
        cta={{ label: `Practice all ${size} free`, href: start }}
        links={[
          { label: "AKU test pattern", href: "/aku-test/pattern" },
          { label: "AKU question bank", href: "/aku-test" },
          { label: "MDCAT vs NUMS vs AKU", href: "/guides/mdcat-vs-nums-vs-aku" },
        ]}
      >
        <PaperDeck
          all="All sets"
          print
          pdf={samplePdfs.aku}
          groups={[
            ...sets.map((set, i) => ({ name: `Maths ${i + 1}`, qs: set.flatMap((m) => m.samples) })).filter((g) => g.qs.length),
            ...(science.length ? [{ name: "Science", qs: science }] : []),
          ]}
          title="AKU sample questions"
          more={{ label: `Practice all ${size} AKU MCQs`, href: start }}
        />
      </StudyDeck>

      <h2>What the sets cover</h2>
      <div className="pub-grid">
        {sets.map((set, i) => set.length > 0 && <div key={i} className="tile"><b>Maths reasoning, set {i + 1}</b><small>{set.map((m) => m.c).join(", ")}</small></div>)}
        {science.length > 0 && <div className="tile"><b>Science reasoning</b><small>Biology, Chemistry and Physics</small></div>}
      </div>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
