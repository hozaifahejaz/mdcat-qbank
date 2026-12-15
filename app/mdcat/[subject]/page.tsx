import { notFound } from "next/navigation";
import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import QuizDeck from "@/components/public/QuizDeck";
import StudyDeck from "@/components/public/StudyDeck";
import { topicPath, topics } from "@/lib/topics";
import { signupHref } from "@/lib/exams";
import { data, faqData, ld, mdcat, subjectBySlug, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { site } from "@/lib/site";
import "../../landing-new.css";
import "../../public.css";

export const dynamicParams = false;
export const generateStaticParams = () => subjects.map((s) => ({ subject: s.slug }));

export async function generateMetadata({ params }: { params: Promise<{ subject: string }> }) {
  const s = subjectBySlug((await params).subject);
  if (!s) return {};
  return pageMeta({
    title: `MDCAT ${s.name} MCQs ${site.season}: All ${s.chapters.length} Chapters`,
    description: `MDCAT ${s.name} MCQs by chapter with answers and explanations. ${s.name} is ${s.count} of the ${mdcat.mcqs} questions in the paper. Free samples for all ${s.chapters.length} chapters.`,
    path: `/mdcat/${s.slug}`,
  });
}

export default async function Subject({ params }: { params: Promise<{ subject: string }> }) {
  const s = subjectBySlug((await params).subject);
  if (!s) notFound();
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: s.name, href: `/mdcat/${s.slug}` }];
  /* Ten mixed questions: the first sample of each chapter in syllabus order, so the set spans the subject. */
  const mixed = s.chapters.filter((c) => c.samples.length).slice(0, 10).map((c) => c.samples[0]!);
  const heavy = (data.paper.chapters[s.name] ?? []).slice(0, 4);
  const inPaper = (name: string) => data.paper.chapters[s.name]?.find((x) => x.chapter === name)?.n ?? 0;
  const faqs = [
    { q: `How many ${s.name} MCQs are in the MDCAT?`, a: `${s.name} has ${s.count} of the ${mdcat.mcqs} MCQs, which is ${Math.round((s.count / mdcat.mcqs) * 100)}% of the paper. Each carries one mark and there is no negative marking.` },
    ...(heavy.length ? [{ q: `Which ${s.name} chapters are most important for MDCAT?`, a: `In the UHS MDCAT ${data.paper.year} paper the most tested ${s.name} chapters were ${heavy.map((h) => `${h.chapter} (${h.n})`).join(", ")}. Every chapter on the syllabus can be tested, so cover all ${s.chapters.length}.` }] : []),
    { q: `Where can I practice MDCAT ${s.name} MCQs chapter wise?`, a: `Each of the ${s.chapters.length} chapters on this page opens free sample MCQs with answers and explanations. The full bank has ${s.total.toLocaleString("en-GB")} ${s.name} MCQs sorted by chapter, and a free account opens 100 questions.` },
  ];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <PubMark subject={s.name} size="lg" />
        <h1>MDCAT {s.name} MCQs{" "}<br /><span>by chapter</span></h1>
      </header>

      <div className="pub-grid">
        {s.chapters.map((c) => (
          <a key={c.slug} className="tile" href={`/mdcat/${s.slug}/${c.slug}`}>
            <b>{c.name}</b>
            <em>{c.total} MCQs{inPaper(c.name) > 0 ? ` · ${inPaper(c.name)} in the ${data.paper.year} paper` : ""}</em>
          </a>
        ))}
      </div>


      {topics.some((t) => t.subject.slug === s.slug) && (
        <>
          <h2>{s.name} MCQs by topic</h2>
          <div className="pub-grid">
            {topics.filter((t) => t.subject.slug === s.slug).map((t) => (
              <a key={t.slug} className="tile" href={topicPath(t)}><b>{t.name}</b><em>{t.chapter.name}</em></a>
            ))}
          </div>
        </>
      )}

      {mixed.length > 0 && (
        <>
          <h2>Try {mixed.length} mixed {s.name} MCQs</h2>
          <StudyDeck
            title={`MDCAT ${s.name} in numbers`}
            facts={[
              { n: `${s.count} of ${mdcat.mcqs}`, label: "Questions in the paper" },
              { n: s.chapters.length, label: "Chapters in the syllabus", href: "/mdcat/syllabus" },
              { n: s.total.toLocaleString("en-GB"), label: "MCQs in the bank" },
            ]}
            cta={{ label: `Practice ${s.name} free`, href: signupHref({ area: "medical", exam: "mdcat" }) }}
            links={[
              { label: `${s.name} past papers by chapter`, href: `/mdcat/${s.slug}/past-papers` },
              { label: `${s.name} mock test`, href: `/mdcat/mock-test/${s.slug}` },
              ...(s.slug === "physics" ? [{ label: "Physics formula sheet", href: "/mdcat/physics-formula-sheet" }] : []),
              { label: "Past papers with answers", href: "/mdcat/past-papers" },
            ]}
          >
            <QuizDeck questions={mixed} title={`MDCAT ${s.name} · mixed`} more={{ label: `Practice all ${s.total.toLocaleString("en-GB")} ${s.name} MCQs`, href: signupHref({ area: "medical", exam: "mdcat" }) }} />
          </StudyDeck>
        </>
      )}

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((x) => <details key={x.q} open><summary>{x.q}</summary><p>{x.a}</p></details>)}
      </div>

      <h2>Other subjects</h2>
      <div className="pub-grid">
        {subjects.filter((x) => x.slug !== s.slug).map((x) => (
          <a key={x.slug} className="tile" href={`/mdcat/${x.slug}`}><span className="tl"><PubMark subject={x.name} size="sm" /><b>{x.name}</b></span><em>{x.count} in the paper</em></a>
        ))}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
