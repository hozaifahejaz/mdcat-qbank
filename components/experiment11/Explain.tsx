"use client";

import { useState } from "react";
import TrackMark from "@/components/experiment4/TrackMark";
import type { Sample, TrackId } from "@/lib/catalogue";

/* Experiment 11's "see how we explain" block: one real question per area. Tabs pick the area; picking an answer marks
   it and opens the explanation: a short chain of the reasoning, the full why, and why the picked option is wrong when
   it is. */

export type ExplainArea = { id: TrackId; name: string; colour: string; href: string; open: boolean; exam: string; sample: Sample; steps: string[] };

export default function Explain({ areas }: { areas: ExplainArea[] }) {
  const [id, setId] = useState<TrackId>(areas[0].id);
  const [pick, setPick] = useState<number | null>(null);
  const a = areas.find((x) => x.id === id) ?? areas[0];
  const s = a.sample;
  const done = pick !== null;

  return (
    <div className="x11-ex" style={{ ["--c" as string]: a.colour }}>
      {areas.length > 1 && (
        <div className="x11-tabs" role="tablist" aria-label="Question from">
          {areas.map((x) => (
            <button key={x.id} type="button" role="tab" aria-selected={x.id === id} style={{ ["--c" as string]: x.colour }} onClick={() => { setId(x.id); setPick(null); }}>
              <TrackMark id={x.id} size={16} />{x.name}
            </button>
          ))}
        </div>
      )}

      <div className={done ? "x11-exin done" : "x11-exin"} aria-live="polite">
        <div className="x11-exq">
          <p className="x11-tag"><span>{a.exam}</span>{s.tag}</p>
          <p className="x11-stem">{s.stem}</p>
          <ol>
            {s.options.map((o, i) => {
              const cls = !done ? "" : i === s.answer ? "right" : i === pick ? "picked" : "dim";
              return (
                <li key={o}>
                  <button type="button" className={cls} disabled={done} onClick={() => setPick(i)}>
                    <i>{"ABCD"[i]}</i><span>{o}</span>
                  </button>
                </li>
              );
            })}
          </ol>
          {!done && <p className="x11-hint">Pick an answer to see the explanation.</p>}
        </div>

        {done && (
          <div className="x11-exwhy">
            <b className={pick === s.answer ? "ok" : "no"}>{pick === s.answer ? "Correct" : `Not quite. The answer is ${"ABCD"[s.answer]}.`}</b>
            <ol className="x11-chain">
              {a.steps.map((st, i) => <li key={st}><span>{i + 1}</span>{st}</li>)}
            </ol>
            <p>{s.why}</p>
            {pick !== s.answer && s.wrong[pick!] && <p className="x11-wrong"><b>Why not {"ABCD"[pick!]}?</b> {s.wrong[pick!]}</p>}
            <div className="x11-exend">
              <button type="button" onClick={() => setPick(null)}>Try again</button>
              <a href={a.href}>{a.open ? "Practice more, free" : `See ${a.name}`}<Arrow /></a>
            </div>
          </div>
        )}
      </div>
    </div>
  );
}

const Arrow = () => <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6" /></svg>;
