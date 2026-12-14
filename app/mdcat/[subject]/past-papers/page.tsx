import { notFound } from "next/navigation";
import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import PaperDeck from "@/components/public/PaperDeck";
import { signupHref } from "@/lib/exams";
import { faqData, ld, paperPath, papers, subjectBySlug, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { chapterPapers, chapterPapersPath } from "@/lib/chapter-papers";
import "../../../landing-new.css";
import "../../../public.css";

/* One subject across every solved UHS paper: which chapters were tested most over the years, then the subject's
   questions from the latest papers in one player. Answers searches like "MDCAT chemistry past papers". */
export const dynamicParams = false;
export const generateStaticParams = () => subjects.map((s) => ({ subject: s.slug }));

const LATEST = 3;
const inPapers = (name: string) => papers.filter((p) => p.chapters[name]?.length);

export async function generateMetadata({ params }: { params: Promise<{ subject: string }> }) {
  const s = subjectBySlug((await params).subject);
  if (!s) return {};
  const list = inPapers(s.name);
  const n = list.reduce((t, p) => t + p.samples.filter((q) => q.subject === s.name).length, 0);
  return pageMeta({
    title: [`MDCAT ${s.name} Past Papers: Chapter-wise MCQs with Answers`, `MDCAT ${s.name} Past Papers: Chapter-wise, with Answers`, `MDCAT ${s.name} Past Papers, Chapter-wise`].find((x) => x.length <= 60)!,
    description: `${n.toLocaleString("en-GB")} ${s.name} MCQs from ${list.length} UHS MDCAT papers (${list.at(-1)!.year} to ${list[0]!.year}), solved with full explanations and sorted by chapter, with the chapters tested most.`,
    path: `/mdcat/${s.slug}/past-papers`,
  });
}

export default async function SubjectPapers({ params }: { params: Promise<{ subject: string }> }) {
  const s = subjectBySlug((await params).subject);
  if (!s) notFound();
  const list = inPapers(s.name);
  const known = new Map(s.chapters.map((c) => [c.name, c.slug]));
  const tally = new Map<string, { total: number; latest: number }>();
  for (const p of list) for (const c of p.chapters[s.name] ?? []) {
    const t = tally.get(c.chapter) ?? { total: 0, latest: 0 };
    t.total += c.n;
    if (p.year === list[0]!.year) t.latest += c.n;
    tally.set(c.chapter, t);
  }
  const rows = [...tally].sort((a, b) => b[1].total - a[1].total);
  const all = rows.reduce((t, [, v]) => t + v.total, 0);
  const recent = list.slice(0, LATEST).map((p) => ({ name: `${p.year}`, qs: p.samples.filter((q) => q.subject === s.name) }));
  const top = rows.slice(0, 3).map(([c, v]) => `${c} (${v.total})`).join(", ");
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: s.name, href: `/mdcat/${s.slug}` }, { name: "Past papers", href: `/mdcat/${s.slug}/past-papers` }];
  const faqs = [
    { q: `Which ${s.name} chapters come most in MDCAT past papers?`, a: `Across ${list.length} UHS papers from ${list.at(-1)!.year} to ${list[0]!.year}, the most tested ${s.name} chapters were ${top}.` },
    { q: `Are these the real MDCAT ${s.name} past paper questions?`, a: `They are the questions of the UHS papers, rewritten in our own words with our own answers and full explanations. Questions UHS cancelled are left out.` },
    { q: "Do old papers follow today's syllabus?", a: "Papers up to 2019 were set on the old pattern of 200 to 220 MCQs. Most chapters are the same, so their questions are still good practice, but plan by today's marks per subject." },
  ];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <PubMark subject={s.name} size="lg" />
        <h1>MDCAT {s.name} past papers{" "}<br /><span>chapter-wise, with answers</span></h1>
        <p className="lede">
          <b>{all.toLocaleString("en-GB")} {s.name} MCQs</b> from {list.length} UHS MDCAT papers, {list.at(-1)!.year} to {list[0]!.year}, each solved with a full explanation.
        </p>
      </header>

      <div className="pp-deck">
        <PaperDeck groups={recent} title={`MDCAT ${s.name} past papers`} more={{ label: `Practice all ${s.total.toLocaleString("en-GB")} ${s.name} MCQs`, href: signupHref({ area: "medical", exam: "mdcat" }) }} />
      </div>

      <h2>Chapters tested most</h2>
      <table className="pub-table">
        <thead><tr><th>Chapter</th><th className="n">All papers</th><th className="n">{list[0]!.year}</th></tr></thead>
        <tbody>
          {rows.map(([c, v]) => (
            <tr key={c}><td>{known.has(c) ? <a href={chapterPapers(s.name, c).length ? chapterPapersPath(s.slug, known.get(c)!) : `/mdcat/${s.slug}/${known.get(c)}`}>{c}</a> : c}</td><td className="n">{v.total}</td><td className="n">{v.latest || ""}</td></tr>
          ))}
        </tbody>
        <tfoot><tr><td>Total</td><td className="n">{all}</td><td className="n">{rows.reduce((t, [, v]) => t + v.latest, 0)}</td></tr></tfoot>
      </table>

      <p className="note">
        Every paper in full: {list.map((p, i) => <span key={p.year}>{i > 0 && ", "}<a href={paperPath(p.year)}>{p.year}</a></span>)}.
        Other subjects: {subjects.filter((x) => x.slug !== s.slug && inPapers(x.name).length).map((x, i) => <span key={x.slug}>{i > 0 && ", "}<a href={`/mdcat/${x.slug}/past-papers`}>{x.name}</a></span>)}.
      </p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
