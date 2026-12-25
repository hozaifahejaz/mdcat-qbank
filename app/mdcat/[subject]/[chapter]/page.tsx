import { notFound } from "next/navigation";
import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import QuizDeck from "@/components/public/QuizDeck";
import StudyDeck from "@/components/public/StudyDeck";
import Notes from "@/components/public/Notes";
import { data, faqData, ld, abs, papers, subjectBySlug, subjects } from "@/lib/public";
import { firstFit, pageMeta, titleFits } from "@/lib/public-meta";
import { noteFor } from "@/lib/notes";
import { topicPath, topicsOf } from "@/lib/topics";
import "../../../landing-new.css";
import "../../../public.css";
import { signupHref } from "@/lib/exams";
import { chapterPapers, chapterPapersPath } from "@/lib/chapter-papers";

export const dynamicParams = false;
export const generateStaticParams = () => subjects.flatMap((s) => s.chapters.map((c) => ({ subject: s.slug, chapter: c.slug })));

type Params = Promise<{ subject: string; chapter: string }>;
const find = async (params: Params) => {
  const p = await params;
  const s = subjectBySlug(p.subject);
  const c = s?.chapters.find((x) => x.slug === p.chapter);
  return s && c ? { s, c, inPaper: data.paper.chapters[s.name]?.find((x) => x.chapter === c.name)?.n ?? 0 } : null;
};

/* One line on how much of the UHS paper this chapter carried: the fact a student most wants before choosing what to
   revise, and one no other page states in these words. */
const paperLine = (n: number, subject: string) =>
  n > 0 ? `${n} ${n === 1 ? "question" : "questions"} in the ${subject} section of the UHS MDCAT ${data.paper.year} paper came from this chapter.` : "";

const list = (a: string[]) => (a.length > 1 ? `${a.slice(0, -1).join(", ")} and ${a.at(-1)}` : a[0] ?? "");

/* The search description: the counts a student weighs before clicking (how often the chapter came in the solved UHS
   papers, how many questions are free here, the bank's size), so Google shows it instead of copying the first question. */
function chapterDescription(subject: string, chapter: string, free: number, total: number, aka: string[]) {
  const years = papers.map((p) => p.chapters[subject]?.find((x) => x.chapter === chapter)?.n ?? 0).filter((n) => n > 0);
  const asked = years.reduce((t, n) => t + n, 0);
  const name = /^[A-Z][a-z]/.test(chapter) ? chapter[0]!.toLowerCase() + chapter.slice(1) : chapter;
  const q = asked === 1 ? "question" : "questions";
  const past = asked ? `${asked} ${name} ${q} came in ${years.length} UHS MDCAT papers, ${papers.at(-1)!.year} to ${papers[0]!.year}. ` : "";
  const brief = asked ? `${asked} ${q} came in ${years.length} UHS MDCAT papers since ${papers.at(-1)!.year}. ` : "";
  const also = aka.length ? ` Covers ${list(aka.slice(0, 2))}.` : "";
  const d = `Solve ${free} free with full explanations, then ${total} in the full bank.`;
  return firstFit([past + d + also, past + d, brief + d + also, brief + d, d + also, d]);
}

export async function generateMetadata({ params }: { params: Params }) {
  const f = await find(params);
  if (!f) return {};
  const aka = f.c.aka;
  return pageMeta({
    /* The title starts with the page's heading, so Google keeps it instead of writing its own; the older names of the
       chapter follow when there is room. */
    title: [`${f.c.name} MCQs for MDCAT ${f.s.name}: ${aka.slice(0, 2).join(", ")}`, `${f.c.name} MCQs for MDCAT ${f.s.name}: ${aka[0]}`, `${f.c.name} MCQs for MDCAT ${f.s.name}, with Answers`, `${f.c.name} MCQs for MDCAT ${f.s.name}`, `${f.c.name} MCQs for MDCAT`].filter((t, i) => i > 1 || aka.length > i).find(titleFits) ?? `${f.c.name} MCQs for MDCAT`,
    description: chapterDescription(f.s.name, f.c.name, f.c.samples.length, f.c.total, aka),
    path: `/mdcat/${f.s.slug}/${f.c.slug}`,
  });
}

export default async function Chapter({ params }: { params: Params }) {
  const f = await find(params);
  if (!f) notFound();
  const { s, c, inPaper } = f;
  const trail = [
    { name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" },
    { name: s.name, href: `/mdcat/${s.slug}` }, { name: c.name, href: `/mdcat/${s.slug}/${c.slug}` },
  ];
  const heavy = (data.paper.chapters[s.name] ?? []).slice(0, 3);
  const note = noteFor(s.name, c.slug);
  const parts = topicsOf(s.slug, c.slug);
  /* This chapter in every solved UHS paper, newest first: how often it is tested over the years, not just last year. */
  const years = papers.map((p) => ({ year: p.year, n: p.chapters[s.name]?.find((x) => x.chapter === c.name)?.n ?? 0 })).filter((x) => x.n > 0);
  const allPapers = years.reduce((t, x) => t + x.n, 0);
  const sat = papers.filter((p) => p.chapters[s.name]?.length).length;
  const peak = Math.max(0, ...years.map((x) => x.n));
  const peakYears = years.filter((x) => x.n === peak).map((x) => String(x.year)).reverse();
  const pastHref = chapterPapers(s.name, c.name).length ? chapterPapersPath(s.slug, c.slug) : `/mdcat/${s.slug}/past-papers`;
  const faqs = [
    { q: `How many ${c.name} MCQs come in the MDCAT?`, a: inPaper > 0
      ? `${paperLine(inPaper, s.name)} The ${s.name} section has ${s.count} MCQs in all.`
      : `None of the UHS MDCAT ${data.paper.year} questions came from this chapter, but it is on the PMDC syllabus and can be tested in any year. The ${s.name} section has ${s.count} MCQs in all.` },
    { q: `Where can I practice ${c.name} MCQs with answers?`, a: `This page has ${c.samples.length} free MCQs with answers and explanations. The full bank has ${c.total} questions on ${c.name}, and a free account gets 7 days of full access, then 100 free questions across the syllabus.` },
    { q: `How often does ${c.name} come in MDCAT past papers?`, a: years.length
      ? `${allPapers} ${allPapers === 1 ? "question" : "questions"} in ${years.length === sat ? `all ${sat}` : `${years.length} of the ${sat}`} UHS MDCAT papers from ${papers.at(-1)!.year} to ${papers[0]!.year}, about ${Math.max(1, Math.round(allPapers / sat))} a paper. The most in one paper was ${peak}, in ${peakYears.length > 3 ? `${peakYears.length} papers` : list(peakYears)}.`
      : `No question in the UHS MDCAT papers from ${papers.at(-1)!.year} to ${papers[0]!.year} came from this chapter, but it is on the current syllabus and can be tested.` },
    ...(c.aka.length ? [{ q: `Are ${list(c.aka)} MCQs part of ${c.name}?`, a: `Yes. The MDCAT syllabus files ${list(c.aka)} under ${c.name}, so MCQs on ${c.aka.length > 1 ? "these topics" : "this topic"} are in this chapter of the bank. Older FSc books and academy notes list ${c.aka.length > 1 ? "them" : "it"} under ${c.aka.length > 1 ? "their" : "its"} own name.` }] : []),
    ...(heavy.length ? [{ q: `Which ${s.name} chapters carry the most marks?`, a: `In the UHS MDCAT ${data.paper.year} paper the most tested ${s.name} chapters were ${heavy.map((h) => `${h.chapter} (${h.n})`).join(", ")}.` }] : []),
  ];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <PubMark subject={s.name} size="lg" />
        <h1>{c.name} MCQs{" "}<br /><span>for MDCAT {s.name}</span></h1>
      </header>

      <StudyDeck
        title={`${c.name} in numbers`}
        facts={[
          { n: c.total, label: "MCQs in the bank" },
          { n: inPaper, label: `In the ${data.paper.year} paper`, href: inPaper > 0 ? `/mdcat/past-paper-${data.paper.year}` : undefined },
          { n: allPapers, label: `In ${years.length} past ${years.length === 1 ? "paper" : "papers"} since ${papers.at(-1)!.year}`, href: pastHref },
        ]}
        cta={{ label: "Start practicing free", href: signupHref({ area: "medical", exam: "mdcat" }) }}
        links={[
          { label: "Past paper questions", href: pastHref },
          { label: "Free MDCAT mock test", href: "/mdcat/mock-test" },
          { label: "MDCAT syllabus", href: "/mdcat/syllabus" },
          { label: "Aggregate calculator", href: "/mdcat/aggregate-calculator" },
        ]}
      >
        <QuizDeck questions={c.samples} title={`${c.name} · ${s.name}`} more={{ label: `Practice more ${c.name} MCQs`, href: signupHref({ area: "medical", exam: "mdcat" }) }} />
      </StudyDeck>

      {note && <Notes note={note} chapter={c.name} />}

      {parts.length > 0 && (
        <>
          <h2>Practice by topic</h2>
          <div className="pub-grid">
            {parts.map((x) => (
              <a key={x.slug} className="tile" href={topicPath(x)}><b>{x.name} MCQs</b><em>{x.samples.length} free questions</em></a>
            ))}
          </div>
        </>
      )}

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((x) => <details key={x.q} open><summary>{x.q}</summary><p>{x.a}</p></details>)}
      </div>

      <h2>More {s.name} chapters</h2>
      <div className="pub-grid">
        {s.chapters.filter((x) => x !== c).map((x) => (
          <a key={x.slug} className="tile" href={`/mdcat/${s.slug}/${x.slug}`}><b>{x.name}</b><em>{x.total} MCQs</em></a>
        ))}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(quizData(c.name, s.name, `/mdcat/${s.slug}/${c.slug}`, c.samples))} />
    </Shell>
  );
}

/* The sample questions as a schema.org Quiz, so search engines can read them as practice questions. */
/* Question text for structured data: the bank's _{…} and ^{…} marks become plain characters. */
const plain = (t: string) => {
  let o = t, prev = "";
  while (o !== prev) { prev = o; o = o.replace(/_\{([^{}]*)\}/g, "$1").replace(/\^\{([^{}]*)\}/g, "^$1"); }
  // Block explanations (a table or list) read as plain sentences in the page's structured data.
  return o.split("\n").filter((l) => !/^\s*\|?\s*:?-{3,}/.test(l)).map((l) => l.trim().replace(/^\|\s*|\s*\|$/g, "").replace(/\s*\|\s*/g, ", ").replace(/^[-#>]+\s*/, "").replace(/\*\*/g, "")).filter(Boolean).join(" ");
};

function quizData(chapter: string, subject: string, path: string, qs: { stem: string; options: string[]; answer: number; why: string }[]) {
  return {
    "@context": "https://schema.org",
    "@type": "Quiz",
    name: `${chapter} MCQs for MDCAT`,
    url: abs(path),
    educationalLevel: "FSc / pre-medical",
    about: { "@type": "Thing", name: `${subject}: ${chapter}` },
    hasPart: qs.map((q) => ({
      "@type": "Question",
      eduQuestionType: "Multiple choice",
      text: plain(q.stem),
      suggestedAnswer: q.options.filter((_, i) => i !== q.answer).map((o) => ({ "@type": "Answer", text: plain(o) })),
      acceptedAnswer: { "@type": "Answer", text: plain(q.options[q.answer]), answerExplanation: { "@type": "Comment", text: plain(q.why) } },
    })),
  };
}
