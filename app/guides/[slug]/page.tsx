import { notFound } from "next/navigation";
import Question from "@/components/public/Question";
import GuideFrame, { Arrow, freeQuestion, readMinutes, titleParts, Waves, withSections } from "@/components/guide/GuideFrame";
import { guideBySlug, guides } from "@/lib/guides";
import { abs, ld } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { site } from "@/lib/site";
import "../../landing-new.css";
import "../../home.css";
import "../../guide.css";

export const dynamicParams = false;
export const generateStaticParams = () => guides.map((g) => ({ slug: g.slug }));

export async function generateMetadata({ params }: { params: Promise<{ slug: string }> }) {
  const g = guideBySlug((await params).slug);
  return g ? pageMeta({ title: g.title, description: g.description, path: `/guides/${g.slug}`, updated: g.updated }) : {};
}

const day = (iso: string) => new Date(`${iso}T00:00:00Z`).toLocaleDateString("en-GB", { day: "numeric", month: "long", year: "numeric", timeZone: "UTC" });
const two = (n: number) => String(n).padStart(2, "0");

/* One guide: a centred head (title, reading time, date), the short answer with four numbers under it, the method at a
   glance when the guide has one, then the sections listed beside the text on a wide screen (folded above it on a
   phone), one question from the bank to try halfway through, the other guides and the closing panel. */
export default async function GuidePage({ params }: { params: Promise<{ slug: string }> }) {
  const g = guideBySlug((await params).slug);
  if (!g) notFound();
  const trail = [{ name: "Home", href: "/" }, { name: "Guides", href: "/guides" }, { name: g.title, href: `/guides/${g.slug}` }];
  const article = {
    "@context": "https://schema.org",
    "@type": "Article",
    headline: g.title,
    description: g.description,
    dateModified: g.updated,
    datePublished: g.updated,
    mainEntityOfPage: abs(`/guides/${g.slug}`),
    author: { "@type": "Organization", name: site.name, url: site.url },
    publisher: { "@type": "Organization", name: site.name, logo: { "@type": "ImageObject", url: abs("/icons/icon-512.png") } },
  };
  const [big, small] = titleParts(g.title);
  const tryOne = freeQuestion(g.question);
  const quiz = tryOne && (
    <aside className="gd-try" aria-label="Try a question">
      <div className="gd-tryhead">
        <b>Try one from the bank</b>
        <a href={tryOne.href}>{tryOne.subject} · {tryOne.chapter}<Arrow /></a>
      </div>
      <Question q={tryOne.q} n={1} />
    </aside>
  );
  const { body, sections } = withSections(g.body, quiz);
  // The six guides that follow this one in the list (wrapping round), so every guide is still linked from six others.
  const at = guides.indexOf(g);
  const others = Array.from({ length: Math.min(6, guides.length - 1) }, (_, k) => guides[(at + 1 + k) % guides.length]!);
  const list = (
    <ol>
      {sections.map((s, i) => <li key={s.id}><a href={`#${s.id}`}><span>{two(i + 1)}</span>{s.name}</a></li>)}
    </ol>
  );

  return (
    <GuideFrame trail={trail}>
      <article>
        <header className="hm-hero gd-hero">
          <div className="x3-wrap hm-herowrap">
            <p className="gd-meta"><a href="/guides">Guides</a><i aria-hidden="true" />{readMinutes(g.body)} min read</p>
            <h1>{big}{small && <>{" "}<br /><span>{small}</span></>}</h1>
            <p className="gd-date">Updated {day(g.updated)}</p>
          </div>
          <Waves />
        </header>

        <div className="x3-wrap">
          <section className="gd-short" aria-label="The short answer">
            <div>
              <b>The short answer</b>
              <p>{g.answer}</p>
            </div>
            <ul>
              {g.facts.map((f) => <li key={f.s}><b>{f.b}</b> <span>{f.s}</span></li>)}
            </ul>
          </section>

          {g.steps && (
            <ol className="gd-steps" style={{ ["--n" as string]: g.steps.length }}>
              {g.steps.map((s, i) => (
                <li key={s.t}>
                  <a href={`#${sections[s.to - 1]?.id ?? ""}`}>
                    <span>{i + 1}</span>
                    <b>{s.t}</b>
                    <small>{s.s}</small>
                  </a>
                </li>
              ))}
            </ol>
          )}

          <div className="gd-body">
            <nav className="gd-toc" aria-label="In this guide">
              <b>In this guide</b>
              {list}
            </nav>
            <details className="gd-tocm">
              <summary>In this guide<small>{sections.length} parts</small><i aria-hidden="true" /></summary>
              {list}
            </details>
            <div className="gd-prose">{body}</div>
          </div>
        </div>
      </article>

      <section className="gd-more">
        <div className="x3-wrap">
          <h2>Keep reading</h2>
          <ul className="gd-cards">
            {others.map((x) => (
              <li key={x.slug}>
                <a href={`/guides/${x.slug}`}>
                  <span className="gd-n">{two(guides.indexOf(x) + 1)}</span>
                  <b>{x.title}</b>
                  <small>{x.description}</small>
                  <em>{readMinutes(x.body)} min read<Arrow /></em>
                </a>
              </li>
            ))}
          </ul>
          <p className="gd-all"><a href="/guides">All {guides.length} guides</a></p>
        </div>
      </section>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(article)} />
    </GuideFrame>
  );
}
