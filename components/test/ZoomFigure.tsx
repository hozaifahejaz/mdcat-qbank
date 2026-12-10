"use client";

import { useEffect, useState } from "react";
import { figureAlt } from "@/components/test/Figure";

/* The drawing that goes with a question: a structure, a circuit, a ray diagram or a set of shapes. Figures are SVG
   drawn in black on a clear background, stored with the question (questions.figure). They are shown as an image, so
   nothing inside one can run, and turned light-on-dark in the dark theme (app.css .qfig).
   A tap opens the drawing across the whole screen, where it can be pinched larger on a phone; a tap or Escape closes
   it. No animation either way. */
export function ZoomFigure({ svg, label }: { svg?: string | null; label?: string }) {
  const [big, setBig] = useState(false);
  useEffect(() => {
    if (!big) return;
    const esc = (e: KeyboardEvent) => { if (e.key === "Escape") setBig(false); };
    window.addEventListener("keydown", esc);
    return () => window.removeEventListener("keydown", esc);
  }, [big]);
  if (!svg || !svg.trim().startsWith("<svg")) return null;
  const src = `data:image/svg+xml;charset=utf-8,${encodeURIComponent(svg)}`;
  const alt = figureAlt(svg, label);
  return (
    <figure className="qfig">
      <button type="button" className="qfig-btn" onClick={() => setBig(true)} aria-label="Enlarge the figure">
        {/* eslint-disable-next-line @next/next/no-img-element */}
        <img src={src} alt={alt} draggable={false} />
      </button>
      {big && (
        <div className="qfig-big" role="dialog" aria-modal="true" aria-label="Figure, enlarged" onClick={() => setBig(false)}>
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img src={src} alt={alt} draggable={false} />
          <button type="button" className="qfig-close" onClick={() => setBig(false)} autoFocus>Close</button>
        </div>
      )}
    </figure>
  );
}
