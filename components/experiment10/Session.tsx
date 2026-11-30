"use client";

import { useState } from "react";
import { rich } from "@/lib/rich";
import { B } from "./data";
import I from "./I";

type Q = { id: string; stem: string; options: string[]; answer: number; why: string; wrong: Record<string, string>; subject: string; chapter: string };

/* A practice set with nothing else on screen: the question, four answers, the explanation, Next. At the end, the
   score and the one thing to do about it. */
export default function Session({ set }: { set: Q[] }) {
  const [at, setAt] = useState(0);
  const [picks, setPicks] = useState<(number | null)[]>(() => set.map(() => null));
  const [saved, setSaved] = useState<string[]>([]);
  const [others, setOthers] = useState(false);
  const [done, setDone] = useState(false);

  const q = set[at];
  const pick = picks[at];
  const answered = pick !== null;
  const right = picks.filter((p, i) => p === set[i].answer).length;

  const choose = (i: number) => { if (!answered) setPicks((x) => x.map((p, k) => (k === at ? i : p))); };
  const next = () => {
    setOthers(false);
    if (at < set.length - 1) { setAt(at + 1); window.scrollTo(0, 0); } else setDone(true);
  };

  if (done) {
    const missed = set.filter((s, i) => picks[i] !== s.answer);
    return (
      <div className="q10">
        <header className="q10-top"><a className="q10-x" href={`${B}/home`} aria-label="Close"><I n="x" size={20} /></a><span /></header>
        <main className="q10-end">
          <div className="q10-ring" style={{ ["--p" as string]: right / set.length }}><b>{right}</b><small>of {set.length}</small></div>
          <h1>{right >= 8 ? "Excellent work" : right >= 5 ? "Good session" : "A good start"}</h1>
          <p className="q10-sub">{missed.length === 0 ? "Every answer right." : `${missed.length} to look at again. They are saved in My mistakes.`}</p>
          {missed.length > 0 && (
            <ul className="q10-missed">
              {missed.slice(0, 4).map((m) => <li key={m.id}><b>{m.subject === "Logical Reasoning" ? "Reasoning" : m.subject}</b>{m.chapter}</li>)}
              {missed.length > 4 && <li className="more">and {missed.length - 4} more</li>}
            </ul>
          )}
          <div className="q10-endgo">
            <a className="b10 b10-soft b10-big" href={`${B}/home`}>Back home</a>
            <a className="b10 b10-blue b10-big" href={`${B}/session`}>{missed.length ? "Retry mistakes" : "Ten more"}</a>
          </div>
        </main>
      </div>
    );
  }

  const isSaved = saved.includes(q.id);
  const wrongs = Object.entries(q.wrong).filter(([k]) => Number(k) !== q.answer);
  return (
    <div className="q10">
      <header className="q10-top">
        <a className="q10-x" href={`${B}/home`} aria-label="End practice"><I n="x" size={20} /></a>
        <div className="q10-track" aria-label={`Question ${at + 1} of ${set.length}`}>
          {set.map((s, i) => (
            <span key={s.id} className={picks[i] === null ? (i === at ? "now" : "") : picks[i] === s.answer ? "good" : "bad"} />
          ))}
        </div>
        <span className="q10-n">{at + 1}/{set.length}</span>
      </header>

      <main className="q10-body">
        <div className="q10-meta">
          <span>{q.subject} · {q.chapter}</span>
          <button type="button" className={isSaved ? "q10-save on" : "q10-save"} aria-pressed={isSaved} onClick={() => setSaved((x) => (isSaved ? x.filter((y) => y !== q.id) : [...x, q.id]))}>
            <I n="bookmark" size={16} />{isSaved ? "Saved" : "Save"}
          </button>
        </div>
        <h1 className="q10-stem">{rich(q.stem)}</h1>
        <ul className="q10-opts">
          {q.options.map((o, i) => {
            const state = !answered ? "" : i === q.answer ? "good" : i === pick ? "bad" : "dim";
            return (
              <li key={i}>
                <button type="button" className={`q10-opt ${state}`} onClick={() => choose(i)} disabled={answered}>
                  <b>{"ABCD"[i]}</b><span>{rich(o)}</span>
                  {answered && i === q.answer && <i className="ok"><I n="check" size={16} w={2.6} /></i>}
                  {answered && i === pick && i !== q.answer && <i className="no"><I n="x" size={16} w={2.6} /></i>}
                </button>
              </li>
            );
          })}
        </ul>

        {answered && (
          <section className={pick === q.answer ? "q10-why good" : "q10-why bad"}>
            <p className="q10-verdict">{pick === q.answer ? "Correct" : `The answer is ${"ABCD"[q.answer]}`}</p>
            <p>{rich(q.why)}</p>
            {wrongs.length > 0 && (
              <>
                <button type="button" className="q10-others" aria-expanded={others} onClick={() => setOthers(!others)}>
                  Why the other answers are wrong<I n="down" size={16} />
                </button>
                {others && (
                  <ul className="q10-wrong">
                    {wrongs.map(([k, v]) => <li key={k}><b>{"ABCD"[Number(k)]}</b><span>{rich(v)}</span></li>)}
                  </ul>
                )}
              </>
            )}
          </section>
        )}
      </main>

      <footer className="q10-foot">
        <div className="q10-footin">
          <span className="q10-score">{right} right so far</span>
          <button type="button" className="b10 b10-blue b10-big" disabled={!answered} onClick={next}>
            {at < set.length - 1 ? "Next" : "See result"}<I n="arrow" size={18} w={2.2} />
          </button>
        </div>
      </footer>
    </div>
  );
}
