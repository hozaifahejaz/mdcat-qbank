"use client";

import { useState } from "react";

/* IBCC equivalence for O and A level students, on IBCC's grade table: A* 90 (from the 2021 session; IBCC sets a
   higher A* figure per subject each session), A 85, B 75, C 65, D 55, E 45. Matric equivalent: the eight O level
   subjects out of 800. FSc equivalent: those 800 plus the three A level subjects, out of 1,100. Nothing is sent. */
/* PMDC's least FSc or equivalent for MBBS and BDS; the same figure as entry.hssc in lib/public.ts (kept here so the
   client bundle does not pull in that file). */
const minFsc = 60;
const marks: Record<string, number> = { A: 85, B: 75, C: 65, D: 55, E: 45 };
const grades = ["A*", "A", "B", "C", "D", "E"];
const oLevel = ["English", "Urdu", "Islamiyat", "Pakistan Studies", "Mathematics", "Physics", "Chemistry", "Biology"];
const aLevel = ["Biology", "Chemistry", "Physics"];

export default function Ibcc({ weights }: { weights: { hssc: number; ssc: number } }) {
  const [o, setO] = useState<string[]>(oLevel.map(() => ""));
  const [a, setA] = useState<string[]>(aLevel.map(() => ""));
  const [star, setStar] = useState("90");
  const s = Math.min(100, Math.max(90, parseFloat(star) || 90));
  const m = (g: string) => (g === "A*" ? s : marks[g] ?? 0);
  const oDone = o.every(Boolean), aDone = a.every(Boolean);
  const oTotal = o.reduce((n, g) => n + m(g), 0);
  const aTotal = a.reduce((n, g) => n + m(g), 0);
  const ssc = (oTotal / 800) * 100;
  const hssc = ((oTotal + aTotal) / 1100) * 100;
  const pick = (list: string[], set: (x: string[]) => void, i: number, v: string) => set(list.map((x, j) => (j === i ? v : x)));
  const box = (name: string, v: string, on: (v: string) => void, key: string) => (
    <label key={key}><span>{name}</span>
      <select value={v} onChange={(e) => on(e.target.value)}>
        <option value="">Grade</option>
        {grades.map((g) => <option key={g} value={g}>{g}</option>)}
      </select>
    </label>
  );
  return (
    <div className="calc">
      <form className="x3-card" onSubmit={(e) => e.preventDefault()}>
        <fieldset>
          <legend>O level (8 subjects)</legend>
          <div className="grades">{oLevel.map((n, i) => box(n, o[i]!, (v) => pick(o, setO, i, v), `o${n}`))}</div>
        </fieldset>
        <fieldset>
          <legend>A level (pre-medical)</legend>
          <div className="grades">{aLevel.map((n, i) => box(n, a[i]!, (v) => pick(a, setA, i, v), `a${n}`))}</div>
        </fieldset>
        <fieldset>
          <legend>Marks for an A*</legend>
          <label><span>90, or the figure IBCC gives your subject and session</span><input inputMode="decimal" value={star} onChange={(e) => setStar(e.target.value)} /></label>
        </fieldset>
      </form>
      <div className="out x3-card" aria-live="polite">
        <span>FSc (HSSC) equivalent</span>
        <b className="big">{oDone && aDone ? `${hssc.toFixed(2)}%` : "—"}</b>
        <dl>
          <div><dt>Matric (SSC) equivalent</dt><dd>{oDone ? `${ssc.toFixed(2)}%` : "—"}</dd></div>
          <div><dt>O level marks, out of 800</dt><dd>{oDone ? oTotal : "—"}</dd></div>
          <div><dt>With A level, out of 1,100</dt><dd>{oDone && aDone ? oTotal + aTotal : "—"}</dd></div>
          <div><dt>Eligible for MBBS ({minFsc}% FSc)</dt><dd>{oDone && aDone ? (hssc >= minFsc ? "Yes" : "No") : "—"}</dd></div>
          <div><dt>Adds to your aggregate</dt><dd>{oDone && aDone ? (hssc * weights.hssc / 100 + ssc * weights.ssc / 100).toFixed(2) : "—"}</dd></div>
        </dl>
        {!(oDone && aDone) && <p className="note">Pick a grade for every subject.</p>}
      </div>
    </div>
  );
}
