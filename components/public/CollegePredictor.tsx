"use client";

import { useState } from "react";
import { markProblem } from "@/lib/marks";

export type PredictGroup = { key: string; name: string; label: string; colleges: { name: string; href?: string; merit: number }[] };

/* "Which medical college can I get?": FSc, matric and MDCAT in, the aggregate out, and every college whose last closing
   merit that aggregate reaches. Groups are a province's public MBBS list, Punjab's private list and the BDS lists.
   Nothing is sent anywhere. */
export default function CollegePredictor({ groups, weights, total }: { groups: PredictGroup[]; weights: { mdcat: number; hssc: number; ssc: number }; total: number }) {
  const [score, setScore] = useState("");
  const [fsc, setFsc] = useState(""), [fscOf, setFscOf] = useState("1200");
  const [mat, setMat] = useState(""), [matOf, setMatOf] = useState("1200");
  const [g, setG] = useState(groups[0]!.key);
  const pct = (a: string, b: string) => { const x = parseFloat(a), y = parseFloat(b); return Number.isFinite(x) && Number.isFinite(y) && y > 0 && x >= 0 && x <= y ? (x / y) * 100 : null; };
  const s = pct(score, String(total)), f = pct(fsc, fscOf), m = pct(mat, matOf);
  const bad = { s: markProblem(score, total, "MDCAT"), f: markProblem(fsc, fscOf, "FSc or HSSC"), m: markProblem(mat, matOf, "Matric or SSC") };
  const agg = s !== null && f !== null && m !== null ? (s * weights.mdcat + f * weights.hssc + m * weights.ssc) / 100 : null;
  const group = groups.find((x) => x.key === g)!;
  const fits = (c: { merit: number }) => agg !== null && agg >= c.merit;
  const counts = groups.map((x) => ({ key: x.key, n: agg === null ? null : x.colleges.filter(fits).length }));
  const gap = (c: { merit: number }) => (agg === null ? "" : agg >= c.merit ? "In reach" : `${(c.merit - agg).toFixed(2)} short`);
  return (
    <>
      <div className="calc">
        <form className="x3-card" onSubmit={(e) => e.preventDefault()}>
          <fieldset>
            <legend>MDCAT ({weights.mdcat}%)</legend>
            <label><span>Your score out of {total}</span><input inputMode="decimal" value={score} onChange={(e) => setScore(e.target.value)} placeholder="e.g. 160" aria-invalid={!!bad.s} /></label>
            {bad.s && <small className="bad" role="alert">{bad.s}</small>}
          </fieldset>
          <fieldset>
            <legend>FSc or HSSC ({weights.hssc}%)</legend>
            <div className="pair">
              <label><span>Marks obtained</span><input inputMode="decimal" value={fsc} onChange={(e) => setFsc(e.target.value)} placeholder="e.g. 1050" aria-invalid={!!bad.f} /></label>
              <span>out of</span>
              <label><span>Total marks</span><input inputMode="decimal" value={fscOf} onChange={(e) => setFscOf(e.target.value)} /></label>
            </div>
            {bad.f && <small className="bad" role="alert">{bad.f}</small>}
          </fieldset>
          <fieldset>
            <legend>Matric or SSC ({weights.ssc}%)</legend>
            <div className="pair">
              <label><span>Marks obtained</span><input inputMode="decimal" value={mat} onChange={(e) => setMat(e.target.value)} placeholder="e.g. 1120" aria-invalid={!!bad.m} /></label>
              <span>out of</span>
              <label><span>Total marks</span><input inputMode="decimal" value={matOf} onChange={(e) => setMatOf(e.target.value)} /></label>
            </div>
            {bad.m && <small className="bad" role="alert">{bad.m}</small>}
          </fieldset>
        </form>
        <div className="out x3-card" aria-live="polite">
          <span>Your aggregate</span>
          <b className="big">{agg !== null ? `${agg.toFixed(2)}%` : "—"}</b>
          <dl>
            {groups.map((x) => {
              const n = counts.find((c) => c.key === x.key)!.n;
              return <div key={x.key}><dt>{x.name}</dt><dd>{n === null ? "—" : `${n} of ${x.colleges.length}`}</dd></div>;
            })}
          </dl>
          {agg === null && <p className="note">Enter all three. Use your FSc Part 1 marks doubled if Part 2 is not out yet.</p>}
        </div>
      </div>

      <section className="tl-sec">
        <nav className="tl-tabs" aria-label="Colleges in">
          {groups.map((x) => <a key={x.key} href={`#${x.key}`} aria-current={x.key === g ? "page" : undefined} onClick={(e) => { e.preventDefault(); setG(x.key); }}>{x.name}</a>)}
        </nav>
        <table className="pub-table tight" id={group.key}>
          <thead><tr><th>College<small>{group.label}</small></th><th className="n">Closing merit</th><th className="n">You</th></tr></thead>
          <tbody>
            {group.colleges.map((c) => (
              <tr key={c.name} className={fits(c) ? "ok" : undefined}>
                <td>{c.href ? <a href={c.href}>{c.name}</a> : c.name}</td>
                <td className="n">{c.merit.toFixed(2)}%</td>
                <td className="n">{agg === null ? "—" : fits(c) ? <b>{gap(c)}</b> : gap(c)}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </section>
    </>
  );
}
