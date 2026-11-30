import type { Metadata } from "next";
import { PublicFooter } from "@/components/public/Frame";
import Glyph from "@/components/experiment12/Glyph";
import { SetSize } from "@/components/experiment12/Live";
import { Bar, Closing, Faq, Head } from "@/components/experiment12/Parts";
import { tracks } from "@/lib/catalogue";
import { areaFaqs } from "@/lib/area-pages";
import { startHref } from "@/lib/exams";
import "../../../landing-new.css";
import "../exp12.css";

/* Experiment 12, doctors page: residency prep that fits between rounds. A pager in the hero, the four exams as
   hospital ID badges, the subjects as beats on an ECG strip, and short sets for a short break. The area isn't open
   yet, so nothing here claims more than the plan. Not linked from the live site, not indexed. */
export const metadata: Metadata = { title: "Doctors · Experiment 12 · Markhor Prep", robots: { index: false, follow: false } };

const doctors = tracks.find((t) => t.id === "doctors");
const go = startHref("doctors");
const band = ["#2f55f0", "#0f9f6e", "#7a4fe0", "#e0751f"];
const tilt = ["-2deg", "1.5deg", "-1deg", "2.5deg"];

/* The ECG strip: one beat a subject, the topic under it. */
const beats = [
  { s: "Anatomy", t: "Upper limb" },
  { s: "Physiology", t: "Cardiac cycle" },
  { s: "Biochemistry", t: "Enzymes" },
  { s: "Pathology", t: "Inflammation" },
  { s: "Pharmacology", t: "Autonomic drugs" },
  { s: "Clinical", t: "Cases" },
];
const W = 1200, Y = 130, step = W / beats.length;
const trace = beats.reduce((d, _, i) => {
  const c = step * i + step / 2;
  return `${d} L${c - 62},${Y} Q${c - 46},${Y - 18} ${c - 30},${Y} L${c - 10},${Y} L${c - 4},${Y + 14} L${c + 4},${Y - 92} L${c + 12},${Y + 30} L${c + 18},${Y} L${c + 38},${Y} Q${c + 58},${Y - 30} ${c + 78},${Y}`;
}, `M0,${Y}`) + ` L${W},${Y}`;

const specs = ["Medicine", "Surgery", "Gynaecology and obstetrics", "Paediatrics", "Radiology", "Anaesthesia"];

export default function Doctors() {
  if (!doctors) return null;
  const q = doctors.sample;
  return (
    <div className="x3 x12" id="top">
      <Bar home="/experiments/12" start={go} links={[["#exams", "Exams"], ["#subjects", "Subjects"], ["#day", "Your day"], ["#faq", "FAQ"]]} />

      <header className="x12-hero x12-herod">
        <div className="x12-stage">
          <div className="x12-fl x12-pager" style={{ ["--r" as string]: "-4deg" }} aria-hidden="true">
            <div className="x12-pagerscreen"><span>10 MCQs</span><b>10 min</b></div>
            <div className="x12-pagerkeys">Between rounds<span><i /><i /></span></div>
          </div>

          <div className="x12-fl x12-card x12-qcard" style={{ ["--r" as string]: "3deg" }} aria-hidden="true">
            <div className="x12-cardrow"><b>Q 14</b><span className="x12-small">{q.tag}</span></div>
            <p>{q.stem}</p>
            <div className="x12-row">{["A", "B", "C", "D"].map((l, i) => <span key={l} className={i === q.answer ? "fill" : undefined}>{l}</span>)}</div>
          </div>

          <div className="x12-fl x12-card x12-badgecard">
            <span><Glyph name="stethoscope" size={22} /></span>
            <div><b>FCPS Part 1</b><small>Basic medical sciences</small></div>
          </div>

          <div className="x12-note x12-fl doc">
            <i className="x12-pin" />
            <p className="x12-notetext">Brachial plexus before the 2 pm round.</p>
          </div>

          <div className="x12-copy">
            <span className="x12-pill"><i className="x12-live" />Coming soon</span>
            <h1>Residency prep<span>that fits between rounds.</span></h1>
            <p>FCPS Part 1, PGET, MD and MS tests and the NLE, with every answer explained.</p>
            <a className="x3-btn x3-blue x3-big" href={go}>Make a free account</a>
          </div>
        </div>
      </header>

      <main>
        <section id="exams" className="x3-sec">
          <div className="x3-wrap">
            <Head pill="Exams" sub="Each exam sold on its own, one speciality at a time.">Four exams. <em>One place.</em></Head>
            <div className="x12-badges">
              {doctors.exams.map((e, i) => (
                <div key={e.id} className="x12-badge" style={{ ["--c" as string]: band[i % band.length], ["--r" as string]: tilt[i % tilt.length] }}>
                  <span className="band" />
                  <span className="no">No. {String(i + 1).padStart(2, "0")}</span>
                  <h3>{e.name}</h3>
                  <dl><dt>Set by</dt><dd>{e.body}</dd></dl>
                  <span className="x12-status"><i />Coming soon</span>
                </div>
              ))}
            </div>
          </div>
        </section>

        <section id="subjects" className="x3-sec">
          <div className="x3-wrap">
            <Head pill="Subjects" sub="Basic sciences by system, then the clinical side, every answer with its reason.">The whole syllabus, <em>beat by beat.</em></Head>
            <div className="x12-ecg">
              <svg viewBox={`0 0 ${W} 230`} role="img" aria-label={`Subjects: ${beats.map((b) => b.s).join(", ")}`}>
                <g className="grid">
                  {Array.from({ length: W / 40 + 1 }, (_, i) => <line key={`v${i}`} x1={i * 40} y1={20} x2={i * 40} y2={200} />)}
                  {Array.from({ length: 5 }, (_, i) => <line key={`h${i}`} x1={0} y1={40 + i * 40} x2={W} y2={40 + i * 40} />)}
                </g>
                <path className="trace" d={trace} pathLength={2400} />
                {beats.map((b, i) => (
                  <g key={b.s}>
                    <text x={step * i + step / 2} y={26}>{b.s}</text>
                    <text className="lbl" x={step * i + step / 2} y={222}>{b.t}</text>
                  </g>
                ))}
              </svg>
              <ul className="x12-ecglist" aria-hidden="true">{beats.map((b) => <li key={b.s}>{b.s}</li>)}</ul>
            </div>
          </div>
        </section>

        <section id="day" className="x3-sec">
          <div className="x3-wrap">
            <Head pill="Your day" sub="A set takes as long as the break you have, and picks up wherever you left it.">Ten minutes is <em>enough.</em></Head>
            <div className="x12-trio">
              <div className="x12-w">
                <h3>Short sets</h3>
                <p>A minute a question.</p>
                <SetSize />
              </div>
              <div className="x12-w">
                <h3>Any device</h3>
                <p>Start on the ward, finish at home.</p>
                <div className="x12-handoff" aria-hidden="true">
                  <div className="x12-dev"><Glyph name="device" size={22} /><b>Phone</b><span className="scr"><i className="on" /><i /><i /></span>Paused at Q 14</div>
                  <span><Glyph name="arrow" size={20} /></span>
                  <div className="x12-dev"><Glyph name="layers" size={22} /><b>Laptop</b><span className="scr"><i className="on" /><i /><i /></span>Carries on at Q 14</div>
                </div>
              </div>
              <div className="x12-w">
                <h3>Your speciality</h3>
                <p>Practice for the post you want.</p>
                <ul className="x12-specs">{specs.map((s, i) => <li key={s} className={i === 0 ? "on" : undefined}>{s}</li>)}</ul>
                <p className="x12-specnote">Pay only for the tests you sit.</p>
              </div>
            </div>
          </div>
        </section>

        <Faq faqs={areaFaqs(doctors)} />
      </main>

      <Closing line="Your residency seat." mute="Opens soon." start={go} label="Make a free account" tiles={["stethoscope", "pill", "heart", "timer", "markhor", "microscope", "check", "book", "dna", "bed"]} />
      <PublicFooter home="/experiments/12" area="doctors" />
    </div>
  );
}
