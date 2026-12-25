import { notFound } from "next/navigation";
import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import QuizDeck from "@/components/public/QuizDeck";
import StudyDeck from "@/components/public/StudyDeck";
import { faqData, ld, papers, subjectBySlug } from "@/lib/public";
import { firstFit, pageMeta, titleFits } from "@/lib/public-meta";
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
/* "Cell organelles" -> "cell organelles", but "DNA replication", "SHM" and names such as "Ohm's law" keep their capitals. */
const lower = (s: string) => (/^[A-Z][a-z]/.test(s) && !/^(Mendel|Coulomb|Ohm)/.test(s) ? s[0]!.toLowerCase() + s.slice(1) : s);

export async function generateMetadata({ params }: { params: Params }) {
  const t = await find(params);
  if (!t) return {};
  return pageMeta({
    title: [`${t.name} MCQs for MDCAT ${t.subject.name}, with Answers`, `${t.name} MCQs for MDCAT ${t.subject.name}`, `${t.name} MCQs for MDCAT`].find(titleFits) ?? `${t.name} MCQs`,
    // The longest wording that Google shows in full: with the other names the topic goes by when they fit.
    description: firstFit([
      `${t.inPapers} ${lower(t.name)} questions came in ${span}. Solve ${t.samples.length} free MDCAT MCQs on ${t.aka.join(", ")}, each with a full explanation.`,
      `${t.inPapers} ${lower(t.name)} questions came in the ${papers.length} UHS papers since ${oldest}. Solve ${t.samples.length} free MDCAT MCQs on ${t.aka.join(", ")}, each explained.`,
      `${t.inPapers} ${lower(t.name)} questions came in the ${papers.length} UHS MDCAT papers since ${oldest}. Solve ${t.samples.length} free MCQs, each with a full explanation.`,
      `Solve ${t.samples.length} free MDCAT ${lower(t.name)} MCQs, each with a full explanation. ${t.inPapers} came in UHS papers since ${oldest}.`,
    ]),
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
    { q: `How many ${lower(t.name)} MCQs come in the MDCAT?`,
      a: `${t.inPapers} questions on ${lower(t.name)} came in ${span}, and the topic was asked in ${t.years.length} of them. In the MDCAT syllabus it is part of ${t.chapter.name}, in the ${s.name} section of ${s.count} MCQs.` },
    { q: `Which chapter is ${lower(t.name)} in?`,
      a: `${t.name} is part of ${t.chapter.name} in the MDCAT ${s.name} syllabus. It also covers ${t.aka.join(" and ")}.` },
    { q: `Where can I practice ${lower(t.name)} MCQs with answers?`,
      a: `This page has ${t.samples.length} free MCQs on ${lower(t.name)} with answers and explanations. The full bank has ${t.total} questions on it, and a free account gets 7 days of full access, then 100 free questions across the syllabus.` },
  ];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <PubMark subject={s.name} size="lg" />
        <h1>{t.name} MCQs{" "}<br /><span>for MDCAT {s.name}</span></h1>
      </header>

      <StudyDeck
        title={`${t.name} in numbers`}
        facts={[
          { n: t.total, label: "MCQs in the bank" },
          { n: t.inPapers, label: `Asked in UHS papers, ${oldest} to ${newest}`, href: "/mdcat/past-papers" },
          { n: `${t.years.length} of ${papers.length}`, label: "Papers with a question on it" },
        ]}
        cta={{ label: "Start practicing free", href: signupHref({ area: "medical", exam: "mdcat" }) }}
        links={[
          { label: `${t.chapter.name}, whole chapter`, href: chapterHref },
          { label: "Past papers with answers", href: "/mdcat/past-papers" },
          { label: "MDCAT syllabus", href: "/mdcat/syllabus" },
        ]}
      >
        <QuizDeck questions={t.samples} title={`${t.name} · ${s.name}`} more={{ label: `Practice more ${lower(t.name)} MCQs`, href: signupHref({ area: "medical", exam: "mdcat" }) }} />
      </StudyDeck>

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
        {faqs.map((x) => <details key={x.q} open><summary>{x.q}</summary><p>{x.a}</p></details>)}
      </div>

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
