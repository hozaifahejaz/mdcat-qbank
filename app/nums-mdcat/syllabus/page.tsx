import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import { bankById } from "@/lib/banks";
import { checkedText, data, faqData, ld, nums, round } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../../landing-new.css";
import "../../public.css";

/* The NUMS syllabus on its own page, for the searches that ask for it by name: every unit by subject, the marks per
   subject, and how it differs from the MDCAT syllabus (worked out from the two lists in lib/banks.ts). */
const bank = bankById("nums")!;
const size = round(data.banks.nums ?? 0);
const inPaper = Object.fromEntries(nums.split) as Record<string, number>;
/* Where the two syllabuses differ, unit by unit (see the notes on the NUMS lists in lib/banks.ts). Units that are
   only named or split differently are not counted as differences. */
const diff = [
  { name: "Biology", only: "Diversity among animals. Prokaryotes and Support and movement are units of their own.", absent: "Homeostasis, Chromosomes and DNA, Biotechnology" },
  { name: "Chemistry", only: "None. Gases, Liquids and Solids are three separate units.", absent: "Periodic table and periodicity, Industrial chemistry" },
  { name: "Physics", only: "None", absent: "Vectors and equilibrium, Fluid dynamics, Alternating current" },
  { name: "Logical Reasoning", only: "None", absent: "The whole subject" },
];

export const metadata = pageMeta({
  title: "NUMS Syllabus 2027: NUMS MDCAT Units for Biology, Chemistry, Physics",
  description: `The NUMS MDCAT syllabus unit by unit for Biology, Chemistry, Physics and English, marks per subject, and what differs from the MDCAT syllabus. With ${size} MCQs sorted by NUMS units.`,
  path: "/nums-mdcat/syllabus",
});

const faqs = [
  { q: "What is the NUMS syllabus for 2027?", a: "NUMS publishes its syllabus with each year's admission notice, and the 2027 notice is not out yet. Until then, prepare on the 2026 syllabus listed on this page." },
  { q: "Is the NUMS syllabus the same as the MDCAT syllabus?", a: "No. Most Biology, Chemistry and Physics units overlap, but NUMS has no Logical Reasoning, gives English more questions and lists some units differently. The comparison on this page shows each difference." },
  { q: "How many subjects are in the NUMS test?", a: `Four: ${nums.split.map(([s, n]) => `${s} (${n} MCQs)`).join(", ")}. A separate psychological test follows the subject paper.` },
  { q: "What is in the NUMS English syllabus?", a: `Grammar, vocabulary and reading at FSc level, ${inPaper.English} MCQs in the paper. The English units are listed on this page.` },
  { q: "Where can I download the NUMS syllabus PDF?", a: "NUMS publishes it on numspak.edu.pk with its admission notice. The unit list on this page follows that document." },
];

export default function NumsSyllabus() {
  const trail = [{ name: "Home", href: "/" }, { name: "NUMS MDCAT", href: "/nums-mdcat" }, { name: "Syllabus", href: "/nums-mdcat/syllabus" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>NUMS syllabus<br /><span>every unit, subject by subject</span></h1>
        <p className="lede">
          The NUMS MDCAT covers <b>four subjects in {nums.mcqs} MCQs</b>: {nums.split.map(([s, n]) => `${s} (${n})`).join(", ")}. There is no Logical Reasoning.
        </p>
        <p className="asof">Syllabus as announced by NUMS for its 2026 test. Checked {checkedText}.</p>
      </header>

      <div className="pub-stats">
        {nums.split.map(([s, n]) => <div key={s}><b>{n}</b><span>{s} MCQs</span></div>)}
      </div>

      {bank.subjects.map((s) => (
        <section key={s.name}>
          <h2 className="with-mark"><PubMark subject={s.name} size="sm" />{s.name}: {s.chapters.length} units</h2>
          <div className="pub-grid">
            {s.chapters.map((c, i) => <div key={c} className="tile"><b><span className="num">{i + 1}</span>{c}</b></div>)}
          </div>
        </section>
      ))}

      <h2>NUMS and MDCAT syllabus compared</h2>
      <table className="pub-table stack3">
        <thead><tr><th>Subject</th><th>Only in NUMS</th><th>Only in MDCAT</th></tr></thead>
        <tbody>
          {diff.map((d) => <tr key={d.name}><td>{d.name}</td><td data-k="Only in NUMS">{d.only}</td><td data-k="Only in MDCAT">{d.absent}</td></tr>)}
        </tbody>
      </table>
      <p className="note">Some content sits under a different unit in each syllabus, so read both lists. See the <a href="/mdcat/syllabus">MDCAT syllabus</a>, the <a href="/nums-mdcat/paper-pattern">NUMS paper pattern</a> and the <a href="/mdcat/aggregate-calculator/nums">NUMS aggregate calculator</a>.</p>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q}><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
