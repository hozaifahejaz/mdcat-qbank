import type { Metadata } from "next";
import { PublicFooter } from "@/components/public/Frame";
import Glyph from "@/components/experiment12/Glyph";
import { PaperBoard, type Paper } from "@/components/experiment12/Live";
import { Bar, Closing, Faq, Head, Plans } from "@/components/experiment12/Parts";
import { tracks } from "@/lib/catalogue";
import { areaFaqs } from "@/lib/area-pages";
import { bankSize, data } from "@/lib/public";
import { hoursText, mockFormats } from "@/lib/site";
import { startHref } from "@/lib/exams";
import "../../../landing-new.css";
import "../exp12.css";

/* Experiment 12, pre-medical page. The three papers drawn as bubble sheets (one bubble a question, each paper's own
   subject split), the five banks as books on a shelf, and what's inside. Not linked from the live site, not indexed. */
export const metadata: Metadata = { title: "Pre-medical · Experiment 12 · Markhor Prep", robots: { index: false, follow: false } };

const medical = tracks.find((t) => t.id === "medical")!;
const go = (then?: string) => startHref("medical", then);
const B = data.banks as Record<string, number>;
const plus = (n: number) => `${(Math.floor(n / 100) * 100).toLocaleString("en-GB")}+`;

const papers: Paper[] = (["mdcat", "nums", "aku"] as const).map((id) => {
  const f = mockFormats[id];
  const total = f.split.reduce((n, s) => n + s.count, 0);
  return {
    id,
    label: id === "mdcat" ? "PMDC MDCAT" : f.label,
    facts: [`${total} MCQs`, hoursText(f.minutes), f.negFirst ? `0.25 off a wrong answer in Q1 to ${f.negFirst}` : "No negative marking"],
    parts: f.split.map((s) => ({ subject: s.subject, count: s.count, colour: s.solid })),
  };
});

const shelf = [
  { name: "MDCAT", n: B.mdcat ?? 0, note: "PMDC", c: "#2f55f0" },
  { name: "NUMS", n: B.nums ?? 0, note: "Army Medical", c: "#0f9f6e" },
  { name: "AKU", n: B.aku ?? 0, note: "Aga Khan", c: "#7a4fe0" },
  { name: "FSc Part 1", n: B.fsc1 ?? 0, note: "Class 11", c: "#e0751f" },
  { name: "FSc Part 2", n: B.fsc2 ?? 0, note: "Class 12", c: "#d9395f" },
];
const tallest = Math.max(...shelf.map((s) => s.n), 1);

export default function PreMedical() {
  return (
    <div className="x3 x12" id="top">
      <Bar home="/experiments/12" start={go()} links={[["#papers", "The papers"], ["#banks", "Banks"], ["#inside", "Inside"], ["#pricing", "Pricing"], ["#faq", "FAQ"]]} />

      <header className="x12-hero x12-herop">
        <div className="x12-stage">
          <div className="x12-fl x12-card x12-papercard" style={{ ["--r" as string]: "-3deg" }}>
            <div className="x12-cardrow"><b>UHS MDCAT 2026</b><span className="x12-chip">Past paper</span></div>
            <p>All 180 questions, rebuilt in our own words and explained.</p>
          </div>
          <span className="x12-fl x12-tile x12-flask" aria-hidden="true"><Glyph name="flask" size={24} /></span>
          <span className="x12-fl x12-tile x12-atom" aria-hidden="true"><Glyph name="atom" size={24} /></span>
          <div className="x12-fl x12-card x12-countcard" style={{ ["--r" as string]: "2deg" }}>
            <span className="x12-small">In the bank</span>
            <strong>{bankSize}</strong>
            <span className="x12-small">questions, each explained</span>
          </div>

          <div className="x12-copy">
            <span className="x12-pill"><i className="x12-live" />Pre-medical</span>
            <h1>Three papers.<span>One bank.</span></h1>
            <p>PMDC MDCAT, NUMS and AKU, with FSc Part 1 and Part 2 by chapter.</p>
            <a className="x3-btn x3-blue x3-big" href={go()}>Start free</a>
          </div>
        </div>
        <div id="papers" className="x12-boardwrap">
          <PaperBoard papers={papers} />
        </div>
      </header>

      <main>
        <section id="banks" className="x3-sec">
          <div className="x3-wrap">
            <Head pill="Banks" sub="Five banks, each filed by chapter, every question with its explanation.">Every chapter, <em>on the shelf.</em></Head>
            <div className="x12-shelf">
              {shelf.map((s) => (
                <a key={s.name} className="x12-spine" href={go()} style={{ ["--c" as string]: s.c, height: `${Math.round(180 + 200 * (s.n / tallest))}px` }}>
                  <b>{plus(s.n)}</b>
                  <span>{s.name}</span>
                  <small>{s.note}</small>
                </a>
              ))}
            </div>
          </div>
        </section>

        <section id="inside" className="x3-sec">
          <div className="x3-wrap">
            <Head pill="Inside" sub="A real past paper, full mocks on the real clock, and the questions you got wrong, saved for later.">Sit it before <em>the day.</em></Head>
            <div className="x12-trio">
              <div className="x12-w">
                <h3>Last year&apos;s paper</h3>
                <p>Sit it, then read why.</p>
                <div className="x12-ppaper">
                  <b>UHS MDCAT 2026</b>
                  <span>180 questions in our own words, each with its explanation, in the same subject order as the real paper.</span>
                </div>
                <a className="x12-plink" href="/mdcat/past-paper-2026">See the paper<Glyph name="arrow" size={16} /></a>
              </div>
              <div className="x12-w">
                <h3>Full mocks</h3>
                <p>Each one fixed, so you can compare.</p>
                <div className="x12-mocks" aria-hidden="true">
                  {Array.from({ length: 12 }, (_, i) => <span key={i} className={i === 3 ? "next" : undefined}>{i + 1}</span>)}
                </div>
                <p className="x12-mocknote">MDCAT, NUMS and AKU mocks, each on its own clock and marking.</p>
              </div>
              <div className="x12-w">
                <h3>Your mistakes</h3>
                <p>Kept for a second try.</p>
                <ul className="x12-miss">
                  <li><span>Loop of Henle<small>Biology · Excretion</small></span><i>Retry</i></li>
                  <li><span>Hess&apos;s law<small>Chemistry · Thermochemistry</small></span><i>Retry</i></li>
                  <li><span>Projectile range<small>Physics · Motion</small></span><i>Retry</i></li>
                </ul>
              </div>
            </div>
          </div>
        </section>

        <Plans start={go} />
        <Faq faqs={areaFaqs(medical)} />
      </main>

      <Closing line="Fill the right bubble." mute="Know why it's right." start={go()} tiles={["flask", "180", "atom", "timer", "markhor", "heart", "check", "book", "dna", "microscope"]} />
      <PublicFooter home="/experiments/12" area="medical" />
    </div>
  );
}
