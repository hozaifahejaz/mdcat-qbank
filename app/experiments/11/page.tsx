import type { Metadata } from "next";
import Ahead from "@/components/Ahead";
import { ExamMark } from "@/components/Marks";
import TrackMark from "@/components/experiment4/TrackMark";
import TopBar, { type BarArea } from "@/components/experiment11/TopBar";
import Explain, { type ExplainArea } from "@/components/experiment11/Explain";
import { tracks, type TrackId } from "@/lib/catalogue";
import { areaHref } from "@/lib/area-slugs";
import { isOpen } from "@/lib/area-pages";
import { bankSize } from "@/lib/public";
import { site } from "@/lib/site";
import "../../landing-new.css";
import "./exp11.css";

/* Experiment 11: a landing page laid out like the big international test-prep sites. A plain top bar with an "Exams"
   panel, a full-width blue hero with one big line and one button and a news strip along its foot, the areas as a calm
   row of icons with "Get started", a syllabus strip, one real question to answer with its explanation, two side
   panels (colleges, doctors who write) and a big footer that lists every exam. Only the areas lib/on-site.ts switches
   on. Not linked from anywhere and kept out of search engines; the live home page at / is untouched. */
export const metadata: Metadata = { title: `Experiment 11 · ${site.name}`, robots: { index: false, follow: false } };

const LINE: Partial<Record<TrackId, string>> = {
  medical: "From FSc to a seat in medical college.",
  doctors: "For FCPS Part 1, PGET and what comes after.",
  engineering: "From FSc to a seat in engineering.",
  law: "For the LAT and university admissions.",
  jobs: "For government job tests.",
};
/* The short chain each sample's explanation opens with. */
const STEPS: Partial<Record<TrackId, string[]>> = {
  medical: ["The ascending limb pumps Na⁺ and Cl⁻ out", "Water cannot follow", "The filtrate gets more dilute"],
  doctors: ["Posterior cord of the brachial plexus", "Axillary nerve (C5, C6)", "Deltoid and teres minor"],
};

const areas: BarArea[] = tracks.map((t) => ({
  id: t.id, name: t.name, who: t.who, colour: t.colour, href: areaHref(t.id), open: isOpen(t),
  exams: t.exams.map((e) => ({ id: e.id, name: e.name, body: e.body, live: !!e.live, href: e.href ?? areaHref(t.id) })),
}));
const explain: ExplainArea[] = tracks.map((t) => ({
  id: t.id, name: t.name, colour: t.colour, href: areaHref(t.id), open: isOpen(t), exam: t.exams[0].name, sample: t.sample, steps: STEPS[t.id] ?? [],
}));
/* The syllabus strip: the open tests with their marks, then what is being written. */
const SYLLABI = [
  { mark: "mdcat", name: "PMDC MDCAT" },
  { mark: "nums", name: "NUMS MDCAT" },
  { mark: "aku", name: "AKU test" },
  { mark: "fsc1", name: "FSc Parts 1 and 2" },
];

export default function Experiment11() {
  return (
    <div className="x3 x11" id="top">
      <TopBar areas={areas} />

      <header className="x11-hero">
        <Ridges />
        <div className="x3-wrap x11-herowrap">
          <div className="x11-copy">
            <h1>Hard questions,<br />made clear.</h1>
            <p>Original MCQs for Pakistan&apos;s medical exams, each with an explanation worth reading.</p>
            <a className="x3-btn x3-big x11-cta" href="#exams">Choose your exam</a>
          </div>
          <HeroCard />
        </div>
        <div className="x11-news">
          <div className="x3-wrap x11-newsin">
            <small>New</small>
            <span>The UHS MDCAT 2026 paper, rebuilt question by question in our own words.</span>
            <a href="/mdcat/past-paper-2026">Read more<Chevron /></a>
          </div>
        </div>
      </header>

      <main>
        <section id="exams" className="x11-areas">
          <div className="x3-wrap">
            <ul className={areas.length <= 2 ? "x11-agrid two" : "x11-agrid"}>
              {areas.map((a) => (
                <li key={a.id} style={{ ["--c" as string]: a.colour }}>
                  <a href={a.href}>
                    <i><TrackMark id={a.id} size={34} /></i>
                    <h2>{a.name}</h2>
                    <p>{LINE[a.id] ?? a.who}</p>
                    <span>{a.open ? "Get started" : "Coming soon"}<Chevron /></span>
                  </a>
                </li>
              ))}
            </ul>
          </div>
        </section>

        <section className="x11-syl" aria-label="Built on the official syllabus">
          <div className="x3-wrap x11-sylin">
            <div className="x11-sylhead">
              <h2>Built on the official syllabus</h2>
              <p>{bankSize} questions, each checked against the textbook.</p>
            </div>
            <ul>
              {SYLLABI.map((s) => <li key={s.mark}><ExamMark id={s.mark} size={26} /><span>{s.name}</span></li>)}
            </ul>
          </div>
        </section>

        <section className="x11-sec x11-explain">
          <div className="x3-wrap">
            <div className="x11-head">
              <h2>See how we explain</h2>
              <p>Answer one. The explanation opens under it.</p>
            </div>
            <Explain areas={explain} />
          </div>
        </section>

        <section className="x11-sec x11-pair">
          <div className="x3-wrap x11-pairin">
            <div className="x11-panelband">
              <h2>Colleges and academies</h2>
              <p>Give your students the bank, with a view of how each class is doing.</p>
              <a className="x3-btn x3-big x3-dark" href="/contact">Contact us</a>
            </div>
            <div className="x11-panelband alt">
              <h2>Doctors who like to teach</h2>
              <p>Help us write and check residency questions in your speciality.</p>
              <a className="x3-btn x3-big x11-ghost" href="/contact">Write with us</a>
            </div>
          </div>
        </section>
      </main>

      <footer className="x11-foot">
        <div className="x3-wrap">
          <p className="x11-foothead">Choose your exam</p>
          <div className="x11-footgrid">
            {areas.map((a) => (
              <ul key={a.id}>
                <li><a href={a.href}><b>{a.name}</b></a></li>
                {a.exams.map((e) => <li key={e.id}><a href={e.href} className={e.live ? "" : "soon"}>{e.name}{!e.live && <em>Soon</em>}</a></li>)}
              </ul>
            ))}
            <ul>
              <li><b>Prepare</b></li>
              <li><a href="/mdcat/syllabus">MDCAT syllabus</a></li>
              <li><a href="/mdcat/past-paper-2026">2026 paper</a></li>
              <li><a href="/mdcat/aggregate-calculator">Aggregate calculator</a></li>
              <li><a href="/guides">Guides</a></li>
            </ul>
            <ul>
              <li><b>Company</b></li>
              <li><a href="/about">About</a></li>
              <li><a href="/pricing">Pricing</a></li>
              <li><a href="/contact">Contact</a></li>
              <li><a href="/signin">Sign in</a></li>
            </ul>
            <ul>
              <li><b>Legal</b></li>
              <li><a href="/privacy">Privacy</a></li>
              <li><a href="/terms">Terms</a></li>
              <li><a href="/refunds">Refunds</a></li>
            </ul>
          </div>
          <p className="x3-fine">Not affiliated with PMDC, NUMS, CPSP or any university. © {new Date().getFullYear()} {site.name}</p>
        </div>
      </footer>
      <Ahead />
    </div>
  );
}

/* The hero's drawing: layered ridges along the foot of the blue band. */
function Ridges() {
  return (
    <svg className="x11-ridges" viewBox="0 0 1440 360" preserveAspectRatio="xMidYMax slice" aria-hidden="true">
      <path className="r1" d="M0 250 L120 190 L210 230 L330 150 L440 215 L560 140 L690 220 L800 170 L930 235 L1050 120 L1170 200 L1290 150 L1440 210 V360 H0Z" />
      <path className="r2" d="M0 300 L150 240 L260 280 L400 210 L520 270 L660 225 L780 290 L900 230 L1010 280 L1120 205 L1230 265 L1340 230 L1440 260 V360 H0Z" />
      <path className="r3" d="M0 340 L180 295 L320 330 L470 285 L620 335 L760 300 L900 340 L1060 300 L1210 335 L1340 305 L1440 325 V360 H0Z" />
    </svg>
  );
}

/* A question card floating on the hero, already answered, with its explanation opening as a short chain. */
function HeroCard() {
  return (
    <div className="x11-card" aria-hidden="true">
      <p className="x11-tag"><span>PMDC MDCAT</span>Biology · Excretion</p>
      <p className="x11-cstem">Which part of the nephron is impermeable to water?</p>
      <ul className="x11-copts">
        <li><i>B</i>Descending limb</li>
        <li className="ok"><i>C</i>Ascending limb<Tick /></li>
      </ul>
      <div className="x11-cwhy">
        <small>Explanation</small>
        <ol>
          <li>Na⁺ and Cl⁻ pumped out</li>
          <li>Water can&apos;t follow</li>
          <li>Filtrate gets dilute</li>
        </ol>
      </div>
    </div>
  );
}

const Chevron = () => <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="m9 6 6 6-6 6" /></svg>;
const Tick = () => <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.8" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="m5 12.5 4.5 4.5L19 7.5" /></svg>;
