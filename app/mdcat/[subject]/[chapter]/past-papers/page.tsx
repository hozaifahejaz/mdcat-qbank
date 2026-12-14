import { notFound } from "next/navigation";
import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import PaperDeck from "@/components/public/PaperDeck";
import { chapterPapers, chapterPapersPath, repeatedTopics } from "@/lib/chapter-papers";
import { signupHref } from "@/lib/exams";
import { abs, faqData, ld, subjectBySlug, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../../../../landing-new.css";
import "../../../../public.css";

/* One chapter across every past paper the site has solved (2026-12-07): all its questions in one player, how many each
   paper asked, and the ideas that came back year after year. Answers searches like "stoichiometry MDCAT past papers"
   and "most repeated MCQs on enzymes", the largest block of pages on the sites that rank for them. */
export const dynamicParams = false;
const minIndexed = 12;
export const generateStaticParams = () =>
  subjects.flatMap((s) => s.chapters.filter((c) => chapterPapers(s.name, c.name).length > 0).map((c) => ({ subject: s.slug, chapter: c.slug })));

type Params = Promise<{ subject: string; chapter: string }>;
const find = async (params: Params) => {
  const p = await params;
  const s = subjectBySlug(p.subject);
  const c = s?.chapters.find((x) => x.slug === p.chapter);
  if (!s || !c) return null;
  const list = chapterPapers(s.name, c.name);
  if (!list.length) return null;
  const n = list.reduce((t, x) => t + x.qs.length, 0);
  const years = list.map((x) => x.year);
  return { s, c, list, n, from: Math.min(...years), to: Math.max(...years) };
};

export async function generateMetadata({ params }: { params: Params }) {
  const f = await find(params);
  if (!f) return {};
  return pageMeta({
    title: [`${f.c.name} MDCAT Past Papers: ${f.n} Solved MCQs`, `${f.c.name} Past Papers: ${f.n} MDCAT MCQs`, `${f.c.name} MDCAT Past Papers`].find((t) => t.length <= 60) ?? `${f.c.name} Past Papers`,
    description: `Every ${f.c.name.toLowerCase()} question from ${f.list.length} MDCAT past papers (${f.from} to ${f.to}), solved with full explanations, plus the ideas asked again and again. Free, no sign-up.`,
    path: chapterPapersPath(f.s.slug, f.c.slug),
    /* A handful of questions makes a thin page next to the chapter's own: keep it for students, out of search. */
    index: f.n >= minIndexed,
  });
}

export default async function ChapterPapers({ params }: { params: Params }) {
  const f = await find(params);
  if (!f) notFound();
  const { s, c, list, n, from, to } = f;
  const path = chapterPapersPath(s.slug, c.slug);
  const trail = [
    { name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: s.name, href: `/mdcat/${s.slug}` },
    { name: c.name, href: `/mdcat/${s.slug}/${c.slug}` }, { name: "Past papers", href: path },
  ];
  const repeated = repeatedTopics(list);
  const top = repeated.slice(0, 12);
  const bodies = [...new Set(list.map((x) => x.body))];
  const groups = bodies.map((b) => ({ name: b, qs: list.filter((x) => x.body === b).flatMap((x) => x.qs) }));
  const most = [...list].sort((a, b) => b.qs.length - a.qs.length)[0]!;
  const others = s.chapters.filter((x) => x !== c && chapterPapers(s.name, x.name).length > 0);
  const faqs = [
    { q: `How many ${c.name} MCQs came in MDCAT past papers?`, a: `${n} across the ${list.length} papers on this page, from ${from} to ${to}. The most in one paper was ${most.qs.length}, in ${most.label}.` },
    ...(top.length ? [{ q: `Which ${c.name} topics are asked most often?`, a: `The ideas that came back in the most papers: ${top.slice(0, 5).map((t) => `${t.topic} (${t.papers.length} papers)`).join(", ")}.` }] : []),
    { q: "Are these the real past paper questions?", a: "Each one is the question the paper asked, rewritten in our own words with the same idea, our own worked answer and a full explanation. Questions the testing body cancelled are left out." },
    { q: `Is ${c.name} still in the MDCAT syllabus?`, a: `Yes. ${c.name} is a chapter of the current MDCAT ${s.name} syllabus, so its past questions are still good practice.` },
  ];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <PubMark subject={s.name} size="lg" />
        <h1>{c.name} past papers{" "}<br /><span>MDCAT {s.name}, {n} solved MCQs</span></h1>
        <p className="lede">Every {c.name.toLowerCase()} question from {list.length} MDCAT {list.length === 1 ? "paper" : "papers"}, {from} to {to}, each with a full explanation.</p>
      </header>

      <PaperDeck all="All papers" groups={groups} title={`${c.name} past papers`} more={{ label: `Practice all ${c.total.toLocaleString("en-GB")} ${c.name} MCQs`, href: signupHref({ area: "medical", exam: "mdcat" }) }} />

      {top.length > 0 && (
        <>
          <h2>Asked again and again</h2>
          <table className="pub-table">
            <thead><tr><th>Idea</th><th className="n">Papers</th><th>Asked in</th></tr></thead>
            <tbody>
              {top.map((t) => <tr key={t.topic}><td>{t.topic}</td><td className="n">{t.papers.length}</td><td>{t.papers.join(", ")}</td></tr>)}
            </tbody>
          </table>
        </>
      )}

      <h2>Questions per paper</h2>
      <table className="pub-table">
        <thead><tr><th>Paper</th><th className="n">{c.name}</th></tr></thead>
        <tbody>
          {list.map((x) => <tr key={x.label}><td><a href={x.path}>{x.label}</a></td><td className="n">{x.qs.length}</td></tr>)}
        </tbody>
      </table>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((x) => <details key={x.q} open><summary>{x.q}</summary><p>{x.a}</p></details>)}
      </div>
      <p className="note">Next: the <a href={`/mdcat/${s.slug}/${c.slug}`}>{c.name} MCQs and notes</a>, all <a href={`/mdcat/${s.slug}/past-papers`}>{s.name} past papers</a>, or a <a href="/mdcat/mock-test">free mock test</a>.</p>

      {others.length > 0 && (
        <>
          <h2>Other {s.name} chapters</h2>
          <div className="pub-grid">
            {others.map((x) => <a key={x.slug} className="tile" href={chapterPapersPath(s.slug, x.slug)}><b>{x.name}</b><em>past papers</em></a>)}
          </div>
        </>
      )}
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld({
        "@context": "https://schema.org", "@type": "LearningResource", name: `${c.name} MDCAT past papers`, url: abs(path),
        learningResourceType: "Practice questions", educationalLevel: "FSc / pre-medical", inLanguage: "en",
        about: { "@type": "Thing", name: `${s.name}: ${c.name}` }, isAccessibleForFree: true,
      })} />
    </Shell>
  );
}
