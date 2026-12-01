import type { Note } from "@/lib/notes";

/* Short revision notes under the questions on a chapter page: headed groups of points, a table of names and numbers,
   and the usual mix-ups. Plain HTML, no script. Styles: .cn-* in app/public.css. */
export default function Notes({ note, chapter }: { note: Note; chapter: string }) {
  return (
    <section className="cn" aria-label={`${chapter} notes`}>
      <h2>{chapter} in short</h2>
      <div className="cn-grid">
        {note.sections.map((s) => (
          <article key={s.h}>
            <h3>{s.h}</h3>
            <ul>{s.points.map((p) => <li key={p}>{p}</li>)}</ul>
          </article>
        ))}
      </div>

      <h2>Know these by heart</h2>
      <table className="pub-table cn-facts">
        <tbody>
          {note.facts.map(([k, v]) => <tr key={k}><td>{k}</td><td>{v}</td></tr>)}
        </tbody>
      </table>

      <h2>Where marks are lost</h2>
      <ol className="cn-slips">
        {note.slips.map((s) => <li key={s}>{s}</li>)}
      </ol>
    </section>
  );
}
