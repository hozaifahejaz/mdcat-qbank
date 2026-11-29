"use client";

import { useState } from "react";
import TrackMark from "@/components/experiment4/TrackMark";
import type { Sample, TrackId } from "@/lib/catalogue";

/* Experiment 9's hero question: one real question from each area. The area chips pick which one shows; tapping an
   answer marks it right or wrong and opens the explanation, with why the picked option is wrong when it is. The two
   small cards beside the question come in from the page (left, right) and stay put. */

export type TryArea = { id: TrackId; short: string; colour: string; href: string; open: boolean; exam: string; sample: Sample };

export default function HeroTry({ areas, left, right }: { areas: TryArea[]; left?: React.ReactNode; right?: React.ReactNode }) {
  const [id, setId] = useState<TrackId>(areas[0].id);
  const [pick, setPick] = useState<number | null>(null);
  const a = areas.find((x) => x.id === id) ?? areas[0];
  const s = a.sample;
  const done = pick !== null;

  return (
    <>
      <p className="x9-trylabel">Try one from</p>
      <div className="x9-chips" role="tablist" aria-label="Try a question from">
        {areas.map((x) => (
          <button key={x.id} type="button" role="tab" aria-selected={x.id === id} style={{ ["--c" as string]: x.colour }} onClick={() => { setId(x.id); setPick(null); }}>
            <TrackMark id={x.id} size={16} />{x.short}
          </button>
        ))}
      </div>

      <div className="x9-stage">
        {left}
        <figure key={a.id} className="x9-q" style={{ ["--c" as string]: a.colour }} aria-live="polite">
          <figcaption><span>{a.exam}</span>{s.tag}{!a.open && <small>Opening soon</small>}</figcaption>
          <p className="x9-stem">{s.stem}</p>
          <ol>
            {s.options.map((o, i) => {
              const cls = !done ? "" : i === s.answer ? "right" : i === pick ? "picked" : "dim";
              return (
                <li key={o}>
                  <button type="button" className={cls} disabled={done} onClick={() => setPick(i)}>
                    <i>{"ABCD"[i]}</i>{o}
                    {done && i === s.answer && <Tick />}
                  </button>
                </li>
              );
            })}
          </ol>
          {done ? (
            <div className="x9-why">
              <b>{pick === s.answer ? "Correct" : "Not quite"}</b>
              {pick !== s.answer && s.wrong[pick!] && <p className="x9-wrong">{s.wrong[pick!]}</p>}
              <p>{s.why}</p>
              <div className="x9-whyend">
                <button type="button" onClick={() => setPick(null)}>Try again</button>
                <a href={a.href}>{a.open ? "Practice free" : `See ${a.short}`}<Arrow /></a>
              </div>
            </div>
          ) : (
            <p className="x9-hint">Pick an answer to see the explanation.</p>
          )}
        </figure>
        {right}
      </div>
    </>
  );
}

const Tick = () => <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.6" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="m5 12.5 4.5 4.5L19 7.5" /></svg>;
const Arrow = () => <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6" /></svg>;
