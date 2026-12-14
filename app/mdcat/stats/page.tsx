import Shell from "@/components/public/Shell";
import { collegePages } from "@/lib/college-pages";
import { boards, faqData, ld, mdcat, merit, meritKmu, meritPrivate, papers, provinces, subjects, slug } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../../landing-new.css";
import "../../public.css";

/* MDCAT 2026 in numbers: who sat the test, how many seats there were, where merit closed, and what 18 solved papers
   say about where the marks come from. Every figure is read from lib/public.ts and the papers in lib/public-data.json,
   so it moves when those do. */
const all = [...papers, ...boards];
const pct = (n: number) => `${n.toFixed(2)}%`;
const fmt = (n: number) => n.toLocaleString("en-GB");

/* Questions per chapter across every solved paper. */
const chapterTotals = subjects.flatMap((s) => {
  const totals = new Map<string, number>();
  for (const p of all) for (const c of p.chapters[s.name] ?? []) totals.set(c.chapter, (totals.get(c.chapter) ?? 0) + c.n);
  return [...totals].map(([chapter, n]) => ({ s, chapter, n }));
}).sort((a, b) => b.n - a.n);
const totalQs = chapterTotals.reduce((n, c) => n + c.n, 0);
const bySubject = subjects.map((s) => ({ s, n: chapterTotals.filter((c) => c.s === s).reduce((n, c) => n + c.n, 0) }));
const years = all.map((p) => p.year);
const pub = collegePages.filter((c) => c.kind === "public").length;

const uhs = provinces.find((p) => p.slug === "punjab")!;
const kmu = provinces.find((p) => p.slug === "kpk")!;
const stat = (p: typeof uhs, label: string) => p.stats.find(([, s]) => s === label)?.[0];

export const metadata = pageMeta({
  title: "MDCAT 2026 in Numbers: Candidates, Seats and Merit",
  description: `MDCAT 2026 in numbers: ${stat(uhs, "sat the test")} sat in Punjab and ${stat(kmu, "sat the test")} in KPK, ${fmt(merit.seats)} public MBBS seats in Punjab, closing merit from ${pct(meritPrivate.colleges.at(-1)![2])} to ${pct(merit.colleges[0]![2])}, and the most tested chapters.`,
  path: "/mdcat/stats",
  updated: "2026-12-10",
});

const faqs = [
  { q: "How many students took the MDCAT in 2026?", a: `UHS reported ${stat(uhs, "sat the test")} candidates in Punjab and KMU ${stat(kmu, "sat the test")} in Khyber Pakhtunkhwa. Sindh, Balochistan and the SZABMU region held their own tests the same day, ${mdcat.held2026}.` },
  { q: "How many MBBS seats are there in Punjab?", a: `${fmt(merit.seats)} public MBBS seats on UHS's open merit list, and ${fmt(meritPrivate.seats)} open merit plus ${meritPrivate.overseas} overseas seats at ${meritPrivate.colleges.length} private colleges.` },
  { q: "What was the highest closing merit in 2026?", a: `${merit.colleges[0]![0]} at ${pct(merit.colleges[0]![2])} in Punjab, and ${meritKmu.colleges[0]![0]} at ${pct(meritKmu.colleges[0]![2])} in Khyber Pakhtunkhwa.` },
  { q: "Which chapter has the most MDCAT questions?", a: `Across ${all.length} solved papers (${Math.min(...years)} to ${Math.max(...years)}), ${chapterTotals[0]!.chapter} in ${chapterTotals[0]!.s.name} had the most questions: ${chapterTotals[0]!.n}.` },
  { q: "How many medical colleges are in Pakistan?", a: `${collegePages.length} MBBS colleges: ${pub} government and ${collegePages.length - pub} private.` },
];

export default function Stats() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "MDCAT in numbers", href: "/mdcat/stats" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MDCAT 2026 in numbers{" "}<br /><span>candidates, seats and merit</span></h1>
        <p className="lede">The 2026 test was held on <b>{mdcat.held2026}</b>: {mdcat.mcqs} MCQs in {mdcat.hours} hours, no negative marking, {mdcat.pass.mbbs}% to pass for MBBS.</p>
        <p className="asof">From the universities&apos; results and 2026-27 merit lists. Checked 10 December 2026.</p>
      </header>

      <div className="pub-stats">
        <div><b>{stat(uhs, "sat the test")}</b> <span>sat the test in Punjab</span></div>
        <div><b>{stat(kmu, "sat the test")}</b> <span>sat the test in KPK</span></div>
        <div><b>{fmt(merit.seats)}</b> <span>public MBBS seats in Punjab</span></div>
        <div><b>{pct(merit.colleges[0]![2])}</b> <span>highest closing merit</span></div>
      </div>

      <h2>The test, by province</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>Province</th><th>Held by</th><th>Figures</th></tr></thead>
        <tbody>{provinces.map((p) => <tr key={p.slug}><td><a href={`/mdcat/${p.slug}`}>{p.name}</a></td><td>{p.body}</td><td>{p.stats.map(([b, s]) => `${b} ${s}`).join(", ")}</td></tr>)}</tbody>
      </table></div>

      <h2>Seats and merit</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>List</th><th className="n">Colleges</th><th className="n">Highest</th><th className="n">Lowest</th></tr></thead>
        <tbody>
          <tr><td><a href="/mdcat/merit-list/uhs">Punjab public (UHS)</a><small>First list, {merit.listed.now}</small></td><td className="n">{merit.colleges.length}</td><td className="n">{pct(merit.colleges[0]![2])}</td><td className="n">{pct(merit.colleges.at(-1)![2])}</td></tr>
          <tr><td><a href="/mdcat/merit-list/uhs-private">Punjab private (UHS)</a><small>First list, {meritPrivate.listed}</small></td><td className="n">{meritPrivate.colleges.length}</td><td className="n">{pct(meritPrivate.colleges[0]![2])}</td><td className="n">{pct(meritPrivate.colleges.at(-1)![2])}</td></tr>
          <tr><td><a href="/mdcat/merit-list/kmu">KPK public (KMU)</a><small>{meritKmu.now.round}, {meritKmu.now.date}</small></td><td className="n">{meritKmu.colleges.length}</td><td className="n">{pct(Math.max(...meritKmu.colleges.map((c) => c[2])))}</td><td className="n">{pct(Math.min(...meritKmu.colleges.map((c) => c[2])))}</td></tr>
        </tbody>
      </table></div>
      <p className="note">Reserved seats in Punjab&apos;s first list closed at {merit.reserved.map(([n, v]) => `${pct(v)} (${n.toLowerCase()})`).join(", ")}. Pakistan has <a href="/medical-colleges">{collegePages.length} MBBS colleges</a>: {pub} government and {collegePages.length - pub} private.</p>

      <h2>Where the marks come from</h2>
      <p className="note">Questions per subject across {all.length} solved papers, {Math.min(...years)} to {Math.max(...years)} ({fmt(totalQs)} questions).</p>
      <table className="pub-table">
        <thead><tr><th>Subject</th><th className="n">Questions</th><th className="n">Share</th></tr></thead>
        <tbody>{bySubject.map(({ s, n }) => <tr key={s.slug}><td><a href={`/mdcat/${s.slug}/past-papers`}>{s.name}</a></td><td className="n">{fmt(n)}</td><td className="n">{Math.round((n / totalQs) * 100)}%</td></tr>)}</tbody>
      </table>

      <h2>Most tested chapters</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>Chapter</th><th>Subject</th><th className="n">Questions</th></tr></thead>
        <tbody>{chapterTotals.slice(0, 15).map((c) => <tr key={c.s.slug + c.chapter}><td><a href={`/mdcat/${c.s.slug}/${slug(c.chapter)}/past-papers`}>{c.chapter}</a></td><td>{c.s.name}</td><td className="n">{c.n}</td></tr>)}</tbody>
      </table></div>
      <p className="note">Open a chapter to solve every past paper question on it. All papers: <a href="/mdcat/past-papers">MDCAT past papers</a>.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((x) => <details key={x.q} open><summary>{x.q}</summary><p>{x.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
