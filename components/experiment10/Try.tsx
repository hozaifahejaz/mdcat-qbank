"use client";

import { useState } from "react";
import type { Sample } from "@/lib/catalogue";
import { B } from "./data";
import I from "./I";

/* The landing page's question: answer it right there, see why, then the one next step. */
export default function Try({ q, exam }: { q: Sample; exam: string }) {
  const [pick, setPick] = useState<number | null>(null);
  const done = pick !== null;
  const right = pick === q.answer;
  return (
    <div className="t10-card">
      <div className="t10-top">
        <span className="t10-chip">{exam}</span>
        <span className="t10-tag">{q.tag}</span>
      </div>
      <p className="t10-stem">{q.stem}</p>
      <ul className="t10-opts">
        {q.options.map((o, i) => {
          const state = !done ? "" : i === q.answer ? "good" : i === pick ? "bad" : "dim";
          return (
            <li key={o}>
              <button type="button" className={`t10-opt ${state}`} onClick={() => !done && setPick(i)} disabled={done} aria-pressed={pick === i}>
                <b>{"ABCD"[i]}</b><span>{o}</span>
                {done && i === q.answer && <i className="ok"><I n="check" size={16} w={2.4} /></i>}
                {done && i === pick && i !== q.answer && <i className="no"><I n="x" size={16} w={2.4} /></i>}
              </button>
            </li>
          );
        })}
      </ul>
      {done ? (
        <div className="t10-why">
          <p><b>{right ? "Right." : "Not quite."}</b> {q.why}</p>
          <a className="b10 b10-blue" href={`${B}/signin`}>Keep practicing free<I n="arrow" size={16} w={2.2} /></a>
        </div>
      ) : (
        <p className="t10-hint">Pick an answer to see the explanation.</p>
      )}
    </div>
  );
}
