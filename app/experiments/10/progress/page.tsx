import { SubjectMark } from "@/components/Marks";
import Frame from "@/components/experiment10/Frame";
import I from "@/components/experiment10/I";
import { B, mine, mocks, recent, subjectList, weakest } from "@/components/experiment10/data";

/* Experiment 10, progress: where you stand (your mock scores), what's weak and what to do about it, and what you did. */
const W = 560, H = 150, PAD = 16;
const lo = 110, hi = 150;
const pts = mocks.map((m, i) => [((i + 0.5) * W) / mocks.length, H - PAD - ((m.score - lo) / (hi - lo)) * (H - PAD * 2)] as const);
const line = pts.map(([x, y], i) => `${i ? "L" : "M"}${x.toFixed(1)} ${y.toFixed(1)}`).join(" ");
const area = `${line} L${pts[pts.length - 1][0]} ${H} L${pts[0][0]} ${H} Z`;
const last = mocks[mocks.length - 1];
const tone = Object.fromEntries(subjectList.map((s) => [s.name, s]));

export default function Progress() {
  return (
    <Frame at="progress">
      <div className="h10-hello">
        <h1>Progress</h1>
        <p>Based on 1,066 answers and 5 full papers.</p>
      </div>

      <section className="c10 sc10">
        <div className="sc10-copy">
          <small>Your latest mock</small>
          <p className="big10">{last.score}<small>/180</small></p>
          <p className="c10-note"><b className="up">+{last.score - mocks[0].score}</b> since your first mock</p>
        </div>
        <svg className="sc10-chart" viewBox={`0 0 ${W} ${H}`} preserveAspectRatio="none" role="img" aria-label={`Mock scores: ${mocks.map((m) => m.score).join(", ")}`}>
          <defs>
            <linearGradient id="sc10g" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stopColor="var(--blue)" stopOpacity=".18" /><stop offset="1" stopColor="var(--blue)" stopOpacity="0" /></linearGradient>
          </defs>
          <path d={area} fill="url(#sc10g)" />
          <path d={line} fill="none" stroke="var(--blue)" strokeWidth="2.5" strokeLinejoin="round" strokeLinecap="round" vectorEffect="non-scaling-stroke" />
        </svg>
        <ol className="sc10-pts">
          {mocks.map((m, i) => <li key={m.name} className={i === mocks.length - 1 ? "now" : ""}><b>{m.score}</b><small>{m.name}</small></li>)}
        </ol>
      </section>

      <div className="pair10 pair10-wide">
        <section className="c10">
          <div className="c10-head"><h3>By subject</h3><small className="c10-hint">Share you get right</small></div>
          <ul className="acc10">
            {subjectList.map((s) => {
              const m = mine[s.name];
              return (
                <li key={s.name} style={{ ["--t" as string]: s.tone, ["--s" as string]: s.solid }}>
                  <span className="sub10-mark"><SubjectMark subject={s.name} size={18} /></span>
                  <span className="acc10-name">{s.short}</span>
                  <span className="acc10-bar"><s style={{ ["--w" as string]: m.right }} /></span>
                  <b>{Math.round(m.right * 100)}%</b>
                </li>
              );
            })}
          </ul>
        </section>

        <section className="c10 weak10">
          <div className="c10-head"><h3>Work on these</h3></div>
          <ul>
            {weakest.map((w) => (
              <li key={w.chapter} style={{ ["--t" as string]: tone[w.subject].tone, ["--s" as string]: tone[w.subject].solid }}>
                <span className="sub10-mark"><SubjectMark subject={w.subject} size={18} /></span>
                <span className="weak10-name"><b>{w.chapter}</b><small>{w.subject}</small></span>
                <em>{Math.round(w.right * 100)}%</em>
              </li>
            ))}
          </ul>
          <a className="b10 b10-blue" href={`${B}/session`}>Practice these three<I n="arrow" size={16} w={2.2} /></a>
        </section>
      </div>

      <section className="c10">
        <div className="c10-head"><h3>Recent</h3></div>
        <ul className="rec10">
          {recent.map((r) => (
            <li key={r.what}>
              <span className="rec10-what"><b>{r.what}</b><small>{r.kind} · {r.when}</small></span>
              <span className="rec10-got">{r.got}<small>/{r.of}</small></span>
              <span className={r.got / r.of >= 0.75 ? "rec10-pct good" : r.got / r.of >= 0.6 ? "rec10-pct mid" : "rec10-pct low"}>{Math.round((r.got / r.of) * 100)}%</span>
            </li>
          ))}
        </ul>
      </section>
    </Frame>
  );
}
