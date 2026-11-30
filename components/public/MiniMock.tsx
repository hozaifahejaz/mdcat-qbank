"use client";

import { useEffect, useMemo, useState } from "react";
import { Figure } from "@/components/test/Figure";
import type { PublicQuestion } from "@/lib/public";
import { rich } from "@/lib/rich";

const letters = ["A", "B", "C", "D"];
type Pool = { subject: string; count: number; questions: PublicQuestion[] }[];

/* Pick n questions from a list at random, without repeats. */
const pick = <T,>(list: T[], n: number) => {
  const a = [...list];
  for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(Math.random() * (i + 1)); [a[i], a[j]] = [a[j]!, a[i]!]; }
  return a.slice(0, n);
};
const clock = (s: number) => `${Math.floor(s / 60)}:${String(s % 60).padStart(2, "0")}`;

/* The free mini mock on /mdcat/mock-test: a short timed paper drawn from the public sample questions, in the same
   subject proportions as the MDCAT, marked at the end with every answer explained. Runs entirely in the browser; no
   account and nothing sent anywhere. */
export default function MiniMock({ pool, minutes, fullMcqs }: { pool: Pool; minutes: number; fullMcqs: number }) {
  const total = pool.reduce((n, p) => n + p.count, 0);
  const [stage, setStage] = useState<"start" | "test" | "done">("start");
  const [qs, setQs] = useState<(PublicQuestion & { subject: string })[]>([]);
  const [picked, setPicked] = useState<Record<number, number>>({});
  const [left, setLeft] = useState(minutes * 60);

  const start = () => {
    setQs(pool.flatMap((p) => pick(p.questions, p.count).map((q) => ({ ...q, subject: p.subject }))));
    setPicked({});
    setLeft(minutes * 60);
    setStage("test");
    window.scrollTo({ top: 0 });
  };
  const finish = () => { setStage("done"); window.scrollTo({ top: 0 }); };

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
      <div className="mock x3-card">
        <h2>Free MDCAT mini mock: {total} MCQs in {minutes} minutes</h2>
        <ul>
          {pool.map((p) => <li key={p.subject}><b>{p.subject}</b> {p.count} {p.count === 1 ? "question" : "questions"}</li>)}
        </ul>
        <p>One minute per question, the same pace as the real paper. No negative marking, so answer every question. You get your score by subject and every answer explained at the end. No sign-up needed.</p>
        <button type="button" className="x3-btn x3-blue x3-big" onClick={start}>Start the mock</button>
      </div>
    );
  }

  return (
    <div className="mock-run">
      {stage === "test" ? (
        <div className="mock-bar x3-card" role="timer" aria-live="off">
          <span><b>{clock(Math.max(left, 0))}</b> left</span>
          <span>{answered} of {qs.length} answered</span>
          <button type="button" className="x3-btn x3-dark" onClick={finish}>Finish</button>
        </div>
      ) : (
        <div className="mock-result x3-card" aria-live="polite">
          <span>Your score</span>
          <b className="big">{score} / {qs.length}</b>
          <p>{Math.round((score / qs.length) * 100)}% correct. At this rate, a full paper of {fullMcqs} MCQs would give about <b>{Math.round((score / qs.length) * fullMcqs)}</b> marks.</p>
          <dl>
            {bySubject.filter((s) => s.n > 0).map((s) => <div key={s.subject}><dt>{s.subject}</dt><dd>{s.right} / {s.n}</dd></div>)}
          </dl>
          <div className="pub-acts">
            <button type="button" className="x3-btn x3-line" onClick={start}>Try a new mock</button>
          </div>
        </div>
      )}

      <div className="pub-qs">
        {qs.map((q, i) => {
          const mine = picked[i];
          return (
            <article key={q.id} className="pq x3-card">
              <h3><span>Q{i + 1}</span><span>{rich(q.stem)}</span></h3>
              <Figure svg={q.figure} />
              <ol className="pick">
                {q.options.map((o, j) => {
                  const state = stage === "done" ? (j === q.answer ? "right" : j === mine ? "wrong" : "") : j === mine ? "on" : "";
                  return (
                    <li key={j}>
                      <button type="button" className={state} disabled={stage === "done"} aria-pressed={j === mine} onClick={() => setPicked({ ...picked, [i]: j })}>
                        <b>{letters[j]}</b><span>{rich(o)}</span>
                      </button>
                    </li>
                  );
                })}
              </ol>
              {stage === "done" && (
                <div className="why">
                  <p className="ans"><b>{mine === undefined ? "Not answered." : mine === q.answer ? "Correct." : "Wrong."} Answer: {letters[q.answer]}.</b> {rich(q.options[q.answer])}</p>
                  <p>{rich(q.why)}</p>
                </div>
              )}
            </article>
          );
        })}
      </div>
      {stage === "test" && <div className="pub-acts"><button type="button" className="x3-btn x3-blue x3-big" onClick={finish}>Finish and see my score</button></div>}
    </div>
  );
}
