import { notFound } from "next/navigation";
import GuideFrame, { Arrow, readMinutes, titleParts, Waves, withSections } from "@/components/guide/GuideFrame";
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

/* One guide: a centred head (title, date and reading time) with the short answer under it, then the sections listed
   beside the text on a wide screen (folded above it on a phone), the text in one readable column and the other guides. */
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
  const { body, sections } = withSections(g.body);
  const others = guides.filter((x) => x !== g);
  const list = (
    <ol>
      {sections.map((s, i) => <li key={s.id}><a href={`#${s.id}`}><span>{String(i + 1).padStart(2, "0")}</span>{s.name}</a></li>)}
    </ol>
  );

  return (
    <GuideFrame trail={trail}>
      <article>
        <header className="hm-hero gd-hero">
          <div className="x3-wrap hm-herowrap">
            <p className="gd-meta"><a href="/guides">Guides</a><i aria-hidden="true" />{readMinutes(g.body)} min read</p>
            <h1>{big}{small && <><br /><span>{small}</span></>}</h1>
            <p className="gd-date">Updated {day(g.updated)}</p>
          </div>
          <Waves />
        </header>

        <div className="x3-wrap">
          <aside className="gd-short">
            <b>The short answer</b>
            <p>{g.answer}</p>
          </aside>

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
          <ul className="gd-list">
            {others.map((x) => (
              <li key={x.slug}>
                <a href={`/guides/${x.slug}`}>
                  <span><b>{x.title}</b><small>{readMinutes(x.body)} min read</small></span>
                  <Arrow />
                </a>
              </li>
            ))}
          </ul>
        </div>
      </section>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(article)} />
    </GuideFrame>
  );
}
