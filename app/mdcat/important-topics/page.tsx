import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import { faqData, ld, mdcat } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { firstYear, lastYear, repeated, solved } from "@/lib/repeated";
import { site } from "@/lib/site";
import { topicPath } from "@/lib/topics";
import "../../landing-new.css";
import "../../public.css";

/* /mdcat/important-topics: the ten topics (or, for English and Logical Reasoning, chapters) per subject that the
   UHS papers asked in the most years. A short list that points to each topic's page and the per-subject pages. */
export const metadata = pageMeta({
  title: `MDCAT Important Topics ${site.season}: Most Asked, by Subject`,
  description: `The most important MDCAT topics for ${site.season} in Biology, Chemistry, Physics, English and Logical Reasoning, ranked by how many of ${solved.length} UHS papers (${firstYear} to ${lastYear}) asked them.`,
  path: "/mdcat/important-topics",
});

const n = solved.length;
const bio = repeated.find((r) => r.s.name === "Biology");
const chem = repeated.find((r) => r.s.name === "Chemistry");
const phys = repeated.find((r) => r.s.name === "Physics");
const names = (r: typeof bio) => (r?.topicRows ?? []).slice(0, 3).map((x) => x.t.name).join(", ");
const faqs = [
  { q: "What are the most important topics for MDCAT?", a: `Counted over ${n} UHS papers: in Biology ${names(bio)}; in Chemistry ${names(chem)}; in Physics ${names(phys)}.` },
  { q: "Is it enough to study only the important topics?", a: "No. Any topic on the syllabus can be asked. Use this list to decide where to practice more, after covering every chapter once." },
  { q: "Which subject carries the most marks?", a: `Biology, with ${repeated[0]?.s.count} of the ${mdcat.mcqs} MCQs. Chemistry and Physics follow, then English and Logical Reasoning.` },
];

export default function ImportantTopics() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Important topics", href: "/mdcat/important-topics" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MDCAT important topics{" "}<br /><span>the ones asked in the most papers</span></h1>
        <p className="asof">Counted from {n} solved UHS MDCAT papers, {firstYear} to {lastYear}.</p>
      </header>

      {repeated.map((r) => {
        const rows = r.topicRows.length
          ? r.topicRows.slice(0, 10).map((x) => ({ key: x.t.slug, name: x.t.name, href: topicPath(x.t), papers: x.papers, asked: x.asked }))
          : r.chapterRows.slice(0, 6).map((x) => ({ key: x.c.slug, name: x.c.name, href: `/mdcat/${r.s.slug}/${x.c.slug}`, papers: x.papers, asked: x.asked }));
        return (
          <section key={r.s.slug}>
            <h2 className="with-mark"><PubMark subject={r.s.name} size="sm" />{r.s.name}</h2>
            <div className="pub-scroll">
              <table className="pub-table">
                <thead><tr><th>{r.topicRows.length ? "Topic" : "Chapter"}</th><th>Papers that asked it</th><th>Questions</th></tr></thead>
                <tbody>
                  {rows.map((x) => <tr key={x.key}><td><a href={x.href}>{x.name}</a></td><td>{x.papers} of {n}</td><td>{x.asked}</td></tr>)}
                </tbody>
              </table>
            </div>
            <p className="note">All {r.s.name} topics and free MCQs: <a href={`/mdcat/most-repeated-mcqs/${r.s.slug}`}>most repeated {r.s.name} MCQs</a>.</p>
          </section>
        );
      })}

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
