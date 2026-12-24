/* A group on a long page: open on laptops, closed on phones until it is tapped, so the page is a short list of groups
   there instead of many screens (2026-12-25). The text stays in the page either way. The heading is a normal section
   heading, so the contents list includes it and opens the group when it is picked (Shell.tsx). */
export default function Fold({ title, note, children }: { title: React.ReactNode; note?: string; children: React.ReactNode }) {
  return (
    <details className="fold" open suppressHydrationWarning>
      <summary><h2>{title}</h2>{note && <span>{note}</span>}<i aria-hidden="true" /></summary>
      <div className="fold-in">{children}</div>
      {/* Runs as the page is read in, before it is drawn, so nothing is seen closing. */}
      <script dangerouslySetInnerHTML={{ __html: SHUT }} />
    </details>
  );
}
const SHUT = `if(matchMedia("(max-width: 640px)").matches&&!location.hash)document.currentScript.closest("details").open=false`;
