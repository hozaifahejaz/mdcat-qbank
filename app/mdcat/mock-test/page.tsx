import Shell from "@/components/public/Shell";
import MiniMock from "@/components/public/MiniMock";
import { samplePdfs } from "@/lib/paper-pdfs";
import { faqData, ld, mdcat, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { paper, site } from "@/lib/site";
import { ToolHead, ToolHero } from "@/components/public/Drawn";
import "../../landing-new.css";
import "../../public.css";
import "../../tools.css";

/* 30 questions in the MDCAT's own proportions (81/45/36/9/9 of 180), rounded so every subject appears. */
const shape: Record<string, number> = { Biology: 13, Chemistry: 8, Physics: 6, English: 2, "Logical Reasoning": 1 };
const minutes = Object.values(shape).reduce((n, x) => n + x, 0);

/* The first three sample questions of every chapter, by subject, with only what the mock needs (the page carries them all). */
const pool = subjects.map((s) => ({
  subject: s.name,
  count: shape[s.name] ?? 0,
  colour: paper.find((x) => x.subject === s.name)?.solid ?? "var(--x-blue)",
  questions: s.chapters.flatMap((c) => c.samples.slice(0, 3)).map(({ id, stem, figure, options, answer, why }) => ({ id, topic: "", stem, figure, options, answer, why, wrong: {} })),
})).filter((p) => p.count > 0 && p.questions.length >= p.count);

export const metadata = pageMeta({
  title: `Free MDCAT Mock Test Online ${site.season} (Timed, with Answers)`,
  description: `Take a free online MDCAT mock test or quiz now: ${minutes} MCQs in ${minutes} minutes in the real paper's subject split, no sign-up. Get your score by subject and every answer explained.`,
  path: "/mdcat/mock-test",
});

const faqs = [
  { q: "Is this MDCAT mock test free?", a: "Yes, and it needs no account. Every time you start it you get a new mix of questions." },
  { q: "How is it like the real MDCAT?", a: `It keeps the real paper's pace of one minute per MCQ and its subject split (${subjects.map((s) => `${s.name} ${s.count}`).join(", ")} out of ${mdcat.mcqs}), and there is no negative marking.` },
  { q: "Is there a full-length MDCAT mock (FLP)?", a: `Yes. The free full-length mock has ${mdcat.mcqs} MCQs in ${mdcat.hours} hours, with no sign-up. In the app, full mocks are marked like the real paper and saved to your progress.` },
  { q: "What score should I aim for?", a: `You need ${mdcat.pass.mbbs}% to pass for MBBS. Public medical college seats usually go to much higher scores, so use the mock to find your weakest subject and practice it by chapter.` },
];

export default function MockTest() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Free mock test", href: "/mdcat/mock-test" }];
  return (
    <Shell trail={trail} plain={false}>
      <div className="tl">
        <ToolHero kicker="No sign-up · answers explained" title="Free MDCAT" accent="mock test" left="stopwatch" right="target"
          sub={<><b>{minutes} MCQs in {minutes} minutes</b>, in the real paper&apos;s subject mix. See your score by subject at the end.</>} />

        <MiniMock pool={pool} minutes={minutes} fullMcqs={mdcat.mcqs} />

        {/* The same kind of paper to print: fixed questions, answer key and explanations (scripts/paper-pdfs.tsx). */}
        <p className="tl-dl"><a className="x3-btn hm-ghost" href={samplePdfs.mdcat} download>Download a sample paper (PDF)</a><span>{mdcat.mcqs} MCQs, answer key and every answer explained, to print.</span></p>

        <section className="tl-sec">
          <ToolHead title="Questions" />
          <div className="pub-faq">
            {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
          </div>
          <p className="tl-note">Ready for the whole paper? Sit the <a href="/mdcat/full-mock-test">free full-length mock</a>, {mdcat.mcqs} MCQs in {mdcat.hours} hours. Want to see where the marks are? Read the <a href="/mdcat/past-papers">solved past papers</a> or the <a href="/mdcat/syllabus">syllabus</a>. One subject at a time: {subjects.map((s, i) => <span key={s.slug}>{i ? ", " : ""}<a href={`/mdcat/mock-test/${s.slug}`}>{s.name}</a></span>)}.</p>
        </section>
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
