import type { Metadata } from "next";
import { Markhor } from "@/components/Logo";
import { PublicFooter } from "@/components/public/Frame";
import Glyph from "@/components/experiment12/Glyph";
import { Countdown, MockLog, TapQuestion, TypingNote, BuildTest } from "@/components/experiment12/Live";
import { Bar, Closing, Faq, Head, Plans } from "@/components/experiment12/Parts";
import { tracks } from "@/lib/catalogue";
import { medicalFaqs } from "@/lib/area-pages";
import { bankSize, data } from "@/lib/public";
import { paper } from "@/lib/site";
import { startHref } from "@/lib/exams";
import "../../landing-new.css";
import "./exp12.css";

/* Landing experiment 12 (Huzaifa 2026-11-30): chronotasks.vercel.app as the inspiration for the feel (a centred
   two-tone headline with working cards floating round it, pill-headed sections, small live widgets, a closing band
   of floating tiles) around one idea of our own: the bubble sheet every entry test is marked on. Fill the right
   bubble, and know why it's right. The landing sends each visitor to one of the two areas the site covers now, each
   with its own page. Not linked from the live site and not indexed. */
export const metadata: Metadata = { title: "Experiment 12 · Markhor Prep", robots: { index: false, follow: false } };

const medical = tracks.find((t) => t.id === "medical")!;
const doctors = tracks.find((t) => t.id === "doctors");
const T = data.totals as Record<string, number>;
const tone: Record<string, string> = Object.fromEntries(paper.map((p) => [p.subject, p.solid]));
const subjects = ["Biology", "Chemistry", "Physics", "English", "Logical Reasoning"].map((s) => ({ name: s, n: T[s] ?? 0, colour: tone[s] ?? "var(--x-mute)" }));
const go = (then?: string) => startHref("medical", then);

export default function Experiment12() {
  return (
    <div className="x3 x12" id="top">
      <Bar home="#top" start={go()} links={[["#paths", "Pre-medical and doctors"], ["#how", "How it works"], ["#pricing", "Pricing"], ["#faq", "FAQ"]]} />

      <header className="x12-hero">
        <div className="x12-stage">
          <div className="x12-note x12-fl" style={{ ["--r" as string]: "-4deg" }}>
            <i className="x12-pin" />
            <TypingNote text="Loop of Henle again before Sunday's mock." />
          </div>
          <span className="x12-fl x12-tile x12-tick" aria-hidden="true"><Glyph name="check" size={22} stroke={2.6} /></span>

          <div className="x12-fl x12-card x12-mockcard">
            <div className="x12-cardrow"><b>Full mock 3</b><span className="x12-chip">180 MCQs</span></div>
            <Countdown from={2 * 3600 + 41 * 60 + 16} />
            <span className="x12-small">left on the clock</span>
          </div>

          <div className="x12-fl x12-card x12-today">
            <b>Today&apos;s chapters</b>
            <div className="x12-bar"><span><i className="n">12</i>Enzymes</span><em>70%</em><u><s style={{ width: "70%" }} /></u></div>
            <div className="x12-bar"><span><i className="n g">20</i>Gaseous exchange</span><em>45%</em><u><s style={{ width: "45%" }} /></u></div>
          </div>

          <div className="x12-fl x12-card x12-sheet" aria-hidden="true">
            <div className="x12-cardrow"><b>Q 47</b><span className="x12-small">Biology</span></div>
            <div className="x12-row">{["A", "B", "C", "D"].map((l) => <span key={l} className={l === "B" ? "fill" : undefined}>{l}</span>)}</div>
            <span className="x12-whyline"><Glyph name="check" size={14} stroke={2.6} />Why B, and not C</span>
          </div>

          <div className="x12-copy">
            <span className="x12-app" aria-hidden="true"><Markhor height={30} /></span>
            <h1>Fill the right bubble.<span>Know why it&apos;s right.</span></h1>
            <p>Question banks for Pakistan&apos;s medical exams, with every answer explained.</p>
            <a className="x3-btn x3-blue x3-big" href={go()}>Start free</a>
          </div>
        </div>
      </header>

      <main>
        <section id="paths" className="x3-sec">
          <div className="x3-wrap">
            <Head pill="Two paths">Where are you <em>headed?</em></Head>
            <div className="x12-doors">
              <a className="x12-door med" href="/experiments/12/pre-medical">
                <div className="x12-doortop">
                  <span className="x12-status open"><i />Open now</span>
                  <span className="x12-go"><Glyph name="arrow" size={18} /></span>
                </div>
                <h3>Pre-medical</h3>
                <p>{medical.exams.filter((e) => e.live && e.id !== "fsc-med").map((e) => e.name).join(", ")}, and FSc by chapter.</p>
                <div className="x12-minisheet" aria-hidden="true">
                  {paper.flatMap((p) => Array.from({ length: Math.round(p.count / 3) }, (_, i) => <i key={`${p.subject}${i}`} style={{ background: p.solid }} />))}
                </div>
                <span className="x12-doorfoot"><b>{bankSize}</b> questions, each explained</span>
              </a>
              {doctors && (
                <a className="x12-door doc" href="/experiments/12/doctors">
                  <div className="x12-doortop">
                    <span className="x12-status"><i />Coming soon</span>
                    <span className="x12-go"><Glyph name="arrow" size={18} /></span>
                  </div>
                  <h3>Doctors</h3>
                  <p>Residency and licensing exams, one speciality at a time.</p>
                  <ul className="x12-examlist">
                    {doctors.exams.map((e) => <li key={e.id}><b>{e.name}</b><span>{e.body}</span></li>)}
                  </ul>
                </a>
              )}
            </div>
          </div>
        </section>

        <section id="how" className="x3-sec">
          <div className="x3-wrap">
            <Head pill="How it works" sub="Pick your chapters, answer, and read why. Then sit the paper against the clock.">Practice, then <em>see why.</em></Head>
            <div className="x12-trio">
              <div className="x12-w">
                <h3>Answer one</h3>
                <p>Every option gets its reason.</p>
                <TapQuestion q={medical.sample} compact />
              </div>
              <div className="x12-w">
                <h3>Build a test</h3>
                <p>Switch subjects on and off.</p>
                <BuildTest subjects={subjects} />
              </div>
              <div className="x12-w">
                <h3>Sit the paper</h3>
                <p>The real count and the real clock.</p>
                <MockLog />
              </div>
            </div>
          </div>
        </section>

        <Plans start={go} note="These are pre-medical prices. Doctors' prices come when it opens." />
        <Faq faqs={medicalFaqs()} />
      </main>

      <Closing line="Your seat in the exam hall" mute="is waiting." start={go()} tiles={["flask", "180", "atom", "timer", "markhor", "heart", "check", "book", "dna", "flag"]} />
      <PublicFooter home="/experiments/12" />
    </div>
  );
}
