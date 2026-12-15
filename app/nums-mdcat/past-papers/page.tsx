import Shell from "@/components/public/Shell";
import MiniMock from "@/components/public/MiniMock";
import { samplePdfs } from "@/lib/paper-pdfs";
import { ToolHead, ToolHero } from "@/components/public/Drawn";
import { boardPath, boards, faqData, ld, nums, paperPath, papers, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { paper } from "@/lib/site";
import "../../landing-new.css";
import "../../public.css";
import "../../tools.css";

/* /nums-mdcat/past-papers: the honest answer to "NUMS past papers". NUMS does not publish its papers; what circulates
   for 2012 to 2020 are retyped recollections. The page says so, gives a free NUMS-pattern practice paper (sample
   questions in NUMS's subject split, drawn in the browser) and points to the solved papers of the same syllabus. */
const split = Object.fromEntries(nums.split) as Record<string, number>;
const scale = 30 / nums.mcqs;
const pool = subjects.filter((s) => split[s.name]).map((s) => ({
  subject: s.name,
  count: Math.max(1, Math.round(split[s.name]! * scale)),
  colour: paper.find((x) => x.subject === s.name)?.solid ?? "var(--x-blue)",
  questions: s.chapters.flatMap((c) => c.samples.slice(0, 4)).map(({ id, stem, figure, options, answer, why }) => ({ id, topic: "", stem, figure, options, answer, why, wrong: {} })),
}));
const minutes = Math.round(pool.reduce((n, p) => n + p.count, 0) * (165 / nums.mcqs));
const recent = [...papers].sort((a, b) => b.year - a.year).slice(0, 4);

export const metadata = pageMeta({
  title: "NUMS Past Papers: What Exists, and a Free NUMS-Pattern Paper",
  description: `NUMS does not publish its MDCAT papers. What the 2012 to 2020 "past papers" really are, a free ${pool.reduce((n, p) => n + p.count, 0)}-MCQ practice paper in the NUMS subject split, and solved papers on the same syllabus.`,
  path: "/nums-mdcat/past-papers",
  updated: "2026-12-15",
});

const faqs = [
  { q: "Does NUMS publish its past papers?", a: "No. NUMS has not released its question papers or answer keys for its own entry test. What circulates online for 2012 to 2020 are papers retyped from candidates' memory, so their wording and answers cannot be checked against an official key." },
  { q: "Are UHS and other MDCAT papers useful for NUMS?", a: `Yes. NUMS tests the same subjects from the same FSc content, but in a different split: ${nums.split.map(([s, n]) => `${s} ${n}`).join(", ")}, ${nums.mcqs} MCQs in ${nums.time}, with no Logical Reasoning. Solved MDCAT papers are the closest real practice there is.` },
  { q: "When was the NUMS 2026 test?", a: `It was held on ${nums.held2026}. NUMS also holds a separate psychological test.` },
  { q: "How should I practice for NUMS?", a: "Practice MCQs chapter by chapter first, then sit timed papers in the NUMS split. Give Biology the most time, since it carries the most marks." },
];

export default function NumsPastPapers() {
  const trail = [{ name: "Home", href: "/" }, { name: "NUMS MDCAT", href: "/nums-mdcat" }, { name: "Past papers", href: "/nums-mdcat/past-papers" }];
  const n = pool.reduce((t, p) => t + p.count, 0);
  return (
    <Shell trail={trail} plain={false}>
      <div className="tl">
        <ToolHero kicker="No sign-up · answers explained" title="NUMS past papers" accent="and a practice paper" left="stopwatch" right="target"
          sub={<><b>NUMS does not publish its papers.</b> Practice with {n} MCQs in the NUMS subject split, timed at the NUMS pace.</>} />

        <MiniMock pool={pool} minutes={minutes} fullMcqs={nums.mcqs} fullLabel="On a full NUMS paper" note={`NUMS split and pace: ${nums.mcqs} MCQs in ${nums.time} on the real test. No Logical Reasoning.`} />

        {/* The same kind of paper to print: fixed questions, answer key and explanations (scripts/paper-pdfs.tsx). */}
        <p className="tl-dl"><a className="x3-btn hm-ghost" href={samplePdfs.nums} download>Download a sample paper (PDF)</a><span>{nums.mcqs} MCQs, answer key and every answer explained, to print.</span></p>

        <section className="tl-sec">
          <ToolHead title="What the NUMS past papers online are" />
          <ul className="tl-list">
            <li>NUMS has not released official question papers or keys for its entry test.</li>
            <li>The 2012 to 2020 &ldquo;papers&rdquo; shared online were retyped from memory after the test, so some questions and answers are incomplete or wrong.</li>
            <li>The best real practice is the solved MDCAT papers below: same FSc content, with every answer explained.</li>
          </ul>
        </section>

        <section className="tl-sec">
          <ToolHead title="Solved papers on the same syllabus" />
          <ul className="tl-list">
            {recent.map((p) => <li key={p.year}><a href={paperPath(p.year)}>UHS MDCAT {p.year}</a></li>)}
            {boards.slice(0, 5).map((b) => <li key={`${b.body}${b.year}`}><a href={boardPath(b.body!, b.year)}>{b.body} MDCAT {b.year}</a></li>)}
            <li><a href="/mdcat/past-papers">Every past paper</a></li>
          </ul>
        </section>

        <section className="tl-sec">
          <ToolHead title="Questions" />
          <div className="pub-faq">
            {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
          </div>
          <p className="tl-note">See the <a href="/nums-mdcat/paper-pattern">NUMS paper pattern</a>, the <a href="/nums-mdcat/syllabus">NUMS syllabus</a> and <a href="/nums-mdcat/merit">NUMS merit lists</a>.</p>
        </section>
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
