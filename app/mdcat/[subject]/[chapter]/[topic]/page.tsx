import { notFound } from "next/navigation";
import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import QuizDeck from "@/components/public/QuizDeck";
import { faqData, ld, papers, subjectBySlug } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { topicPath, topics, topicsOf } from "@/lib/topics";
import { signupHref } from "@/lib/exams";
import "../../../../landing-new.css";
import "../../../../public.css";

/* A topic page: one part of a big chapter that students search for by its own name ("digestive system MCQs"). Its
   questions are not shown on any chapter page. Content and question choice: lib/topics.ts and lib/topic-match.json. */
export const dynamicParams = false;
export const generateStaticParams = () => topics.map((t) => ({ subject: t.subject.slug, chapter: t.chapter.slug, topic: t.slug }));

type Params = Promise<{ subject: string; chapter: string; topic: string }>;
const find = async (params: Params) => {
  const p = await params;
  return topics.find((t) => t.subject.slug === p.subject && t.chapter.slug === p.chapter && t.slug === p.topic) ?? null;
};

const oldest = Math.min(...papers.map((p) => p.year));
const newest = Math.max(...papers.map((p) => p.year));
const span = `the ${papers.length} UHS MDCAT papers from ${oldest} to ${newest}`;
const lower = (s: string) => (s === "SHM" ? s : s.toLowerCase());

export async function generateMetadata({ params }: { params: Params }) {
  const t = await find(params);
  if (!t) return {};
  return pageMeta({
    title: `${t.name} MCQs with answers | MDCAT ${t.subject.name}`,
    description: `Free MDCAT ${t.name.toLowerCase()} MCQs (${t.aka.map(lower).join(", ")}) with answers and explanations. ${t.inPapers} questions on this topic came in ${span}.`,
    path: topicPath(t),
  });
}

export default async function TopicPage({ params }: { params: Params }) {
  const t = await find(params);
  if (!t) notFound();
  const s = subjectBySlug(t.subject.slug)!;
  const chapterHref = `/mdcat/${s.slug}/${t.chapter.slug}`;
  const trail = [
    { name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: s.name, href: `/mdcat/${s.slug}` },
    { name: t.chapter.name, href: chapterHref }, { name: t.name, href: topicPath(t) },
  ];
  const siblings = topicsOf(t.subject.slug, t.chapter.slug).filter((x) => x !== t);
  const elsewhere = topics.filter((x) => x.subject.slug === t.subject.slug && x.chapter.slug !== t.chapter.slug);
  const faqs = [
    { q: `How many ${t.name.toLowerCase()} MCQs come in the MDCAT?`,
      a: `${t.inPapers} questions on ${t.name.toLowerCase()} came in ${span}, and the topic was asked in ${t.years.length} of them. In the MDCAT syllabus it is part of ${t.chapter.name}, in the ${s.name} section of ${s.count} MCQs.` },
    { q: `Which chapter is ${t.name.toLowerCase()} in?`,
      a: `${t.name} is part of ${t.chapter.name} in the MDCAT ${s.name} syllabus. Students also search for it as ${t.aka.map(lower).join(" or ")}.` },
    { q: `Where can I practice ${t.name.toLowerCase()} MCQs with answers?`,
      a: `This page has ${t.samples.length} free MCQs on ${t.name.toLowerCase()} with answers and explanations. The full bank has ${t.total} questions on it, and a free account opens 100 questions across the syllabus.` },
  ];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <PubMark subject={s.name} size="lg" />
        <h1>{t.name} MCQs<br /><span>for MDCAT {s.name}</span></h1>
        <p className="lede">
          {t.name} is part of <a href={chapterHref}>{t.chapter.name}</a> and covers {t.covers}.
          Below are <b>{t.samples.length} MCQs with answers and explanations</b> and the points to know before you start.
        </p>
        <div className="pub-acts">
          <a className="x3-btn x3-blue" href={signupHref({ area: "medical", exam: "mdcat" })}>Practice this topic free</a>
        </div>
      </header>

      <div className="pub-stats three">
        <div><b>{t.total}</b><span>MCQs on this topic in the bank</span></div>
        <a href="/mdcat/past-papers"><b>{t.inPapers}</b><span>asked in UHS papers {oldest} to {newest}</span></a>
        <div><b>{t.years.length} of {papers.length}</b><span>papers had a question on it</span></div>
      </div>

      <h2>Try {t.samples.length} questions</h2>
      <QuizDeck questions={t.samples} title={`${t.name} · ${s.name}`} more={{ label: `Practice all ${t.total} ${t.name.toLowerCase()} MCQs`, href: signupHref({ area: "medical", exam: "mdcat" }) }} />

      <section className="cn" aria-label={`${t.name} key points`}>
        <h2>{t.name} in short</h2>
        <div className="cn-grid">
          <article className="cn-wide">
            <ul>{t.points.map((p) => <li key={p}>{p}</li>)}</ul>
          </article>
        </div>
      </section>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((x) => <details key={x.q}><summary>{x.q}</summary><p>{x.a}</p></details>)}
      </div>
      <p className="note">The whole chapter, with its own questions and notes, is on the <a href={chapterHref}>{t.chapter.name} MCQs</a> page. See also the <a href="/mdcat/past-papers">past papers with answers</a> and the <a href="/mdcat/syllabus">MDCAT syllabus</a>.</p>

      <h2>More {s.name} topics</h2>
      <div className="pub-grid">
        <a className="tile" href={chapterHref}><b>{t.chapter.name}</b><em>the whole chapter</em></a>
        {[...siblings, ...elsewhere].map((x) => (
          <a key={x.slug} className="tile" href={topicPath(x)}><b>{x.name}</b><em>{x.total} MCQs</em></a>
        ))}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
