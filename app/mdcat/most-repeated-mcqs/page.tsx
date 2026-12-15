import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import PaperDeck from "@/components/public/PaperDeck";
import { signupHref } from "@/lib/exams";
import { data, faqData, ld, mdcat, mdcatSize, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { paper as split, site } from "@/lib/site";
import "../../landing-new.css";
import "../../public.css";
import "../../tools.css";

/* "Most repeated" and "important" MCQs, answered with what can be shown: the chapters the last UHS paper drew most of
   its questions from, per subject, with free questions from the top chapters. Exact questions rarely repeat; the
   topics do, and the page says so. */
const p = data.paper;
const top = subjects.map((s) => {
  const rows = (p.chapters[s.name] ?? []).slice(0, 5).map((r) => ({ ...r, c: s.chapters.find((c) => c.name === r.chapter) })).filter((r) => r.c);
  return { s, rows, questions: rows.slice(0, 3).flatMap((r) => r.c!.samples.slice(0, 2)) };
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
  const colour = Object.fromEntries(split.map((x) => [x.subject, x.solid]));
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MDCAT most repeated MCQs{" "}<br /><span>the chapters tested most, by subject</span></h1>
        <p className="lede">
          Questions change every year, but the heavy chapters stay heavy. These are the chapters the <b>UHS MDCAT {p.year} paper</b> drew the most questions from, with free MCQs from each.
        </p>
      </header>

      {/* One player with a tab per subject (2026-12-12): replaces a small player under each subject's chapter grid. */}
      <div className="pp-deck">
        <PaperDeck all="All subjects" groups={top.filter((x) => x.questions.length).map((x) => ({ name: x.s.name, qs: x.questions }))} title="Questions from the most tested chapters" more={{ label: "Practice every chapter free", href: start }} />
      </div>

      <h2>Most tested chapters in the {p.year} paper</h2>
      <div className="mr-cols">
        {top.map(({ s, rows }) => {
          const most = rows[0]?.n ?? 1;
          return (
            <section key={s.slug} className="tl-bars x3-card mr-sub">
              <h3 className="with-mark"><PubMark subject={s.name} size="sm" />{s.name}<a href={`/mdcat/${s.slug}`}>{s.count} in the paper</a></h3>
              {rows.map((r) => (
                <div key={r.chapter} className="tl-bar" style={{ "--c": colour[s.name] } as React.CSSProperties}>
                  <a href={`/mdcat/${s.slug}/${r.c!.slug}`}>{r.chapter}</a>
                  <em>{r.n}</em>
                  <span><i style={{ width: `${(r.n / most) * 100}%` }} /></span>
                </div>
              ))}
            </section>
          );
        })}
      </div>
      <p className="note">Counts are from the <a href="/mdcat/past-paper-2026">UHS MDCAT {p.year} paper analysis</a>. See the <a href="/mdcat/chapter-wise-weightage">chapter-wise weightage over every UHS paper</a>, the <a href="/mdcat/syllabus">full syllabus</a> or sit the <a href="/mdcat/mock-test">free mock test</a>. Every topic, subject by subject: {subjects.map((s, i) => <span key={s.slug}>{i ? ", " : ""}<a href={`/mdcat/most-repeated-mcqs/${s.slug}`}>{s.name}</a></span>)}, and the <a href="/mdcat/important-topics">important topics</a> list.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
