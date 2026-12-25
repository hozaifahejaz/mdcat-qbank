import { boardPath, boards, bodyInfo, mdcat, paperPath, papers, type PaperData } from "@/lib/public";
import { paperMinutes } from "@/lib/site";

/* Every solved past paper as one compact list, grouped by the body that sat it, newest first (2026-12-12): replaces a
   tall card per paper on /mdcat/past-papers and the long run of year links at the top of each paper page. `current`
   marks the paper being read. */
export const paperHours = (p: PaperData) => (p.body ? mdcat.hours : paperMinutes(p.year) / 60);
const hrs = (h: number) => `${String(h).replace(".5", "½")} ${h === 1 ? "hour" : "hours"}`;

/* `level`: h2 when the list sits straight under the page's h1 (/mdcat/past-papers), h3 inside a section. */
export default function PaperList({ current, level = "h3" }: { current?: string; level?: "h2" | "h3" }) {
  const groups = [
    { body: "UHS", region: "Punjab", items: papers.map((p) => ({ p, href: paperPath(p.year) })) },
    ...[...new Set(boards.map((b) => b.body!))].map((body) => ({
      body, region: bodyInfo[body]?.region ?? "",
      items: boards.filter((b) => b.body === body).sort((a, b) => b.year - a.year).map((p) => ({ p, href: boardPath(body, p.year) })),
    })),
  ];
  const H = level;
  return (
    <div className="ppl">
      {groups.map((g) => (
        <section key={g.body} className="ppl-group">
          <H>{g.body} MDCAT<span>{g.region}</span></H>
          <ul>
            {g.items.map(({ p, href }) => (
              <li key={href}>
                <a href={href} aria-current={href === current ? "page" : undefined}>
                  <b>{p.year}</b>
                  <span>{p.total} MCQs · {hrs(paperHours(p))}</span>
                </a>
              </li>
            ))}
          </ul>
        </section>
      ))}
    </div>
  );
}
