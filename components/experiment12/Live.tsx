"use client";

import { useEffect, useMemo, useState } from "react";
import Glyph from "./Glyph";
import type { Sample } from "@/lib/catalogue";

/* The moving parts of experiment 12. Motion is transform or colour only (no opacity fades), and everything stops
   for people who ask for reduced motion. */

const still = () => typeof window !== "undefined" && window.matchMedia("(prefers-reduced-motion: reduce)").matches;
const L = ["A", "B", "C", "D"];
const two = (n: number) => String(n).padStart(2, "0");
export const clock = (s: number) => `${two(Math.floor(s / 3600))}:${two(Math.floor((s % 3600) / 60))}:${two(s % 60)}`;

/* A mock's clock counting down, one second at a time. */
export function Countdown({ from }: { from: number }) {
  const [s, setS] = useState(from);
  useEffect(() => {
    if (still()) return;
    const t = window.setInterval(() => setS((x) => (x > 0 ? x - 1 : from)), 1000);
    return () => window.clearInterval(t);
  }, [from]);
  return <span className="x12-clock" role="timer" aria-label="Time left">{clock(s)}</span>;
}

/* A sticky note being written. The whole line is there for screen readers from the start. */
export function TypingNote({ text }: { text: string }) {
  const [n, setN] = useState(0);
  useEffect(() => {
    if (still()) { setN(text.length); return; }
    let i = 0;
    const t = window.setInterval(() => { i += 1; setN(i); if (i >= text.length) window.clearInterval(t); }, 55);
    return () => window.clearInterval(t);
  }, [text]);
  return (
    <p className="x12-notetext">
      <span className="sr">{text}</span>
      <span aria-hidden="true">{text.slice(0, n)}<i className="x12-caret" /></span>
    </p>
  );
}

/* One question to answer: tap an option, see whether it was right and why. */
export function TapQuestion({ q, compact = false }: { q: Sample; compact?: boolean }) {
  const [pick, setPick] = useState<number | null>(null);
  const done = pick !== null;
  return (
    <div className={`x12-tap${compact ? " compact" : ""}`}>
      <span className="x12-tag">{q.tag}</span>
      <p className="x12-stem">{q.stem}</p>
      <ul>
        {q.options.map((o, i) => {
          const state = !done ? "" : i === q.answer ? " right" : i === pick ? " wrong" : " dim";
          return (
            <li key={o}>
              <button type="button" className={`x12-opt${state}`} disabled={done} onClick={() => setPick(i)} aria-pressed={pick === i}>
                <b>{L[i]}</b><span>{o}</span>
              </button>
            </li>
          );
        })}
      </ul>
      <div className="x12-why" aria-live="polite">
        {done ? (
          <>
            <p><b>{pick === q.answer ? "Right." : `${L[q.answer]} is right.`}</b> {q.why}</p>
            {pick !== q.answer && q.wrong[pick!] && <p className="x12-whynot"><b>Why not {L[pick!]}:</b> {q.wrong[pick!]}</p>}
            <button type="button" className="x12-again" onClick={() => setPick(null)}><Glyph name="retry" size={14} />Try again</button>
          </>
        ) : <p className="x12-hint">Tap an answer to see why.</p>}
      </div>
    </div>
  );
}

/* Switch subjects on and off; the number of questions ready changes with them. */
export function BuildTest({ subjects }: { subjects: { name: string; n: number; colour: string }[] }) {
  const [on, setOn] = useState<Record<string, boolean>>(() => Object.fromEntries(subjects.map((s, i) => [s.name, i < 2])));
  const total = subjects.reduce((n, s) => n + (on[s.name] ? s.n : 0), 0);
  const shown = total >= 100 ? `${(Math.floor(total / 100) * 100).toLocaleString("en-GB")}+` : String(total);
  return (
    <div className="x12-build">
      <ul>
        {subjects.map((s) => (
          <li key={s.name}>
            <span className="x12-dot" style={{ background: s.colour }} />
            <span className="x12-subj">{s.name}</span>
            <button type="button" role="switch" aria-checked={!!on[s.name]} aria-label={s.name} className="x12-switch" onClick={() => setOn((o) => ({ ...o, [s.name]: !o[s.name] }))}><i /></button>
          </li>
        ))}
      </ul>
      <p className="x12-ready"><b>{total ? shown : "0"}</b> questions ready</p>
    </div>
  );
}

/* A mock in progress, as a running log: answers, flags, the clock. */
const events: [string, string][] = [
  ["Q1", "answered"], ["Q2", "answered"], ["Q3", "flagged"], ["Q4", "answered"], ["Q5", "answered"], ["Q6", "skipped"],
  ["Q7", "answered"], ["Q8", "flagged"], ["Q9", "answered"], ["Q10", "answered"], ["Q3", "answered"], ["Q11", "answered"],
];
export function MockLog() {
  const [k, setK] = useState(4);
  useEffect(() => {
    if (still()) return;
    const t = window.setInterval(() => setK((x) => (x + 1) % (events.length * 3)), 1600);
    return () => window.clearInterval(t);
  }, []);
  const lines = useMemo(() => {
    const out: { t: string; q: string; what: string }[] = [];
    for (let i = Math.max(0, k - 4); i <= k; i++) {
      const [q, what] = events[i % events.length]!;
      out.push({ t: clock(3 * 3600 - 47 * (i + 1)), q, what });
    }
    return out;
  }, [k]);
  return (
    <div className="x12-log" aria-hidden="true">
      <div className="x12-logbar"><i /><i /><i /><span>Full mock 4</span></div>
      <ul>
        {lines.map((l, i) => (
          <li key={`${k}-${i}`}><span className="t">[{l.t}]</span> <span className="q">{l.q}</span> <span className={`w ${l.what}`}>{l.what}</span></li>
        ))}
        <li className="wait"><span className="t">[{clock(3 * 3600 - 47 * (k + 1) - 20)}]</span> next question<i className="x12-caret" /></li>
      </ul>
    </div>
  );
}

/* The real papers as bubbles: one bubble a question, coloured by subject, for each paper's own split. */
export type Paper = { id: string; label: string; facts: string[]; parts: { subject: string; count: number; colour: string }[] };
export function PaperBoard({ papers }: { papers: Paper[] }) {
  const [id, setId] = useState(papers[0]!.id);
  const [hot, setHot] = useState<string | null>(null);
  const p = papers.find((x) => x.id === id)!;
  const total = p.parts.reduce((n, x) => n + x.count, 0);
  const bubbles = p.parts.flatMap((x) => Array.from({ length: x.count }, () => x));
  return (
    <div className="x12-board">
      <div className="x12-boardtop">
        <div className="x12-seg" role="tablist" aria-label="Paper">
          {papers.map((x) => (
            <button key={x.id} type="button" role="tab" aria-selected={x.id === id} onClick={() => { setId(x.id); setHot(null); }}>{x.label}</button>
          ))}
        </div>
        <p className="x12-facts">{p.facts.map((f) => <span key={f}>{f}</span>)}</p>
      </div>
      <div className={`x12-bubbles n${total}`} key={id} role="img" aria-label={`${p.label}: ${p.parts.map((x) => `${x.subject} ${x.count}`).join(", ")}`}>
        {bubbles.map((x, i) => (
          <i key={i} style={{ ["--c" as string]: x.colour, ["--d" as string]: `${Math.min(i, 180) * 6}ms` }} className={hot && hot !== x.subject ? "off" : undefined} />
        ))}
      </div>
      <ul className="x12-legend">
        {p.parts.map((x) => (
          <li key={x.subject}>
            <button type="button" onMouseEnter={() => setHot(x.subject)} onMouseLeave={() => setHot(null)} onFocus={() => setHot(x.subject)} onBlur={() => setHot(null)} onClick={() => setHot((h) => (h === x.subject ? null : x.subject))} aria-pressed={hot === x.subject}>
              <span className="x12-dot" style={{ background: x.colour }} />{x.subject}<b>{x.count}</b>
            </button>
          </li>
        ))}
      </ul>
    </div>
  );
}

/* How long a set takes: a minute a question, the same pace as the site's timed tests. */
export function SetSize() {
  const sizes = [10, 20, 40];
  const [n, setN] = useState(20);
  return (
    <div className="x12-size">
      <div className="x12-pagerscreen" aria-live="polite"><span>{n} MCQs</span><b>{n} min</b></div>
      <div className="x12-seg wide" role="radiogroup" aria-label="Questions in a set">
        {sizes.map((s) => (
          <button key={s} type="button" role="radio" aria-checked={s === n} onClick={() => setN(s)}>{s}</button>
        ))}
      </div>
    </div>
  );
}
