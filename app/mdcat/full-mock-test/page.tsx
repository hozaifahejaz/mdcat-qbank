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

/* A full-length paper (FLP) in the browser: the real paper's 180 MCQs in 3 hours, in its own subject split, drawn at
   random from the first six sample questions of every chapter. Same player as the mini mock on /mdcat/mock-test. */
const PER = 6;
const minutes = mdcat.hours * 60;
const pool = subjects.map((s) => ({
  subject: s.name,
  count: s.count,
  colour: paper.find((x) => x.subject === s.name)?.solid ?? "var(--x-blue)",
  questions: s.chapters.flatMap((c) => c.samples.slice(0, PER)).map(({ id, stem, figure, options, answer, why }) => ({ id, topic: "", stem, figure, options, answer, why, wrong: {} })),
})).filter((p) => p.count > 0 && p.questions.length >= p.count);
const total = pool.reduce((n, p) => n + p.count, 0);

export const metadata = pageMeta({
  title: `Free MDCAT Full Length Paper ${site.season}: ${total} MCQs, Timed`,
  description: `Sit a free full-length MDCAT mock online: ${total} MCQs in ${mdcat.hours} hours in the real subject split (${subjects.map((s) => `${s.name} ${s.count}`).join(", ")}). Score by subject and every answer explained.`,
  path: "/mdcat/full-mock-test",
});

const faqs = [
  { q: "Is this a full-length MDCAT paper (FLP)?", a: `Yes. It has ${total} MCQs in ${mdcat.hours} hours with the real paper's split: ${subjects.map((s) => `${s.name} ${s.count}`).join(", ")}. There is no negative marking.` },
  { q: "Is it free?", a: "Yes, with no account. Each time you start, you get a new mix of questions." },
  { q: "Can I pause and come back?", a: "Yes. Your answers and the time left are kept on your device, and the clock waits while the page is closed. The real test runs in one sitting, so set aside three hours if you can, ideally at 10 in the morning, when the MDCAT starts." },
  { q: "How should I review it?", a: "Spend as long reviewing as you spent sitting it. Read the explanation of every wrong and every guessed answer, then practice the weakest chapter it shows." },
  { q: "Is there a shorter version?", a: "Yes. The 30-minute mini mock has 30 MCQs in the same proportions, for a quick check." },
];

export default function FullMock() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Full mock test", href: "/mdcat/full-mock-test" }];
  return (
    <Shell trail={trail} plain={false}>
      <div className="tl">
        <ToolHero kicker="No sign-up · answers explained" title="Full MDCAT" accent="mock test" left="stopwatch" right="target"
          sub={<><b>{total} MCQs in {mdcat.hours} hours</b>, the real paper&apos;s length and subject mix. Score by subject at the end.</>} />

        <MiniMock pool={pool} minutes={minutes} fullMcqs={mdcat.mcqs} />

        {/* The same kind of paper to print: fixed questions, answer key and explanations (scripts/paper-pdfs.tsx). */}
        <p className="tl-dl"><a className="x3-btn hm-ghost" href={samplePdfs.mdcat} download>Download a sample paper (PDF)</a><span>{mdcat.mcqs} MCQs, answer key and every answer explained, to print.</span></p>

        <section className="tl-sec">
          <ToolHead title="Questions" />
          <div className="pub-faq">
            {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
          </div>
          <p className="tl-note">Short on time? Take the <a href="/mdcat/mock-test">30-minute mini mock</a>. Want real papers? Sit a <a href="/mdcat/past-papers">past paper in timed mode</a>.</p>
        </section>
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
