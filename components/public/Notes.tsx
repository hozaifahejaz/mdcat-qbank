import type { Note } from "@/lib/notes";

/* Short revision notes under the questions on a chapter page: headed groups of points, a table of names and numbers,
   and the usual mix-ups. Plain HTML, no script. Styles: .cn-* in app/public.css. */
/* Keep a short formula on one line: no break next to a divide or times sign. */
const tidy = (t: string) => t.replace(/ ([÷×]) /g, "\u00a0$1\u00a0");

/* Two columns of about equal height: of every way to share the cards out, take the one with the smallest difference.
   A card keeps its place in the reading order as a CSS order, which the one-column phone layout uses. */
function columns(sections: Note["sections"]) {
  const size = sections.map((s) => 3.2 + s.points.reduce((n, p) => n + Math.ceil(p.length / 50) * 1.05 + 0.45, 0));
  const split = (n: number) => {
    const total = size.slice(0, n).reduce((a, b) => a + b, 0);
    let best = 0, gap = Infinity;
    for (let m = 0; m < 1 << n; m += 2) {   // bit i set = card i in the right column; card 0 stays left
      const right = size.reduce((t, v, i) => t + (i < n && m >> i & 1 ? v : 0), 0);
      const d = Math.abs(total - 2 * right);
      if (d < gap) { gap = d; best = m; }
    }
    return { best, gap };
  };
  // When no split comes out level, the last card runs full width under the two columns instead.
  let n = sections.length, pick = split(n);
  if (pick.gap > 4 && n > 2) { n -= 1; pick = split(n); }
  const cols: { s: Note["sections"][number]; i: number }[][] = [[], []];
  sections.slice(0, n).forEach((s, i) => cols[pick.best >> i & 1].push({ s, i }));
  return { cols, wide: sections.slice(n).map((s, k) => ({ s, i: n + k })) };
}

export default function Notes({ note, chapter }: { note: Note; chapter: string }) {
  const { cols, wide } = columns(note.sections);
  const card = (s: Note["sections"][number], i: number, cls?: string) => (
    <article key={s.h} className={cls} style={{ order: i }}>
      <h3>{s.h}</h3>
      <ul>{s.points.map((p) => <li key={p}>{tidy(p)}</li>)}</ul>
    </article>
  );
  return (
    <section className="cn" aria-label={`${chapter} notes`}>
      <h2>{chapter} in short</h2>
      <div className="cn-grid">
        {cols.map((col, c) => (
          <div className="cn-col" key={c}>
            {col.map(({ s, i }) => card(s, i))}
          </div>
        ))}
        {wide.map(({ s, i }) => card(s, i, "cn-wide"))}
      </div>

      <h2>Know these by heart</h2>
      <table className="pub-table cn-facts">
        <tbody>
          {note.facts.map(([k, v]) => <tr key={k}><td>{k}</td><td>{tidy(v)}</td></tr>)}
        </tbody>
      </table>

      <h2>Where marks are lost</h2>
      <ol className="cn-slips">
        {note.slips.map((s) => <li key={s}>{tidy(s)}</li>)}
      </ol>
    </section>
  );
}
