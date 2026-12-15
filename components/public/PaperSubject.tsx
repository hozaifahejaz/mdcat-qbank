import Shell from "@/components/public/Shell";
import PaperDeck from "@/components/public/PaperDeck";
import { paperPdf } from "@/lib/paper-pdfs";
import { boardPath, boards, bodyInfo, chapterPage, paperPath, papers, slug, subjects, type PaperData } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { signupHref } from "@/lib/exams";

/* One subject of a solved past paper (/mdcat/past-paper-2015/biology): the same questions as on the whole paper's page,
   for the student who searches "MDCAT 2015 biology MCQs" or only wants one section, with a lighter page to load.
   Each paper's folder has a [part] route that hands its paper to paperSubjectRoute. */
const who = (p: PaperData) => {
  const body = p.body ?? "UHS";
  return { body, region: bodyInfo[body]?.region ?? "Punjab", path: p.body ? boardPath(p.body, p.year) : paperPath(p.year) };
};
const partsOf = (p: PaperData) => subjects.map((s) => ({ s, qs: p.samples.filter((q) => q.subject === s.name) })).filter((x) => x.qs.length);
const list = (xs: string[]) => (xs.length < 2 ? xs.join("") : `${xs.slice(0, -1).join(", ")} and ${xs.at(-1)}`);

export function paperSubjectRoute(p: PaperData) {
  const w = who(p);
  const find = async (params: Promise<{ part: string }>) => {
    const part = (await params).part;
    return partsOf(p).find((x) => x.s.slug === part) ?? null;
  };
  const generateStaticParams = () => partsOf(p).map((x) => ({ part: x.s.slug }));
  async function generateMetadata({ params }: { params: Promise<{ part: string }> }) {
    const f = await find(params);
    if (!f) return {};
    const top = (p.chapters[f.s.name] ?? []).slice().sort((a, b) => b.n - a.n).slice(0, 3);
    return pageMeta({
      title: [`${w.body} MDCAT ${p.year} ${f.s.name} MCQs with Answers (Solved)`, `${w.body} MDCAT ${p.year} ${f.s.name} MCQs, Solved`, `MDCAT ${p.year} ${f.s.name} MCQs`].find((t) => t.length <= 60)!,
      description: `All ${f.qs.length} ${f.s.name} MCQs of the ${w.body} MDCAT ${p.year} paper (${w.region}), solved with full explanations.${top.length ? ` Most came from ${list(top.map((c) => `${c.chapter} (${c.n})`))}.` : ""}`,
      path: `${w.path}/${f.s.slug}`,
      /* Every question here is also on the whole paper's page and on its chapter's past papers page, so search sees
         this section once, through those (2026-12-11: Google already declined 28 chapter pages as repeats). */
      index: false,
    });
  }
  async function Page({ params }: { params: Promise<{ part: string }> }) {
    const f = (await find(params))!;
    const parts = partsOf(p);
    const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: `${p.body ? `${p.body} ` : ""}${p.year} paper`, href: w.path }, { name: f.s.name, href: `${w.path}/${f.s.slug}` }];
    const chapters = p.chapters[f.s.name] ?? [];
    const years = [...papers, ...boards].filter((o) => (o.body ?? "UHS") === w.body && o.samples.some((q) => q.subject === f.s.name)).map((o) => o.year).sort((a, b) => b - a);
    return (
      <Shell trail={trail}>
        <header className="pub-head">
          <h1>{w.body} MDCAT {p.year} {f.s.name}{" "}<br /><span>{f.qs.length} MCQs, solved</span></h1>
          <p className="lede">Every {f.s.name} question of the <a href={w.path}>{w.body} MDCAT {p.year} paper</a>, the one sat in {w.region}, with the answer explained in full. Free, no sign-up.</p>
        </header>

        <div id="solve" className="pp-anchor pp-deck">
          <PaperDeck exam={f.qs.length} print pdf={paperPdf(p)} all={f.s.name} groups={[{ name: f.s.name, qs: f.qs }]} title={`${w.body} MDCAT ${p.year} · ${f.s.name}`} more={{ label: `Practice more ${f.s.name}, free`, href: signupHref({ area: "medical", exam: "mdcat" }) }} />
        </div>
        <nav className="pp-jump pp-after" aria-label="Other sections of this paper">
          {parts.map((x) => x.s.slug === f.s.slug ? <b key={x.s.slug}>{x.s.name}</b> : <a key={x.s.slug} href={`${w.path}/${x.s.slug}`}>{x.s.name}</a>)}
          <a href={w.path}>Whole paper</a>
        </nav>

        {chapters.length > 0 && (
          <>
            <h2>Where the {f.s.name} questions came from</h2>
            <table className="pub-table">
              <thead><tr><th>Chapter</th><th className="n">Questions</th></tr></thead>
              <tbody>{chapters.map((c) => <tr key={c.chapter}><td>{chapterPage(f.s.name, c.chapter) ? <a href={chapterPage(f.s.name, c.chapter)}>{c.chapter}</a> : c.chapter}</td><td className="n">{c.n}</td></tr>)}</tbody>
            </table>
          </>
        )}

        <p className="note">
          {f.s.name} in other {w.body} papers: {years.filter((y) => y !== p.year).slice(0, 12).map((y, i) => {
            const o = [...papers, ...boards].find((x) => (x.body ?? "UHS") === w.body && x.year === y)!;
            return <span key={y}>{i > 0 && ", "}<a href={`${who(o).path}/${f.s.slug}`}>{y}</a></span>;
          })}. Every {f.s.name} past paper question by chapter: <a href={`/mdcat/${f.s.slug}/past-papers`}>{f.s.name} past papers</a>.
        </p>
      </Shell>
    );
  }
  return { generateStaticParams, generateMetadata, Page };
}
