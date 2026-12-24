"use client";

import { useState } from "react";
import { markProblem } from "@/lib/marks";

/* A marks-to-percentage calculator: marks obtained out of a total, the percentage, and where it stands against the
   lines the page passes in (pass marks, eligibility). Nothing is sent anywhere. */
export default function Percent({ label, total, eg, lines }: { label: string; total: number; eg: string; lines: { name: string; pct: number }[] }) {
  const [got, setGot] = useState("");
  const [of, setOf] = useState(String(total));
  const g = parseFloat(got), t = parseFloat(of);
  const ok = Number.isFinite(g) && Number.isFinite(t) && t > 0 && g >= 0 && g <= t;
  const bad = markProblem(got, of, label);
  const pct = ok ? (g / t) * 100 : 0;
  return (
    <div className="calc">
      <form className="x3-card" onSubmit={(e) => e.preventDefault()}>
        <fieldset>
          <legend>{label}</legend>
          <div className="pair">
            <label><span>Marks obtained</span><input inputMode="decimal" value={got} onChange={(e) => setGot(e.target.value)} placeholder={eg} aria-invalid={!!bad} /></label>
            <span>out of</span>
            <label><span>Total marks</span><input inputMode="decimal" value={of} onChange={(e) => setOf(e.target.value)} /></label>
          </div>
          {bad && <small className="bad" role="alert">{bad}</small>}
        </fieldset>
      </form>
      <div className="out x3-card" aria-live="polite">
        <span>Your percentage</span>
        <b className="big">{ok ? `${pct.toFixed(2)}%` : "—"}</b>
        <dl>
          {lines.map((l) => {
            const need = Math.ceil((t * l.pct) / 100);
            return <div key={l.name}><dt>{l.name} ({l.pct}%{Number.isFinite(t) && t > 0 ? `, ${need} marks` : ""})</dt><dd>{ok ? (pct >= l.pct ? "Yes" : "No") : "—"}</dd></div>;
          })}
        </dl>
        {!ok && <p className="note">Enter your marks.</p>}
      </div>
    </div>
  );
}
