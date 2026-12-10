/* The drawing that goes with a question: a structure, a circuit, a ray diagram or a set of shapes. Figures are SVG
   drawn in black on a clear background, stored with the question (questions.figure). They are shown as an image, so
   nothing inside one can run, and turned light-on-dark in the dark theme (app.css .qfig, public.css .pub .qfig). The
   same component draws figures on the public pages, which carry no framework script: it is plain markup. */
export function Figure({ svg, label }: { svg?: string | null; label?: string }) {
  if (!svg || !svg.trim().startsWith("<svg")) return null;
  return (
    <figure className="qfig">
      {/* eslint-disable-next-line @next/next/no-img-element */}
      <img src={figureSrc(svg)} alt={label || figureAlt(svg)} draggable={false} />
    </figure>
  );
}

export const figureSrc = (svg: string) => `data:image/svg+xml;charset=utf-8,${encodeURIComponent(svg)}`;

/* Words for a screen reader: the labels written in the drawing (axis titles, values, letters), which is most of what a
   sighted student reads off it. Structures drawn as outlines have none, and get the plain description. */
export function figureAlt(svg: string): string {
  const ent: Record<string, string> = { amp: "&", lt: "<", gt: ">", quot: '"', apos: "'" };
  const words = [...svg.matchAll(/<(?:text|tspan)\b[^>]*>([^<]+)</g)]
    .map((m) => m[1]!.replace(/&(#x?[0-9a-f]+|\w+);/gi, (all, e: string) => e[0] === "#" ? String.fromCodePoint(parseInt(e.slice(e[1] === "x" ? 2 : 1), e[1] === "x" ? 16 : 10)) : ent[e] ?? all).trim())
    .filter(Boolean);
  const uniq = [...new Set(words)].slice(0, 24);
  return uniq.length ? `Figure for this question, labelled: ${uniq.join(", ")}` : "Figure for this question";
}
