import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import { chapterPapersPath } from "@/lib/chapter-papers";
import { crumbData, faqData, ld, mdcat, paperPath, papers, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../../landing-new.css";
import "../../public.css";

/* "MDCAT chapter-wise weightage": how many questions each chapter really drew, counted over every UHS paper the site
   has solved (2008 to 2026), not guessed. PMDC fixes marks per subject only, so this is the one honest answer: what
   the papers did. Counts come from the same chapter placing as the chapter-wise past paper pages. */
const sorted = [...papers].sort((a, b) => b.year - a.year);
const latest = sorted[0]!;
const recent = sorted.filter((p) => p.year >= 2022);
const from = sorted.at(-1)!.year;
const pct = (n: number, d: number) => (d ? `${Math.round((n / d) * 100)}%` : "0%");

const count = (p: (typeof papers)[number], subject: string, chapter: string) => p.chapters[subject]?.find((c) => c.chapter === chapter)?.n ?? 0;

const blocks = subjects.map((s) => {
  const rows = s.chapters.map((c) => {
    const last = count(latest, s.name, c.name);
    const recentN = recent.reduce((t, p) => t + count(p, s.name, c.name), 0);
    const all = sorted.reduce((t, p) => t + count(p, s.name, c.name), 0);
    const seen = sorted.filter((p) => count(p, s.name, c.name) > 0).length;
    return { c, last, recentN, all, seen };
  }).filter((r) => r.all > 0).sort((a, b) => b.recentN - a.recentN || b.all - a.all);
  const recentTotal = rows.reduce((t, r) => t + r.recentN, 0);
  const lastTotal = rows.reduce((t, r) => t + r.last, 0);
  return { s, rows, recentTotal, lastTotal };
}).filter((b) => b.rows.length);

const heaviest = blocks.flatMap((b) => b.rows.slice(0, 1).map((r) => ({ ...r, s: b.s })));
const questions = sorted.reduce((t, p) => t + p.samples.length, 0);

export const metadata = pageMeta({
  title: `MDCAT Chapter-wise Weightage: ${sorted.length} UHS Papers Counted`,
  description: `How many questions every MDCAT chapter got in the UHS papers, ${from} to ${latest.year}: ${questions.toLocaleString("en-GB")} questions, each placed in its chapter. Share per subject since 2022.`,
  path: "/mdcat/chapter-wise-weightage",
  updated: "2026-12-11",
});

const bio = blocks.find((b) => b.s.name === "Biology");
const faqs = [
  { q: "Does PMDC give chapter-wise weightage for MDCAT?", a: `No. PMDC fixes the number of MCQs per subject (${subjects.filter((s) => s.count).map((s) => `${s.name} ${s.count}`).join(", ")}, ${mdcat.mcqs} in all) but not per chapter. The counts on this page are what the UHS papers actually asked.` },
  ...(bio ? [{ q: "Which Biology chapter has the most weightage in MDCAT?", a: `Over the UHS papers since 2022, ${bio.rows.slice(0, 3).map((r) => `${r.c.name} (${r.recentN} questions, ${pct(r.recentN, bio.recentTotal)} of Biology)`).join(", ")}.` }] : []),
  { q: "Can a chapter with low weightage be skipped?", a: "No. Every chapter on the syllabus can be tested, and a light chapter one year can be heavy the next. Cover each chapter once, then spend extra practice on the heavy ones." },
  { q: "How were these counts made?", a: `Each question of every UHS paper from ${from} to ${latest.year} was placed in the chapter of today's syllabus it tests, the same placing used on the chapter-wise past paper pages. Papers before 2022 had a different syllabus and pattern, so the share column uses ${recent.map((p) => p.year).join(", ")} only.` },
];

export default function Weightage() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Chapter-wise weightage", href: "/mdcat/chapter-wise-weightage" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MDCAT chapter-wise weightage{" "}<br /><span>counted from {sorted.length} UHS papers</span></h1>
        <p className="lede">
          PMDC sets marks per subject, not per chapter. So we counted: every question of the UHS MDCAT papers from {from} to {latest.year}, <b>{questions.toLocaleString("en-GB")} in all</b>, placed in the chapter it tests.
        </p>
        <p className="asof">Share of subject uses the {recent.length} papers since the 2022 syllabus ({recent.map((p) => p.year).join(", ")}).</p>
      </header>

      <div className="pub-stats three">
        {heaviest.slice(0, 3).map((h) => <a key={h.s.slug} href={`/mdcat/${h.s.slug}/${h.c.slug}`}><b>{pct(h.recentN, blocks.find((b) => b.s === h.s)!.recentTotal)}</b> <span>of {h.s.name}: {h.c.name}</span></a>)}
      </div>

      {blocks.map(({ s, rows, recentTotal, lastTotal }) => (
        <section key={s.slug}>
          <h2 className="with-mark"><PubMark subject={s.name} size="sm" />{s.name} chapter-wise weightage</h2>
          <table className="pub-table tight">
              <thead><tr><th>Chapter</th><th className="n">Since 2022</th><th className="n">Share</th><th className="n">Since {from}</th></tr></thead>
              <tbody>
                {rows.map((r) => (
                  <tr key={r.c.slug}>
                    <td><a href={`/mdcat/${s.slug}/${r.c.slug}`}>{r.c.name}</a><small>{r.last} in {latest.year}, in {r.seen} of {sorted.length} papers</small></td>
                    <td className="n">{r.recentN}</td>
                    <td className="n">{pct(r.recentN, recentTotal)}</td>
                    <td className="n"><a href={chapterPapersPath(s.slug, r.c.slug)}>{r.all}</a></td>
                  </tr>
                ))}
              </tbody>
              <tfoot><tr><td>All {s.name}<small>{lastTotal} in {latest.year}</small></td><td className="n">{recentTotal}</td><td className="n">100%</td><td className="n">{rows.reduce((t, r) => t + r.all, 0)}</td></tr></tfoot>
            </table>
        </section>
      ))}

      <p className="note">
        The last column links to every past paper question on that chapter, solved. Papers counted: {sorted.map((p, i) => <span key={p.year}>{i ? ", " : ""}<a href={paperPath(p.year)}>{p.year}</a></span>)}. See the <a href="/mdcat/syllabus">full syllabus</a> and the <a href="/mdcat/most-repeated-mcqs">most repeated topics</a>.
      </p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(crumbData(trail))} />
    </Shell>
  );
}
