import Shell from "@/components/public/Shell";
import { collegeHref } from "@/lib/college-pages";
import { boardPath, boards, faqData, ld, mdcat, merit, meritKmu, next, paperPath, papers, provinces } from "@/lib/public";
import { publicColleges } from "@/lib/colleges";
import { pageMeta } from "@/lib/public-meta";

/* One page per province: who holds the MDCAT there, how 2026 went, its public medical colleges (with closing merit
   where published), and links to the calculator, merit list and past papers. Answers "MDCAT Punjab", "MDCAT KPK" and
   the like. The four route files under app/mdcat/<province> only pick the province. */
type P = (typeof provinces)[number];
const by = (slug: string) => provinces.find((p) => p.slug === slug)!;
const closing = (name: string) =>
  merit.colleges.find(([n]) => name.startsWith(n) || n.startsWith(name))?.[2] ?? meritKmu.colleges.find(([n]) => name.startsWith(n))?.[2];
const pass = (p: number) => Math.ceil((mdcat.mcqs * p) / 100);

export function provinceMeta(slug: string) {
  const p = by(slug);
  return pageMeta({
    title: `MDCAT ${p.short} ${next.year}: ${p.body}, Colleges and Merit`,
    description: `The MDCAT in ${p.name} is held by ${p.body}. How 2026 went, every public medical college${p.merit ? " with its closing merit" : ""}, the merit formula and past papers.`,
    path: `/mdcat/${p.slug}`,
    updated: "2026-12-07",
  });
}

function faqs(p: P) {
  return [
    { q: `Who conducts the MDCAT in ${p.name}?`, a: `${p.bodyFull}. PMDC sets the syllabus and pattern; ${p.body} sets and holds the paper for ${p.name}.` },
    { q: `When was MDCAT 2026 held in ${p.name}?`, a: p.held },
    { q: `When is MDCAT ${next.year} in ${p.name}?`, a: `${next.status} It has been held in August or September in recent years.` },
    { q: `Is the MDCAT syllabus the same in ${p.name}?`, a: `Yes. Every province follows PMDC's syllabus and pattern: ${mdcat.mcqs} MCQs in ${mdcat.hours} hours with no negative marking. Only the paper itself differs.` },
    { q: "What are the passing marks?", a: `${pass(mdcat.pass.mbbs)} out of ${mdcat.mcqs} (${mdcat.pass.mbbs}%) for MBBS and ${pass(mdcat.pass.bds)} (${mdcat.pass.bds}%) for BDS.` },
    { q: `How is merit worked out in ${p.name}?`, a: `Aggregate = ${mdcat.weights.mdcat}% MDCAT + ${mdcat.weights.hssc}% FSc + ${mdcat.weights.ssc}% matric, under PMDC's rules for 2026-27. ${p.admits}` },
  ];
}

export default function ProvincePage({ slug }: { slug: string }) {
  const p = by(slug);
  const list = publicColleges.find((r) => r.region === p.region)?.list ?? [];
  const f = faqs(p);
  const others = provinces.filter((x) => x.slug !== p.slug);
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: p.short, href: `/mdcat/${p.slug}` }];
  const latest = [...papers].sort((a, b) => b.year - a.year).slice(0, 3);
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MDCAT {p.short} {next.year}{" "}<br /><span>who holds it, colleges and merit</span></h1>
        <p className="lede">In {p.name} the MDCAT is held by <b>{p.body}</b>, on PMDC&apos;s syllabus: {mdcat.mcqs} MCQs in {mdcat.hours} hours.</p>
        <p className="asof">MDCAT {next.year} date and registration: not announced by PMDC yet.</p>
      </header>

      <div className="pub-stats">
        {p.stats.map(([b, s]) => <div key={s}><b>{b}</b> <span>{s}</span></div>)}
        <div><b>{list.length}</b> <span>public medical colleges</span></div>
      </div>

      <h2>Who holds the test</h2>
      <ul>{`${p.held} ${p.admits}`.split(/(?<=\.)\s+(?=[A-Z])/).map((x) => <li key={x}>{x}</li>)}</ul>

      <h2>Public medical colleges in {p.name}</h2>
      <table className="pub-table tight">
        <thead><tr><th>College</th>{p.merit && <th className="n">Closing merit</th>}</tr></thead>
        <tbody>
          {list.map(([name, city]) => {
            const m = closing(name);
            return <tr key={name}><td>{collegeHref(name) ? <a href={collegeHref(name)}>{name}</a> : name}<small>{city}</small></td>{p.merit && <td className="n">{m ? `${m.toFixed(2)}%` : ""}</td>}</tr>;
          })}
        </tbody>
      </table>
      <p className="note">{p.merit
        ? <>Closing merit for MBBS on open merit in the 2026-27 lists. All figures, last year&apos;s too, on the <a href={p.merit}>{p.body} merit list</a>.</>
        : <>{p.name}&apos;s universities publish no closing merit for each college.</>} Private colleges too: <a href={p.place}>medical colleges in {p.placeName}</a>.</p>

      <h2>Prepare</h2>
      <div className="pub-cols">
        <div>
          <p>Every province tests the same chapters, so any MDCAT paper is good practice. Start with the latest UHS papers, each solved with full explanations:</p>
          <ul>{boards.filter((b) => p.body.split(" ")[0] === b.body).map((b) => <li key={b.year}><a href={boardPath(b.body!, b.year)}>{b.body} MDCAT {b.year} paper</a></li>)}{latest.map((x) => <li key={x.year}><a href={paperPath(x.year)}>UHS MDCAT {x.year} paper</a></li>)}<li><a href="/mdcat/past-papers">All past papers</a></li></ul>
        </div>
        <div>
          <p>Then check where you stand:</p>
          <ul>
            {p.uni && <li><a href={`/mdcat/aggregate-calculator/${p.uni}`}>{p.slug === "sindh" ? "Sindh" : p.body} aggregate calculator</a></li>}
            <li><a href="/mdcat/marks-needed">MDCAT marks needed for each college</a></li>
            <li><a href="/mdcat/syllabus">MDCAT syllabus</a> and <a href="/mdcat/paper-pattern">paper pattern</a></li>
            <li><a href="/mdcat/mock-test">Free MDCAT mock test</a></li>
          </ul>
        </div>
      </div>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {f.map((x) => <details key={x.q} open><summary>{x.q}</summary><p>{x.a}</p></details>)}
      </div>
      <p className="note">Other provinces: {others.map((o, i) => <span key={o.slug}>{i > 0 && ", "}<a href={`/mdcat/${o.slug}`}>MDCAT {o.short}</a></span>)}. Islamabad, AJK and Gilgit-Baltistan sit the test held by SZABMU, Islamabad.</p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(f))} />
    </Shell>
  );
}
