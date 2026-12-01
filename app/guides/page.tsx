import GuideFrame, { Arrow, readMinutes, Waves } from "@/components/guide/GuideFrame";
import { guides } from "@/lib/guides";
import { pageMeta } from "@/lib/public-meta";
import "../landing-new.css";
import "../home.css";
import "../guide.css";

export const metadata = pageMeta({
  title: "MDCAT Preparation Guides",
  description: "Short, practical guides for MDCAT, NUMS and AKU preparation: study plans, how to practice MCQs and how the tests differ.",
  path: "/guides",
});

/* The list of guides: a centred head, then each guide as a numbered row with its short line and reading time. */
export default function Guides() {
  const trail = [{ name: "Home", href: "/" }, { name: "Guides", href: "/guides" }];
  return (
    <GuideFrame trail={trail}>
      <header className="hm-hero gd-hero">
        <div className="x3-wrap hm-herowrap">
          <h1>MDCAT preparation guides<br /><span>Plans and methods that work</span></h1>
          <p className="hm-lede">Short reads on planning your preparation and getting more out of every MCQ.</p>
        </div>
        <Waves />
      </header>
      <div className="x3-wrap">
        <ol className="gd-index">
          {guides.map((g, i) => (
            <li key={g.slug}>
              <a href={`/guides/${g.slug}`}>
                <span className="gd-n">{String(i + 1).padStart(2, "0")}</span>
                <span className="gd-it">
                  <b>{g.title}</b>
                  <small>{g.description}</small>
                  <em>{readMinutes(g.body)} min read</em>
                </span>
                <Arrow />
              </a>
            </li>
          ))}
        </ol>
      </div>
    </GuideFrame>
  );
}
