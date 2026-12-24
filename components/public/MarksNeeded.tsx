"use client";

import { useState } from "react";
import { markProblem } from "@/lib/marks";

type Group = { key: string; name: string; label: string; colleges: [string, number][] };

/* The reverse of the aggregate calculator: FSc and matric marks in, and for each college the MDCAT score that reaches
   its last closing merit. A target aggregate of the student's own can be added. Nothing is sent anywhere. */
export default function MarksNeeded({ groups, weights, total, pass }: { groups: Group[]; weights: { mdcat: number; hssc: number; ssc: number }; total: number; pass: number }) {
  const [fsc, setFsc] = useState(""), [fscOf, setFscOf] = useState("1200");
  const [mat, setMat] = useState(""), [matOf, setMatOf] = useState("1200");
  const [own, setOwn] = useState("");
  const [g, setG] = useState(groups[0]!.key);
  const pct = (a: string, b: string) => { const x = parseFloat(a), y = parseFloat(b); return Number.isFinite(x) && Number.isFinite(y) && y > 0 && x >= 0 && x <= y ? (x / y) * 100 : null; };
  const f = pct(fsc, fscOf), m = pct(mat, matOf);
  const bad = { f: markProblem(fsc, fscOf, "FSc or HSSC"), m: markProblem(mat, matOf, "Matric or SSC") };
  const ready = f !== null && m !== null;
  const floor = Math.ceil((total * pass) / 100);
  const need = (agg: number) => {
    if (!ready) return null;
    const n = Math.ceil((((agg - (f! * weights.hssc) / 100 - (m! * weights.ssc) / 100) / weights.mdcat) * 100 * total) / 100 - 1e-9);
    return Math.max(n, floor);
  };
  const show = (n: number | null) => (n === null ? "—" : n > total ? "Out of reach" : `${n} / ${total}`);
  const target = parseFloat(own);
  const ownNeed = Number.isFinite(target) && target > 0 && target <= 100 ? need(target) : null;
  const group = groups.find((x) => x.key === g)!;
  const base = ready ? (f! * weights.hssc) / 100 + (m! * weights.ssc) / 100 : null;
  return (
    <>
      <div className="calc">
        <form className="x3-card" onSubmit={(e) => e.preventDefault()}>
          <fieldset>
            <legend>FSc or HSSC ({weights.hssc}%)</legend>
            <div className="pair">
              <label><span>Marks obtained</span><input inputMode="decimal" value={fsc} onChange={(e) => setFsc(e.target.value)} placeholder="e.g. 1000" aria-invalid={!!bad.f} /></label>
              <span>out of</span>
              <label><span>Total marks</span><input inputMode="decimal" value={fscOf} onChange={(e) => setFscOf(e.target.value)} /></label>
            </div>
            {bad.f && <small className="bad" role="alert">{bad.f}</small>}
          </fieldset>
          <fieldset>
            <legend>Matric or SSC ({weights.ssc}%)</legend>
            <div className="pair">
              <label><span>Marks obtained</span><input inputMode="decimal" value={mat} onChange={(e) => setMat(e.target.value)} placeholder="e.g. 1100" aria-invalid={!!bad.m} /></label>
              <span>out of</span>
              <label><span>Total marks</span><input inputMode="decimal" value={matOf} onChange={(e) => setMatOf(e.target.value)} /></label>
            </div>
            {bad.m && <small className="bad" role="alert">{bad.m}</small>}
          </fieldset>
          <fieldset>
            <legend>Your own target (optional)</legend>
            <label><span>Aggregate you want, in %</span><input inputMode="decimal" value={own} onChange={(e) => setOwn(e.target.value)} placeholder="e.g. 92" /></label>
          </fieldset>
        </form>
        <div className="out x3-card" aria-live="polite">
          <span>{ownNeed !== null ? `MDCAT marks for ${target}%` : "FSc and matric give you"}</span>
          <b className="big">{ownNeed !== null ? show(ownNeed) : base !== null ? `${base.toFixed(2)}%` : "—"}</b>
          <dl>
            <div><dt>Most MDCAT can add ({weights.mdcat}%)</dt><dd>{weights.mdcat}</dd></div>
            <div><dt>Highest aggregate you can reach</dt><dd>{base !== null ? `${(base + weights.mdcat).toFixed(2)}%` : "—"}</dd></div>
            <div><dt>Pass mark for MBBS</dt><dd>{floor} / {total}</dd></div>
          </dl>
          {!ready && <p className="note">Enter your FSc and matric marks. Use your FSc Part 1 marks doubled if Part 2 is not out yet.</p>}
        </div>
      </div>

      <section className="tl-sec">
        <nav className="tl-tabs" aria-label="Colleges in">
          {groups.map((x) => <a key={x.key} href={`#${x.key}`} aria-current={x.key === g ? "page" : undefined} onClick={(e) => { e.preventDefault(); setG(x.key); }}>{x.name}</a>)}
        </nav>
        <table className="pub-table tight" id={group.key}>
          <thead><tr><th>College<small>{group.label}</small></th><th className="n">Closing merit</th><th className="n">MDCAT needed</th></tr></thead>
          <tbody>
            {group.colleges.map(([name, agg]) => {
              const n = need(agg);
              return <tr key={name}><td>{name}</td><td className="n">{agg.toFixed(2)}%</td><td className="n">{n === null ? "—" : n > total ? "Out of reach" : n}</td></tr>;
            })}
          </tbody>
        </table>
      </section>
    </>
  );
}
