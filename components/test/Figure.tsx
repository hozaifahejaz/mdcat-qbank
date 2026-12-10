/* The drawing that goes with a question: a structure, a circuit, a ray diagram or a set of shapes. Figures are SVG
   drawn in black on a clear background, stored with the question (questions.figure). They are shown as an image, so
   nothing inside one can run, and turned light-on-dark in the dark theme (app.css .qfig). */
/* A description for screen readers: the drawing's own title if it has one, otherwise the labels written on it
   ("Diagram labelled P, Q, R, S"), so each figure is told apart from the next. */
export function figureAlt(svg: string, label?: string) {
  if (label) return label;
  const title = /<title[^>]*>([^<]{1,200})<\/title>/i.exec(svg)?.[1]?.trim();
  if (title) return title;
  const words = [...svg.matchAll(/<text\b[^>]*>([\s\S]*?)<\/text>/gi)]
    .map((m) => m[1]!.replace(/<[^>]+>/g, "").replace(/&amp;/g, "&").replace(/&lt;/g, "<").replace(/&gt;/g, ">").replace(/\s+/g, " ").trim())
    .filter(Boolean);
  const uniq = [...new Set(words)].slice(0, 12);
  return uniq.length ? `Diagram labelled ${uniq.join(", ")}` : "Diagram for this question";
}

export function Figure({ svg, label }: { svg?: string | null; label?: string }) {
  if (!svg || !svg.trim().startsWith("<svg")) return null;
  return (
    <figure className="qfig">
      <img src={`data:image/svg+xml;charset=utf-8,${encodeURIComponent(svg)}`} alt={figureAlt(svg, label)} draggable={false} />
    </figure>
  );
}
