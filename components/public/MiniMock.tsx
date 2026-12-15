"use client";

import { useEffect, useMemo, useState } from "react";
import { Figure } from "@/components/test/Figure";
import type { PublicQuestion } from "@/lib/public";
import { Blocks, isBlocks, StemText } from "@/lib/blocks";
import { rich } from "@/lib/rich";

const letters = ["A", "B", "C", "D", "E"];
type Pool = { subject: string; count: number; colour: string; questions: PublicQuestion[] }[];

/* Pick n questions from a list at random, without repeats. */
const pick = <T,>(list: T[], n: number) => {
  const a = [...list];
  for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(Math.random() * (i + 1)); [a[i], a[j]] = [a[j]!, a[i]!]; }
  return a.slice(0, n);
};
const clock = (s: number) => `${Math.floor(s / 60)}:${String(s % 60).padStart(2, "0")}`;

/* The free mini mock on /mdcat/mock-test: a short timed paper drawn from the public sample questions, in the same
   subject proportions as the MDCAT. One question at a time with a numbered palette, then a score ring, a bar per
   subject and every answer explained. Runs entirely in the browser; no account and nothing sent anywhere. */
export default function MiniMock({ pool, minutes, fullMcqs, note = "Same pace and subject mix as the real paper. No negative marking.", fullLabel = "On a full paper" }: { pool: Pool; minutes: number; fullMcqs: number; note?: string; fullLabel?: string }) {
  const total = pool.reduce((n, p) => n + p.count, 0);
  const colour = Object.fromEntries(pool.map((p) => [p.subject, p.colour]));
  const [stage, setStage] = useState<"start" | "test" | "done">("start");
  const [qs, setQs] = useState<(PublicQuestion & { subject: string })[]>([]);
  const [picked, setPicked] = useState<Record<number, number>>({});
  const [at, setAt] = useState(0);
  const [left, setLeft] = useState(minutes * 60);

  const start = () => {
    setQs(pool.flatMap((p) => pick(p.questions, p.count).map((q) => ({ ...q, subject: p.subject }))));
    setPicked({});
    setAt(0);
    setLeft(minutes * 60);
    setStage("test");
    toTop();
  };
  /* Bring the top of the mock into view when it starts and when it is marked. */
  const toTop = () => requestAnimationFrame(() => document.querySelector(".tm-run")?.scrollIntoView({ block: "start" }));
  const finish = () => { setStage("done"); toTop(); };

  useEffect(() => {
    if (stage !== "test") return;
    if (left <= 0) { finish(); return; }
    const t = setTimeout(() => setLeft((s) => s - 1), 1000);
    return () => clearTimeout(t);
  }, [stage, left]);

  const score = useMemo(() => qs.reduce((n, q, i) => n + (picked[i] === q.answer ? 1 : 0), 0), [qs, picked]);
  const bySubject = useMemo(() => pool.map((p) => {
    const mine = qs.map((q, i) => ({ q, i })).filter((x) => x.q.subject === p.subject);
    return { subject: p.subject, n: mine.length, right: mine.filter((x) => picked[x.i] === x.q.answer).length };
  }), [pool, qs, picked]);
  const answered = Object.keys(picked).length;

  if (stage === "start") {
    return (
      <div className="tm-start x3-card">
        <div className="tm-big"><b>{total}</b> <span>MCQs</span><i /><b>{minutes}</b> <span>minutes</span></div>
        <div className="tm-split" aria-hidden="true">
          {pool.map((p) => <i key={p.subject} style={{ flexGrow: p.count, background: p.colour }} />)}
        </div>
        <ul className="tm-keys">
          {pool.map((p) => <li key={p.subject}><i style={{ background: p.colour }} />{p.subject}<b>{p.count}</b></li>)}
        </ul>
        <p>{note}</p>
        <button type="button" className="x3-btn x3-blue x3-big" onClick={start}>Start the mock</button>
      </div>
    );
  }

  if (stage === "test") {
    const q = qs[at]!;
    const mine = picked[at];
    return (
      <div className="tm-run">
        <div className="tm-bar x3-card" role="timer" aria-live="off">
          <b>{clock(Math.max(left, 0))}</b>
          <span className="tm-prog" aria-label={`${answered} of ${qs.length} answered`}><i style={{ width: `${(answered / qs.length) * 100}%` }} /></span>
          <small>{answered}/{qs.length}</small>
          <button type="button" className="x3-btn x3-dark" onClick={finish}>Finish</button>
        </div>

        <article className="pq tm-q x3-card">
          <div className="tm-qhead"><span style={{ "--c": colour[q.subject] } as React.CSSProperties}>{q.subject}</span><small>Question {at + 1} of {qs.length}</small></div>
          <h3><StemText text={q.stem} /></h3>
          <Figure svg={q.figure} />
          <ol className="pick">
            {q.options.map((o, j) => (
              <li key={j}>
                <button type="button" className={j === mine ? "on" : ""} aria-pressed={j === mine}
                  onClick={() => { setPicked({ ...picked, [at]: j }); }}>
                  <b>{letters[j]}</b>{" "}<span>{rich(o)}</span>
                </button>
              </li>
            ))}
          </ol>
          <div className="tm-nav">
            <button type="button" className="x3-btn x3-line" disabled={at === 0} onClick={() => setAt(at - 1)}>Back</button>
            {at < qs.length - 1
              ? <button type="button" className="x3-btn x3-blue" onClick={() => setAt(at + 1)}>Next</button>
              : <button type="button" className="x3-btn x3-blue" onClick={finish}>See my score</button>}
          </div>
        </article>

        <nav className="tm-pal" aria-label="Questions">
          {qs.map((x, i) => (
            <button key={x.id} type="button" aria-current={i === at ? "true" : undefined}
              className={picked[i] !== undefined ? "done" : ""} onClick={() => setAt(i)}>{i + 1}</button>
          ))}
        </nav>
      </div>
    );
  }

  const pct = Math.round((score / qs.length) * 100);
  return (
    <div className="tm-run">
      <div className="tm-result x3-card" aria-live="polite">
        <div className="tm-ring" style={{ "--p": pct } as React.CSSProperties}>
          <svg viewBox="0 0 120 120" aria-hidden="true"><circle cx="60" cy="60" r="52" /><circle cx="60" cy="60" r="52" pathLength="100" /></svg>
          <div><b>{score}<small>/{qs.length}</small></b> <span>{pct}%</span></div>
        </div>
        <div className="tm-sum">
          <p>{fullLabel}, about <b>{Math.round((score / qs.length) * fullMcqs)} / {fullMcqs}</b></p>
          <div className="tm-subs">
            {bySubject.filter((s) => s.n > 0).map((s) => (
              <div key={s.subject} style={{ "--c": colour[s.subject] } as React.CSSProperties}>
                <span>{s.subject}</span><em>{s.right}/{s.n}</em>
                <i><u style={{ width: `${(s.right / s.n) * 100}%` }} /></i>
              </div>
            ))}
          </div>
          <button type="button" className="x3-btn x3-line" onClick={start}>Try a new mock</button>
        </div>
      </div>

      <div className="pub-qs">
        {qs.map((q, i) => {
          const mine = picked[i];
          return (
            <article key={q.id} className="pq x3-card">
              <h3><span data-nosnippet>Q{i + 1}</span>{" "}<span><StemText text={q.stem} /></span></h3>
              <Figure svg={q.figure} />
              <ol className="pick">
                {q.options.map((o, j) => (
                  <li key={j}>
                    <button type="button" className={j === q.answer ? "right" : j === mine ? "wrong" : ""} disabled>
                      <b>{letters[j]}</b>{" "}<span>{rich(o)}</span>
                    </button>
                  </li>
                ))}
              </ol>
              <div className="why">
                <p className="ans"><b>{mine === undefined ? "Not answered." : mine === q.answer ? "Correct." : "Wrong."} Answer: {letters[q.answer]}.</b> {rich(q.options[q.answer])}</p>
                {isBlocks(q.why) ? <Blocks text={q.why} /> : <p>{rich(q.why)}</p>}
              </div>
            </article>
          );
        })}
      </div>
    </div>
  );
}
