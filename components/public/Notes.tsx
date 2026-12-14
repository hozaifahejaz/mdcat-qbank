import type { Note } from "@/lib/notes";

/* Short revision notes under the questions on a chapter page, set as a book page (2026-12-14, design 1): each group of
   points under its own heading, the usual mix-up about that group in the margin beside it, then the names and numbers
   to learn as one list. Plain HTML, no script. Styles: .cn-* in app/book.css. */
/* Keep a short formula on one line: no break next to a divide or times sign. */
const tidy = (t: string) => t.replace(/ ([÷×]) /g, " $1 ");

const STOP = new Set("the a an and or of in on to is are was were be by for with from at as it its this that not no only one two three which into than then their they them also more most less when where what".split(" "));
const words = (t: string) => new Set(t.toLowerCase().replace(/[^a-z0-9₀-₉⁺⁻ ]+/g, " ").split(/\s+/).filter((w) => w.length > 2 && !STOP.has(w)));

/* Each mix-up goes beside the group of points it shares the most words with; one that shares fewer than two words
   with every group stays in the list at the end. */
function place(note: Note) {
  const groups = note.sections.map((s) => words(`${s.h} ${s.h} ${s.points.join(" ")}`));
  const beside: string[][] = note.sections.map(() => []);
  const rest: string[] = [];
  for (const slip of note.slips) {
    const w = words(slip);
    let best = -1, score = 1;
    groups.forEach((g, i) => {
      let n = 0;
      w.forEach((x) => { if (g.has(x)) n += 1; });
      if (n > score || (n === score && best >= 0 && beside[i]!.length < beside[best]!.length)) { score = n; best = i; }
    });
    if (best >= 0 && beside[best]!.length < 2) beside[best]!.push(slip);
    else rest.push(slip);
  }
  return { beside, rest };
}

export default function Notes({ note, chapter }: { note: Note; chapter: string }) {
  const { beside, rest } = place(note);
  return (
    <section className="cn" aria-label={`${chapter} notes`}>
      <h2>{chapter} in short</h2>
      {note.sections.map((s, i) => (
        <div className="cn-part" key={s.h}>
          {beside[i]!.length > 0 && (
            <aside className="bk-side bk-warn">
              <b>Where marks are lost</b>
              {beside[i]!.map((x) => <p key={x}>{tidy(x)}</p>)}
            </aside>
          )}
          <h3>{s.h}</h3>
          <ul>{s.points.map((p) => <li key={p}>{tidy(p)}</li>)}</ul>
        </div>
      ))}

      <h2>Know these by heart</h2>
      <dl className="bk-dl cn-facts">
        {note.facts.map(([k, v]) => <div key={k}><dt>{k}</dt><dd>{tidy(v)}</dd></div>)}
      </dl>

      {rest.length > 0 && (
        <>
          <h2>Where marks are lost</h2>
          <ol className="cn-slips">
            {rest.map((s) => <li key={s}>{tidy(s)}</li>)}
          </ol>
        </>
      )}
    </section>
  );
}
