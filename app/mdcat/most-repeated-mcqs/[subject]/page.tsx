import { notFound } from "next/navigation";
import Shell from "@/components/public/Shell";
import PaperDeck from "@/components/public/PaperDeck";
import { signupHref } from "@/lib/exams";
import { faqData, ld, mdcat, subjects } from "@/lib/public";
import { pageMeta, titleFits } from "@/lib/public-meta";
import { firstYear, lastYear, repeated, repeatedOf, solved } from "@/lib/repeated";
import { site } from "@/lib/site";
import { topicPath } from "@/lib/topics";
import "../../../landing-new.css";
import "../../../public.css";

/* /mdcat/most-repeated-mcqs/<subject>: the topics and chapters of one subject that the UHS papers asked in the most
   years, each linked to its own page, with one question from each of the most repeated topics. */
export const dynamicParams = false;
export function generateStaticParams() {
  return subjects.map((s) => ({ subject: s.slug }));
}

type Props = { params: Promise<{ subject: string }> };

export async function generateMetadata({ params }: Props) {
  const r = repeatedOf((await params).subject)!;
  const top = r.topicRows.length ? r.topicRows.slice(0, 3).map((x) => x.t.name) : r.chapterRows.slice(0, 3).map((x) => x.c.name);
  return pageMeta({
    title: [`MDCAT ${r.s.name} Most Repeated MCQs and Topics (${solved.length} Papers)`, `MDCAT ${r.s.name} Most Repeated MCQs (${solved.length} Papers)`].find(titleFits) ?? `MDCAT ${r.s.name} Most Repeated MCQs`,
    description: `The ${r.s.name} topics UHS asked again and again, ${firstYear} to ${lastYear}: ${top.join(", ")} and more, counted from ${solved.length} solved papers, with free MCQs and answers.`,
    path: `/mdcat/most-repeated-mcqs/${r.s.slug}`,
  });
}

export default async function RepeatedSubject({ params }: Props) {
  const r = repeatedOf((await params).subject);
  if (!r) notFound();
  const { s, topicRows, chapterRows } = r;
  const n = solved.length;
  const topTopics = topicRows.slice(0, 12);
  /* One question from each of the most repeated topics; English and Logical Reasoning have no topic pages, so their
     deck takes the fourth and fifth sample of the most repeated chapters instead. */
  const qs = topTopics.length
    ? topTopics.map((x) => x.t.samples[0]).filter((q) => !!q)
    : chapterRows.slice(0, 6).flatMap((x) => x.c.samples.slice(3, 5));
  const lead = topTopics[0];
  const leadChapter = chapterRows[0];
  const others = repeated.filter((x) => x.s.slug !== s.slug);
  const faqs = [
    lead
      ? { q: `Which ${s.name} topic is most repeated in MDCAT?`, a: `${lead.t.name}: it was asked in ${lead.papers} of the ${n} UHS papers from ${firstYear} to ${lastYear}, ${lead.asked} questions in all. Next come ${topTopics.slice(1, 4).map((x) => `${x.t.name} (${x.papers} papers)`).join(", ")}.` }
      : { q: `Which ${s.name} chapter is most repeated in MDCAT?`, a: `${leadChapter?.c.name}: it was asked in ${leadChapter?.papers} of the ${n} UHS papers, ${leadChapter?.asked} questions in all.` },
    { q: "Do the same MCQs repeat in MDCAT?", a: "Word-for-word repeats are rare. What repeats is the topic and the fact being tested, so practicing many questions on these topics is the best use of time." },
    { q: `How many ${s.name} MCQs are in the MDCAT?`, a: `${s.count} of the ${mdcat.mcqs}. Every chapter on the syllabus can be asked, so cover them all once, then practice the topics on this page more.` },
    { q: "How were these counts made?", a: `Every question of the ${n} UHS MDCAT papers the site has solved was placed in its chapter and topic. A topic counts once for each paper that asked it at least once.` },
  ];
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Most repeated MCQs", href: "/mdcat/most-repeated-mcqs" }, { name: s.name, href: `/mdcat/most-repeated-mcqs/${s.slug}` }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MDCAT {s.name} most repeated MCQs{" "}<br /><span>what UHS asked again and again</span></h1>
        <p className="asof">Counted from {n} solved UHS MDCAT papers, {firstYear} to {lastYear}.</p>
      </header>

      {qs.length > 0 && (
        <div className="pp-deck">
          <PaperDeck all={s.name} groups={[{ name: s.name, qs }]} title={`${s.name} questions on the most repeated topics`} more={{ label: `Practice every ${s.name} chapter`, href: signupHref({ area: "medical", exam: "mdcat" }) }} />
        </div>
      )}

      {topTopics.length > 0 && (
        <>
          <h2>Most repeated {s.name} topics</h2>
          <div className="pub-scroll">
            <table className="pub-table">
              <thead><tr><th>Topic</th><th>Papers that asked it</th><th>Questions</th><th>Last asked</th></tr></thead>
              <tbody>
                {topicRows.map((x) => (
                  <tr key={x.t.slug}>
                    <td><a href={topicPath(x.t)}>{x.t.name}</a></td>
                    <td>{x.papers} of {n}</td>
                    <td>{x.asked}</td>
                    <td>{x.last}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </>
      )}

      <h2>{s.name} chapters by how often they were asked</h2>
      <div className="pub-scroll">
        <table className="pub-table">
          <thead><tr><th>Chapter</th><th>Papers that asked it</th><th>Questions</th></tr></thead>
          <tbody>
            {chapterRows.map((x) => (
              <tr key={x.c.slug}>
                <td><a href={`/mdcat/${s.slug}/${x.c.slug}`}>{x.c.name}</a></td>
                <td>{x.papers} of {n}</td>
                <td>{x.asked}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
      <p className="note">Papers before 2022 followed an older syllabus, so a few chapters were asked less then. See the share per chapter since 2022 on the <a href="/mdcat/chapter-wise-weightage">chapter-wise weightage</a> page.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <p className="note">Other subjects: {others.map((x, i) => <span key={x.s.slug}>{i ? ", " : ""}<a href={`/mdcat/most-repeated-mcqs/${x.s.slug}`}>{x.s.name}</a></span>)}. Test yourself with the free <a href={`/mdcat/mock-test/${s.slug}`}>{s.name} mock test</a>, or see <a href="/mdcat/important-topics">important topics for every subject</a>.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
