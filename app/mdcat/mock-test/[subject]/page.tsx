import { notFound } from "next/navigation";
import Shell from "@/components/public/Shell";
import MiniMock from "@/components/public/MiniMock";
import { chapterPage, data, faqData, ld, mdcat, subjectBySlug, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { paper, site } from "@/lib/site";
import { ToolHead, ToolHero } from "@/components/public/Drawn";
import "../../../landing-new.css";
import "../../../public.css";
import "../../../tools.css";

/* One subject's free mock test (/mdcat/mock-test/biology and the rest): a short timed paper drawn at random from that
   subject's sample questions on every chapter page, one minute per MCQ like the real paper. */
const size: Record<string, number> = { Biology: 30, Chemistry: 25, Physics: 25, English: 20, "Logical Reasoning": 15 };

export const dynamicParams = false;
export function generateStaticParams() {
  return subjects.map((s) => ({ subject: s.slug }));
}

type Props = { params: Promise<{ subject: string }> };

export async function generateMetadata({ params }: Props) {
  const s = subjectBySlug((await params).subject)!;
  const n = size[s.name] ?? 20;
  return pageMeta({
    title: `MDCAT ${s.name} Mock Test Online ${site.season} (Free, Timed)`,
    description: `Free online MDCAT ${s.name} mock test: ${n} MCQs in ${n} minutes from every ${s.name} chapter, no sign-up. Get your score and every answer explained.`,
    path: `/mdcat/mock-test/${s.slug}`,
  });
}

export default async function SubjectMock({ params }: Props) {
  const s = subjectBySlug((await params).subject);
  if (!s) notFound();
  const n = size[s.name] ?? 20;
  const colour = paper.find((x) => x.subject === s.name)?.solid ?? "var(--x-blue)";
  const questions = s.chapters.flatMap((c) => c.samples).map(({ id, stem, figure, options, answer, why }) => ({ id, topic: "", stem, figure, options, answer, why, wrong: {} }));
  const pool = [{ subject: s.name, count: Math.min(n, questions.length), colour, questions }];
  const others = subjects.filter((x) => x.slug !== s.slug);
  const weights = (data.paper.chapters[s.name] ?? []).filter((c) => c.n > 0);
  const faqs = [
    { q: `Is this MDCAT ${s.name} mock test free?`, a: `Yes, and it needs no account. Each start draws a new set of ${n} questions from all ${s.chapters.length} ${s.name} chapters on the syllabus.` },
    { q: `How many ${s.name} MCQs are in the real MDCAT?`, a: `${s.count} of the ${mdcat.mcqs} MCQs. The paper gives one minute per MCQ, and this mock keeps that pace.` },
    { q: "Is there negative marking?", a: "No. The MDCAT has no negative marking, so answer every question, and this mock scores the same way." },
    { q: `How do I find my weak ${s.name} chapters?`, a: `After the mock, read the explanation for each question you missed, then practice those chapters on the ${s.name} page, which lists every chapter with free MCQs.` },
  ];
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Mock test", href: "/mdcat/mock-test" }, { name: s.name, href: `/mdcat/mock-test/${s.slug}` }];
  return (
    <Shell trail={trail} plain={false}>
      <div className="tl">
        <ToolHero kicker="No sign-up · answers explained" title={`MDCAT ${s.name}`} accent="mock test" left="stopwatch" right="target"
          sub={<><b>{n} {s.name} MCQs in {n} minutes</b>, from every chapter. See your score and every answer explained at the end.</>} />

        <MiniMock pool={pool} minutes={n} fullMcqs={s.count} fullLabel={`In the real paper's ${s.name} section`} note={`One minute per MCQ, like the real paper. ${s.name} is ${s.count} of the ${mdcat.mcqs} MCQs. No negative marking.`} />

        {/* What only this subject's page can say: where its marks came from in the last paper, chapter by chapter,
            each linked to its practice page. */}
        {weights.length > 0 && (
          <section className="tl-sec">
            <ToolHead title={`Where the ${s.name} marks came from in ${data.paper.year}`} />
            <p className="tl-note">The {data.paper.year} paper&apos;s {weights.reduce((t, c) => t + c.n, 0)} {s.name} MCQs, by chapter. The mock draws from every chapter, so practice the top few first.</p>
            <ul className="tl-list">
              {weights.map((c) => {
                const href = chapterPage(s.name, c.chapter);
                return <li key={c.chapter}>{href ? <a href={href}>{c.chapter}</a> : c.chapter}: <b>{c.n}</b> MCQ{c.n === 1 ? "" : "s"}</li>;
              })}
            </ul>
          </section>
        )}

        <section className="tl-sec">
          <ToolHead title="Questions" />
          <div className="pub-faq">
            {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
          </div>
          <p className="tl-note">Other subjects: {others.map((x, i) => <span key={x.slug}>{i ? ", " : ""}<a href={`/mdcat/mock-test/${x.slug}`}>{x.name} mock test</a></span>)}. For the whole paper, try the <a href="/mdcat/mock-test">mixed mock</a> or the <a href="/mdcat/full-mock-test">full-length mock</a> ({mdcat.mcqs} MCQs). To study first, open the <a href={`/mdcat/${s.slug}`}>{s.name} chapters</a>.</p>
        </section>
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
