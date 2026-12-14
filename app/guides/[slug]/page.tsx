import { notFound } from "next/navigation";
import Question from "@/components/public/Question";
import { Arrow, freeQuestion, readMinutes, titleParts, withSections } from "@/components/guide/GuideFrame";
import { Book, BookEnd } from "@/components/public/Shell";
import { guideBySlug, guides } from "@/lib/guides";
import { abs, ld } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { site } from "@/lib/site";
import "../../landing-new.css";
import "../../home.css";
import "../../guide.css";
import "../../public.css";

export const dynamicParams = false;
export const generateStaticParams = () => guides.map((g) => ({ slug: g.slug }));

export async function generateMetadata({ params }: { params: Promise<{ slug: string }> }) {
  const g = guideBySlug((await params).slug);
  return g ? pageMeta({ title: g.title, description: g.description, path: `/guides/${g.slug}`, updated: g.updated }) : {};
}

const day = (iso: string) => new Date(`${iso}T00:00:00Z`).toLocaleDateString("en-GB", { day: "numeric", month: "long", year: "numeric", timeZone: "UTC" });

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
  /* Set as a book page (2026-12-14, design 1): the short answer leads, the numbers sit in one line under it, the
     method is a short numbered list linking to its sections, the contents list follows the reader, and the pull
     quotes stand in the margin. */
  return (
    <Book trail={trail} end={<BookEnd />}>
      <article className="gd-art">
        <div className="bk-head">
          <header className="pub-head">
            <p className="asof"><a href="/guides">Guides</a> · {readMinutes(g.body)} min read · Updated {day(g.updated)}</p>
            <h1>{big}{small && <>{" "}<br /><span>{small}</span></>}</h1>
            <p className="lede"><b>In short.</b> {g.answer}</p>
          </header>
        </div>
        <div className="pub-stats">
          {g.facts.map((f) => <div key={f.s}><b>{f.b}</b> <span>{f.s}</span></div>)}
        </div>
        {g.steps && (
          <ol className="bk-steps">
            {g.steps.map((s) => (
              <li key={s.t}><a href={`#${sections[s.to - 1]?.id ?? ""}`}><b>{s.t}</b><span>{s.s}</span></a></li>
            ))}
          </ol>
        )}
        <div className="gd-prose">{body}</div>
      </article>
      <h2>Keep reading</h2>
      <div className="pub-grid">
        {others.map((x) => (
          <a key={x.slug} className="tile" href={`/guides/${x.slug}`}><b>{x.title}</b><em>{readMinutes(x.body)} min</em></a>
        ))}
      </div>
      <p><a href="/guides">All {guides.length} guides</a></p>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(article)} />
    </Book>
  );
}
