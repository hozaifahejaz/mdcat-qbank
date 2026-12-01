import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import QuizDeck from "@/components/public/QuizDeck";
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
  title: "AKU Entry Test Sample Questions with Answers (Maths and Science Reasoning)",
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
        <h1>AKU entry test sample questions<br /><span>with answers and explanations</span></h1>
        <p className="lede">
          <b>{count} free questions</b> for the Aga Khan University MBBS test: mathematics reasoning topic by topic, then science reasoning.
        </p>
      </header>

      <div className="pub-stats three">
        <div><b>{count}</b><span>free questions here</span></div>
        <a href="/aku-test/pattern"><b>{all}</b><span>MCQs in the test, see the pattern</span></a>
        <div><b>{NEG_MARK}</b><span>off for a wrong answer in section 1</span></div>
      </div>

      {sets.map((set, i) => set.length > 0 && (
        <section key={i}>
          <h2 className="with-mark"><PubMark subject="Mathematics" size="sm" />Maths reasoning, set {i + 1}</h2>
          <QuizDeck questions={set.flatMap((m) => m.samples)} title={set.map((m) => m.c).slice(0, 2).join(", ") + " and more"} more={{ label: `Practice all ${size} AKU MCQs`, href: start }} />
          <p className="note">Topics in this set: {set.map((m) => m.c).join(", ")}.</p>
        </section>
      ))}

      {science.length > 0 && (
        <section>
          <h2>Science reasoning</h2>
          <QuizDeck questions={science} title="Biology, Chemistry and Physics" more={{ label: `Practice all ${size} AKU MCQs`, href: start }} />
        </section>
      )}
      <p className="note">Next: the <a href="/aku-test/pattern">AKU test pattern</a>, the <a href="/aku-test">AKU question bank</a> or <a href="/guides/mdcat-vs-nums-vs-aku">MDCAT vs NUMS vs AKU</a>.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q}><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
