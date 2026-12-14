/* The panel comes first in the page so that, in the book layout (app/book.css), it floats into the right margin beside
   the player; on narrow screens it is shown after the player. */
/* A study page's question player with a short panel beside it (2026-12-12, phones first): the player sits straight
   under the page title, so the first question is on the first screen; the panel carries the few numbers a student
   weighs (in the bank, in the last paper, across past papers), where to go next, and the sign-up button. On a wide
   screen the panel stays beside the player; on a phone it follows it. Replaces the row of number boxes, the "Try 15
   questions" heading and the "Next: try..." sentence these pages had. */
export type DeckFact = { n: React.ReactNode; label: string; href?: string };
export type DeckLink = { label: string; href: string };

export default function StudyDeck({ children, facts, links, cta, title }: { children: React.ReactNode; facts: DeckFact[]; links?: DeckLink[]; cta: DeckLink; title?: string }) {
  return (
    <div className="sd">
      <aside className="sd-side" aria-label={title ?? "About these questions"}>
        <dl className="sd-facts">
          {facts.map((f) => (
            <div key={f.label}>
              <dt>{f.href ? <a href={f.href}>{f.label}</a> : f.label}</dt>
              <dd>{f.n}</dd>
            </div>
          ))}
        </dl>
        <a className="x3-btn x3-blue sd-cta" href={cta.href}>{cta.label}</a>
        {links && links.length > 0 && (
          <ul className="sd-links">
            {links.map((l) => <li key={l.href}><a href={l.href}>{l.label}</a></li>)}
          </ul>
        )}
      </aside>
      <div className="sd-play" data-toc-label="Practice">{children}</div>
    </div>
  );
}
