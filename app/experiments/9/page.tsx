import type { Metadata } from "next";
import Ahead from "@/components/Ahead";
import { PublicFooter } from "@/components/public/Frame";
import MegaNav, { type MenuArea } from "@/components/experiment9/MegaNav";
import TrackMark from "@/components/experiment4/TrackMark";
import { tracks, type TrackId } from "@/lib/catalogue";
import { areaHref } from "@/lib/area-slugs";
import { isOpen, medicalFaqs } from "@/lib/area-pages";
import { startHref } from "@/lib/exams";
import { bankSize } from "@/lib/public";
import { site } from "@/lib/site";
import "../../landing-new.css";
import "./exp9.css";

/* Experiment 9: the landing page with a top bar that lists every exam by area (a wide drop-down panel per area, like
   the big test-prep sites). Under it, a centred hero with one answered question, the bank in numbers, every area as
   a card, how practice works with an example mock result, the FAQ and a closing call to start free. Not linked from anywhere and kept out of search engines; the live home page at /
   is untouched. */
export const metadata: Metadata = { title: `Experiment 9 · ${site.name}`, robots: { index: false, follow: false } };

/* The bar names the busiest areas first; the rest go under "More". */
const ORDER: TrackId[] = ["medical", "engineering", "doctors", "law", "jobs", "postgrad", "cambridge", "abroad"];
const SHORT: Record<TrackId, string> = {
  medical: "Pre-medical", engineering: "Pre-engineering", doctors: "Doctors", law: "Law", jobs: "Jobs",
  postgrad: "Postgraduate", cambridge: "O and A Levels", abroad: "Study abroad",
};
/* The exam marks components/Marks.tsx draws; an exam without one shows its area's mark. */
const MARK: Record<string, string> = { mdcat: "mdcat", nums: "nums", aku: "aku", "fsc-med": "fsc1", "etea-med": "etea", ecat: "ecat", net: "net", "etea-eng": "etea", "fsc-eng": "eng1", lat: "lat" };

const areas: MenuArea[] = ORDER.map((id) => {
  const t = tracks.find((x) => x.id === id)!;
  const open = isOpen(t);
  return {
    id, name: t.name, short: SHORT[id], who: t.who, colour: t.colour, href: areaHref(id), start: startHref(id), open,
    stat: open ? `${bankSize} MCQs` : "Opening soon",
    exams: t.exams.map((e) => ({ id: e.id, name: e.name, body: e.body, live: !!e.live, href: e.href ?? areaHref(id), mark: MARK[e.id] })),
  };
});

const sample = tracks[0].sample;
/* An example mock result for the drawing, split like the PMDC paper (81, 45, 36, 9 and 9 questions). */
const RESULT = [
  { name: "Biology", got: 68, of: 81 },
  { name: "Chemistry", got: 37, of: 45 },
  { name: "Physics", got: 26, of: 36 },
  { name: "English", got: 8, of: 9 },
  { name: "Reasoning", got: 7, of: 9 },
];
const faqs = medicalFaqs();

export default function Experiment9() {
  const [lead, ...rest] = areas;
  return (
    <div className="x3 x9" id="top">
      <MegaNav areas={areas} />

      <header className="x9-hero">
        <div className="x3-wrap">
          <div className="x9-copy">
            <h1>Pakistan&apos;s entrance exams,<span>one question at a time.</span></h1>
            <p>Original MCQs with a full explanation on every one, timed mocks and past papers.</p>
            <div className="x9-ctas">
              <a className="x3-btn x3-blue x3-big" href="/signup">Start free</a>
              <a className="x3-btn x3-big x9-ghost" href="#exams">Browse exams</a>
            </div>
            <ul className="x9-chips" aria-label="Exam areas">
              {areas.map((a) => (
                <li key={a.id}><a href={a.href} style={{ ["--c" as string]: a.colour }}><TrackMark id={a.id} size={16} />{a.short}</a></li>
              ))}
            </ul>
          </div>

          <div className="x9-stage">
            <div className="x9-float x9-fl-mock" aria-hidden="true">
              <small>Full mock</small>
              <b>PMDC MDCAT</b>
              <span>180 MCQs · 3 hours</span>
              <em>2:41:08</em>
            </div>

            <figure className="x9-q" aria-label="A sample question">
              <figcaption><span>PMDC MDCAT</span>{sample.tag}</figcaption>
              <p className="x9-stem">{sample.stem}</p>
              <ol>
                {sample.options.map((o, i) => (
                  <li key={o} className={i === sample.answer ? "right" : i === 1 ? "picked" : ""}>
                    <i>{"ABCD"[i]}</i>{o}
                    {i === sample.answer && <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.6" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="m5 12.5 4.5 4.5L19 7.5" /></svg>}
                  </li>
                ))}
              </ol>
              <p className="x9-why"><b>Why</b>{sample.why}</p>
            </figure>

            <div className="x9-float x9-fl-week" aria-hidden="true">
              <small>This week</small>
              {[["Biology", 0.82], ["Chemistry", 0.71], ["Physics", 0.6]].map(([n, w]) => (
                <span key={n as string} className="x9-wk"><b>{n}</b><em>{Math.round((w as number) * 100)}%</em><u><s style={{ ["--w" as string]: w as number }} /></u></span>
              ))}
            </div>
          </div>
        </div>
      </header>

      <section className="x9-stats" aria-label="In numbers">
        <ul className="x3-wrap">
          <li><b>{bankSize}</b><span>original MCQs</span></li>
          <li><b>100</b><span>free questions</span></li>
          <li><b>3</b><span>tests open now</span></li>
          <li><b>8</b><span>exam areas</span></li>
        </ul>
      </section>

      <main>
        <section id="exams" className="x3-sec x9-sec">
          <div className="x3-wrap">
            <div className="x9-head">
              <h2>Choose your exam</h2>
              <p>Eight areas. Pre-medical is open now; the rest are being written.</p>
            </div>
            <div className="x9-grid">
              <a className="x9-card x9-lead" href={lead.href} style={{ ["--c" as string]: lead.colour }}>
                <div className="x9-cardtop">
                  <i><TrackMark id={lead.id} size={26} /></i>
                  <em className="open">Open now</em>
                </div>
                <h3>{lead.name}</h3>
                <p>{lead.who}</p>
                <strong className="x9-big">{bankSize}<small>MCQs, every one explained</small></strong>
                <ul className="x9-list">
                  {lead.exams.filter((e) => e.live).map((e) => <li key={e.id}>{e.name}</li>)}
                </ul>
                <span className="x9-go">Everything for pre-medical<Arrow /></span>
              </a>
              {rest.map((a) => (
                <a key={a.id} className="x9-card" href={a.href} style={{ ["--c" as string]: a.colour }}>
                  <div className="x9-cardtop">
                    <i><TrackMark id={a.id} size={22} /></i>
                    <em>Coming soon</em>
                  </div>
                  <h3>{a.name}</h3>
                  <p>{a.exams.slice(0, 3).map((e) => e.name).join(" · ")}{a.exams.length > 3 ? ` · +${a.exams.length - 3}` : ""}</p>
                  <span className="x9-go">See exams<Arrow /></span>
                </a>
              ))}
            </div>
          </div>
        </section>

        <section className="x3-sec x9-sec x9-gets">
          <div className="x3-wrap x9-split">
            <div>
              <h2>Practice like the real paper</h2>
              <ul className="x9-feats">
                <li>
                  <span><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 4h11l3 3v13H5z" opacity=".2" fill="currentColor" stroke="none" /><path d="M5 4h11l3 3v13H5zM8.5 10h7M8.5 13.5h7M8.5 17h4" /></svg></span>
                  <div><b>A full explanation</b><p>Why the answer is right, and why each other option is wrong.</p></div>
                </li>
                <li>
                  <span><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><circle cx="12" cy="13" r="8" opacity=".2" fill="currentColor" stroke="none" /><circle cx="12" cy="13" r="8" /><path d="M12 9v4l2.5 2M9.5 2.5h5" /></svg></span>
                  <div><b>Timed mocks</b><p>The real paper&apos;s length, subject mix and clock.</p></div>
                </li>
                <li>
                  <span><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M4 20V10M10 20V4M16 20v-7M22 20H2" /><path d="M4 10h0M10 4h0M16 13h0" /></svg></span>
                  <div><b>Know your weak chapters</b><p>Every answer counts toward your marks by subject and chapter.</p></div>
                </li>
                <li>
                  <span><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><rect x="6.5" y="2.5" width="11" height="19" rx="2.5" opacity=".2" fill="currentColor" stroke="none" /><rect x="6.5" y="2.5" width="11" height="19" rx="2.5" /><path d="M10.5 18.5h3" /></svg></span>
                  <div><b>Any phone</b><p>Built for phones first, in any browser.</p></div>
                </li>
              </ul>
            </div>

            <div className="x9-result" aria-hidden="true">
              <div className="x9-rtop">
                <div><small>Mock 3 · PMDC MDCAT</small><b>Result</b></div>
                <div className="x9-ring" style={{ ["--p" as string]: 146 / 180 }}><b>146</b><small>/180</small></div>
              </div>
              {RESULT.map((r) => (
                <div key={r.name} className="x9-rrow">
                  <span>{r.name}</span><em>{r.got}/{r.of}</em>
                  <u><s style={{ ["--w" as string]: r.got / r.of }} /></u>
                </div>
              ))}
              <p className="x9-rnote">Weakest: <b>Physics · Waves</b></p>
            </div>
          </div>
        </section>

        <section id="faq" className="x3-sec x9-sec">
          <div className="x3-wrap x3-faqwrap">
            <div className="x9-head">
              <h2>FAQ</h2>
            </div>
            <div className="x3-faq">
              {faqs.map((f, i) => (
                <details key={f.q} className="x3-card" open={i === 0}>
                  <summary>{f.q}<i aria-hidden="true" /></summary>
                  <p>{f.a}</p>
                </details>
              ))}
            </div>
          </div>
        </section>
        <section className="x9-cta">
          <div className="x3-wrap">
            <div className="x9-ctain">
              <h2>Start with 100 free questions</h2>
              <p>No card needed. Every one comes with its explanation.</p>
              <div className="x9-ctas">
                <a className="x3-btn x3-big x3-white" href="/signup">Start free</a>
                <a className="x3-btn x3-big x9-ghostw" href="#exams">Browse exams</a>
              </div>
            </div>
          </div>
        </section>
      </main>

      <PublicFooter home="#top" />
      <Ahead />
    </div>
  );
}

const Arrow = () => <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6" /></svg>;
