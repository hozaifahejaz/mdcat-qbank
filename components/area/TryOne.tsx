"use client";

import { useState } from "react";
import type { Track } from "@/lib/catalogue";

const letters = ["A", "B", "C", "D", "E"];

/* One question from the area's bank, answered right on its page: pick an option and it is marked, with the reason it's
   right and, for a wrong pick, why that option isn't. The whole text is in the page either way. */
export default function TryOne({ area }: { area: Track }) {
  const q = area.sample;
  const [picked, setPicked] = useState<number | null>(null);
  const done = picked !== null;
  const state = (i: number) => (!done ? "" : i === q.answer ? "right" : i === picked ? "wrong" : "dim");
  const why = done && picked !== q.answer ? q.wrong[picked] : undefined;

  return (
    <div className="xa-try" style={{ ["--c" as string]: area.colour }}>
      <div className="xa-q x3-card">
        <p className="xa-tag">{q.tag}</p>
        <h3>{q.stem}</h3>
        <ol className="xa-opts">
          {q.options.map((o, i) => (
            <li key={i}>
              <button type="button" className={state(i)} disabled={done} aria-pressed={picked === i} onClick={() => setPicked(i)}>
                <b>{letters[i]}</b><span>{o}</span>
                {done && i === q.answer && <Tick />}
                {done && i === picked && i !== q.answer && <Cross />}
              </button>
            </li>
          ))}
        </ol>
      </div>
      <div className={done ? "xa-why x3-card open" : "xa-why x3-card"} role="status">
        {done ? (
          <>
            <p className={picked === q.answer ? "xa-verdict ok" : "xa-verdict"}>{picked === q.answer ? "Correct." : `Not quite. It's ${letters[q.answer]}.`}</p>
            <p>{q.why}</p>
            {why && <p className="xa-mute"><b>Why not {letters[picked!]}:</b> {why}</p>}
            <button type="button" className="xa-again" onClick={() => setPicked(null)}>Try again</button>
          </>
        ) : (
          <>
            <p className="xa-wait">Pick an answer.</p>
            <p className="xa-mute">The explanation opens here, with why each wrong option is wrong.</p>
          </>
        )}
      </div>
    </div>
  );
}

const Tick = () => <svg className="xa-mk" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.6" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12.5l4.5 4.5L19 7.5" /></svg>;
const Cross = () => <svg className="xa-mk" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.6" strokeLinecap="round" aria-hidden="true"><path d="M7 7l10 10M17 7 7 17" /></svg>;
