import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import QuizDeck from "@/components/public/QuizDeck";
import { signupHref } from "@/lib/exams";
import { data, faqData, ld, mdcat, mdcatSize, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { site } from "@/lib/site";
import "../../landing-new.css";
import "../../public.css";

/* "Most repeated" and "important" MCQs, answered with what can be shown: the chapters the last UHS paper drew most of
   its questions from, per subject, with free questions from the top chapters. Exact questions rarely repeat; the
   topics do, and the page says so. */
const p = data.paper;
const top = subjects.map((s) => {
  const rows = (p.chapters[s.name] ?? []).slice(0, 5).map((r) => ({ ...r, c: s.chapters.find((c) => c.name === r.chapter) })).filter((r) => r.c);
  return { s, rows, questions: rows.slice(0, 3).flatMap((r) => r.c!.samples.slice(0, 1)) };
}).filter((x) => x.rows.length);
const best = top.flatMap((x) => x.rows.map((r) => ({ ...r, s: x.s }))).sort((a, b) => b.n - a.n).slice(0, 3);

export const metadata = pageMeta({
  title: `MDCAT Most Repeated MCQs ${site.season}: Important Topics by Subject`,
  description: `The most repeated and important MDCAT MCQ topics for ${site.season}, by subject: which chapters the ${p.year} paper tested most, with free MCQs, answers and explanations from each.`,
  path: "/mdcat/most-repeated-mcqs",
});

const faqs = [
  { q: "Which MDCAT MCQs are most repeated?", a: `Exact questions rarely repeat, but the same chapters are tested every year. In the UHS MDCAT ${p.year} paper the most tested chapters were ${best.map((b) => `${b.chapter} (${b.n} questions)`).join(", ")}.` },
  { q: "Which chapters are most important for MDCAT Biology?", a: `In the ${p.year} paper: ${(p.chapters.Biology ?? []).slice(0, 5).map((c) => `${c.chapter} (${c.n})`).join(", ")}. Biology is ${subjects[0]!.count} of the ${mdcat.mcqs} MCQs.` },
  { q: "Should I study only the important chapters?", a: "No. Any chapter on the syllabus can be tested, and the split between chapters changes each year. Cover every chapter once, then give the heavy chapters more practice." },
  { q: "Where can I get MDCAT important MCQs with answers?", a: `The free questions on this page come with answers and explanations. The bank has ${mdcatSize} MDCAT MCQs sorted by chapter, so you can practice the heavy chapters first.` },
];

export default function MostRepeated() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Most repeated MCQs", href: "/mdcat/most-repeated-mcqs" }];
  const start = signupHref({ area: "medical", exam: "mdcat" });
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MDCAT most repeated MCQs{" "}<br /><span>the chapters tested most, by subject</span></h1>
        <p className="lede">
          Questions change every year, but the heavy chapters stay heavy. These are the chapters the <b>UHS MDCAT {p.year} paper</b> drew the most questions from, with free MCQs from each.
        </p>
      </header>

      <div className="pub-stats three">
        {best.map((b) => <a key={b.chapter} href={`/mdcat/${b.s.slug}/${b.c!.slug}`}><b>{b.n}</b><span>{b.chapter}, {b.s.name}</span></a>)}
      </div>

      {top.map(({ s, rows, questions }) => (
        <section key={s.slug}>
          <h2 className="with-mark"><PubMark subject={s.name} size="sm" />{s.name}: most tested chapters</h2>
          <div className="pub-grid">
            {rows.map((r) => (
              <a key={r.chapter} className="tile" href={`/mdcat/${s.slug}/${r.c!.slug}`}><b>{r.chapter}</b><em>{r.n} in the {p.year} paper</em></a>
            ))}
            <a className="tile" href={`/mdcat/${s.slug}`}><b>All {s.name} chapters</b><em>{s.count} in the paper</em></a>
          </div>
          {questions.length > 0 && (
            <QuizDeck questions={questions} title={`Important ${s.name} MCQs`} more={{ label: `Practice all ${s.total.toLocaleString("en-GB")} ${s.name} MCQs`, href: start }} />
          )}
        </section>
      ))}
      <p className="note">Counts are from the <a href="/mdcat/past-paper-2026">UHS MDCAT {p.year} paper analysis</a>. See the <a href="/mdcat/chapter-wise-weightage">chapter-wise weightage over every UHS paper</a>, the <a href="/mdcat/syllabus">full syllabus</a> or sit the <a href="/mdcat/mock-test">free mock test</a>.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q}><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
