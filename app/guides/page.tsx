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

/* The list of guides: a centred head, the first guide as a wide card with its plan at a glance, the rest as cards. */
export default function Guides() {
  const trail = [{ name: "Home", href: "/" }, { name: "Guides", href: "/guides" }];
  const [first, ...rest] = guides;
  return (
    <GuideFrame trail={trail}>
      <header className="hm-hero gd-hero">
        <div className="x3-wrap hm-herowrap">
          <h1>MDCAT preparation guides{" "}<br /><span>Plans and methods that work</span></h1>
          <p className="hm-lede">Short reads on planning your preparation and getting more out of every MCQ.</p>
        </div>
        <Waves />
      </header>
      <div className="x3-wrap">
        <a className="gd-feature" href={`/guides/${first.slug}`}>
          <span className="gd-fcopy">
            <span className="gd-n">01</span>
            <b>{first.title}</b>
            <small>{first.description}</small>
            <em>{readMinutes(first.body)} min read<Arrow /></em>
          </span>
          {first.steps && (
            <ol className="gd-fsteps">
              {first.steps.map((s, i) => <li key={s.t}><span>{i + 1}</span><b>{s.t}</b><small>{s.s}</small></li>)}
            </ol>
          )}
        </a>
        <ul className="gd-cards">
          {rest.map((g, i) => (
            <li key={g.slug}>
              <a href={`/guides/${g.slug}`}>
                <span className="gd-n">{String(i + 2).padStart(2, "0")}</span>
                <b>{g.title}</b>
                <small>{g.description}</small>
                <em>{readMinutes(g.body)} min read<Arrow /></em>
              </a>
            </li>
          ))}
        </ul>
      </div>
    </GuideFrame>
  );
}
