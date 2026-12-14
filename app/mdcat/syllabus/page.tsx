import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import { checkedText, data, faqData, ld, mdcat, next, patternHistory as history, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { site } from "@/lib/site";
import "../../landing-new.css";
import "../../public.css";

export const metadata = pageMeta({
  title: `MDCAT Syllabus ${next.year} (and What Changed Since 2022)`,
  description: `The MDCAT syllabus for ${next.year}, chapter by chapter, with the paper pattern: ${mdcat.mcqs} MCQs in ${mdcat.hours} hours, marks per subject, passing marks, what changed since 2022, and practice MCQs for every chapter.`,
  path: "/mdcat/syllabus",
  updated: "2026-12-11",
});


/* How many questions of the UHS paper came from a chapter: the weightage students ask for. */
const weight = (subject: string, chapter: string) => {
  const n = data.paper.chapters[subject]?.find((x) => x.chapter === chapter)?.n ?? 0;
  return n > 0 ? `${n} in the ${data.paper.year} paper · ` : "";
};

const faqs = [
  { q: `What is the MDCAT syllabus for ${next.year}?`, a: `Until PMDC issues a new one, the ${next.year} syllabus is the current PMDC curriculum, the one the 2025 and 2026 papers followed. ${next.status}` },
  { q: `Will the MDCAT syllabus change in ${next.year}?`, a: `Not so far. PMDC last revised the syllabus in June 2025 and has announced no change for ${next.year}. ${next.talk} This page will change the day PMDC publishes anything new.` },
  { q: "What are the MDCAT passing marks?", a: `You need at least ${mdcat.pass.mbbs}% in the MDCAT to be eligible for MBBS and ${mdcat.pass.bds}% for BDS. On a ${mdcat.mcqs}-mark paper that is ${Math.ceil((mdcat.mcqs * mdcat.pass.mbbs) / 100)} marks for MBBS and ${Math.ceil((mdcat.mcqs * mdcat.pass.bds) / 100)} for BDS. Passing only makes you eligible; admission goes by aggregate.` },
  { q: "What was the MDCAT syllabus in 2026?", a: `PMDC's MDCAT curriculum has five subjects: ${subjects.map((s) => `${s.name} (${s.chapters.length} chapters)`).join(", ")}. The paper is ${mdcat.mcqs} MCQs: ${subjects.map((s) => `${s.name} ${s.count}`).join(", ")}.` },
  { q: "Has the MDCAT syllabus changed since 2022 and 2023?", a: "Yes. The 2022 and 2023 papers had 200 MCQs, with Biology 68, Chemistry 54, Physics 54, English 18 and Logical Reasoning 6. The 2025 and 2026 papers had 180 MCQs in 3 hours, with a bigger share for Biology and Logical Reasoning and a smaller one for Physics and English. PMDC issued its current syllabus in June 2025." },
  { q: "What was the MDCAT syllabus in 2025, 2023 and 2022?", a: "2025 was the first year of PMDC's syllabus of June 2025, the same one used in 2026: 180 MCQs. The 2022 and 2023 papers followed the PMC syllabus of those years with 200 MCQs. The chapters overlap heavily; the marks per subject changed." },
  { q: "Is there negative marking in the MDCAT?", a: "No. There was no negative marking in the 2025 or 2026 MDCAT, so never leave a question blank." },
  { q: "Where can I download the official MDCAT syllabus PDF?", a: "PMDC publishes the official syllabus as a PDF on pmdc.pk, and the admitting university of each province (UHS in Punjab, for example) publishes an information guide before the test. The chapter list on this page follows that syllabus." },
  { q: "Is the syllabus the same in Punjab (UHS), KPK (KMU), Sindh and Balochistan?", a: "Yes. Each province holds its own paper through its admitting university, such as UHS in Punjab and KMU in Khyber Pakhtunkhwa, but all of them follow the same PMDC syllabus and the same marks per subject." },
  { q: "Which chapters carry the most weightage in the MDCAT?", a: `PMDC fixes the marks per subject, not per chapter. In the UHS MDCAT ${data.paper.year} paper the most tested chapters were ${(["Biology", "Chemistry", "Physics"] as const).map((sub) => [sub, data.paper.chapters[sub] ?? []] as const).map(([sub, list]) => `${sub}: ${list.slice(0, 3).map((x) => `${x.chapter} (${x.n})`).join(", ")}`).join("; ")}. The count beside each chapter on this page shows the rest, and the chapter-wise weightage page counts every UHS paper since 2008.` },
  { q: "Is the NUMS syllabus the same as the MDCAT syllabus?", a: "No. NUMS publishes its own syllabus for its own test. Most Biology, Chemistry and Physics content overlaps, but NUMS has no Logical Reasoning and lists some units PMDC does not." },
];

export default function Syllabus() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Syllabus", href: "/mdcat/syllabus" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>MDCAT syllabus {next.year}{" "}<br /><span>and the paper pattern</span></h1>
        <p className="lede">
          The MDCAT is <b>{mdcat.mcqs} MCQs in {mdcat.hours} hours</b> on paper, in English, with one mark per question and no negative marking.
          It covers five subjects: {subjects.map((s) => `${s.name} (${s.count})`).join(", ")}.
        </p>
        <p className="asof">Pattern as held on {mdcat.held2026}. Checked {checkedText}.</p>
      </header>

      <aside className="x3-card pub-box">
        <h2>MDCAT {next.year}: where things stand</h2>
        <p>{next.status} Until it does, prepare on this syllabus: it is the one the 2025 and 2026 papers followed. {next.talk}</p>
        <p>Passing marks: <b>{mdcat.pass.mbbs}% for MBBS</b> ({Math.ceil((mdcat.mcqs * mdcat.pass.mbbs) / 100)} of {mdcat.mcqs}) and <b>{mdcat.pass.bds}% for BDS</b> ({Math.ceil((mdcat.mcqs * mdcat.pass.bds) / 100)} of {mdcat.mcqs}). <a href="/mdcat/2027">Everything on MDCAT {next.year}</a> · <a href="/mdcat/aggregate-calculator">Aggregate calculator</a></p>
      </aside>

      <div className="pub-cols">
        <div>
          <h2>Marks per subject</h2>
          <table className="pub-table">
            <thead><tr><th>Subject</th><th className="n">MCQs</th><th className="n">Share</th></tr></thead>
            <tbody>
              {subjects.map((s) => (
                <tr key={s.slug}><td><a href={`/mdcat/${s.slug}`}>{s.name}</a></td><td className="n">{s.count}</td><td className="n">{Math.round((s.count / mdcat.mcqs) * 100)}%</td></tr>
              ))}
            </tbody>
            <tfoot><tr><td>Total</td><td className="n">{mdcat.mcqs}</td><td className="n">100%</td></tr></tfoot>
          </table>
        </div>
        <div>
          <h2>Difficulty</h2>
          <table className="pub-table">
            <thead><tr><th>Level</th><th className="n">Share of the paper</th></tr></thead>
            <tbody>{mdcat.difficulty.map(([d, n]) => <tr key={d}><td>{d}</td><td className="n">{n}%</td></tr>)}</tbody>
          </table>
        </div>
      </div>

      <h2>How the paper pattern changed</h2>
      <table className="pub-table">
        <thead><tr><th>MCQs</th>{history.map((h) => <th key={h.year} className="n">{h.year}</th>)}<th className="n">2026</th></tr></thead>
        <tbody>
          {subjects.map((s, i) => (
            <tr key={s.slug}><td>{s.name}</td>{history.map((h) => <td key={h.year} className="n">{h.split[i]}</td>)}<td className="n">{s.count}</td></tr>
          ))}
        </tbody>
        <tfoot>
          <tr><td>Total</td>{history.map((h) => <td key={h.year} className="n">{h.total}</td>)}<td className="n">{mdcat.mcqs}</td></tr>
          <tr><td>Time</td>{history.map((h) => <td key={h.year} className="n">{h.time}</td>)}<td className="n">{mdcat.hours} hours</td></tr>
        </tfoot>
      </table>
      <h2>MDCAT syllabus by year</h2>
      <div className="pub-scroll"><table className="pub-table">
        <thead><tr><th>Year</th><th>Syllabus</th><th className="n">MCQs</th><th>Past paper</th></tr></thead>
        <tbody>
          <tr><td>{next.year}</td><td>Same as 2026 until PMDC issues a new one</td><td className="n">{mdcat.mcqs}</td><td>Not held yet</td></tr>
          <tr><td>2026</td><td>PMDC syllabus of June 2025</td><td className="n">{mdcat.mcqs}</td><td><a href="/mdcat/past-paper-2026">2026 paper</a></td></tr>
          <tr><td>2025</td><td>PMDC syllabus of June 2025, first year in use</td><td className="n">180</td><td><a href="/mdcat/past-paper-2025">2025 paper</a></td></tr>
          <tr><td>2024</td><td>Earlier PMDC syllabus</td><td className="n">See paper</td><td><a href="/mdcat/past-paper-2024">2024 paper</a></td></tr>
          <tr><td>2023</td><td>PMC syllabus, 200-MCQ pattern</td><td className="n">200</td><td><a href="/mdcat/past-paper-2023">2023 paper</a></td></tr>
          <tr><td>2022</td><td>PMC syllabus, 200-MCQ pattern</td><td className="n">200</td><td><a href="/mdcat/past-paper-2022">2022 paper</a></td></tr>
        </tbody>
      </table></div>
      <p className="note">Looking for the syllabus PDF? PMDC&apos;s notice of the current syllabus, issued in June 2025 and used for 2025 and 2026, is on <a href="https://pmdc.pk/Documents/press/New%20Syllabus%20for%20MDCAT%202025.pdf" rel="noopener">pmdc.pk</a>. The 2021 to 2023 syllabus PDFs were on the website of the Pakistan Medical Commission, which closed when PMDC replaced it in 2023, so no official copy of them is online. The chapters on this page are the ones to study now: the 2022 and 2023 syllabus had the same subjects with a different marks split, shown in the table above.</p>

      <p className="note">How many questions each chapter really got, over every UHS paper since 2008: <a href="/mdcat/chapter-wise-weightage">MDCAT chapter-wise weightage</a>. The marks, time and passing marks on one page: <a href="/mdcat/paper-pattern">MDCAT paper pattern</a>. If you are reading an older syllabus or past paper from 2022 or 2023, the chapters are mostly the same but the marks per subject are not. Plan by the current split.</p>

      {subjects.map((s) => (
        <section key={s.slug}>
          <h2 className="with-mark"><PubMark subject={s.name} size="sm" />{s.name}: {s.chapters.length} chapters</h2>
          <div className="pub-grid">
            {s.chapters.map((c, i) => (
              <a key={c.slug} className="tile wrap" href={`/mdcat/${s.slug}/${c.slug}`}><b>{i + 1}. {c.name}</b><em>{weight(s.name, c.name)}{c.total} MCQs to practice</em></a>
            ))}
          </div>
        </section>
      ))}

      <p className="note">
        Chapter names follow the MDCAT curriculum. PMDC publishes the official syllabus on <a href="https://pmdc.pk" rel="noopener">pmdc.pk</a> and can revise it for {site.season}.
        Always check the latest official document before you plan your revision.
      </p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
