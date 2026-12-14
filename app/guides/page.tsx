import { readMinutes } from "@/components/guide/GuideFrame";
import { Book, BookEnd } from "@/components/public/Shell";
import { guides } from "@/lib/guides";
import { pageMeta } from "@/lib/public-meta";
import "../landing-new.css";
import "../home.css";
import "../guide.css";
import "../public.css";

export const metadata = pageMeta({
  title: "MDCAT Preparation Guides",
  description: "Short, practical guides for MDCAT, NUMS and AKU preparation: study plans, how to practice MCQs and how the tests differ.",
  path: "/guides",
});

/* The list of guides as a book's contents page (2026-12-14): each guide one ruled row with its line and reading time. */
export default function Guides() {
  const trail = [{ name: "Home", href: "/" }, { name: "Guides", href: "/guides" }];
  return (
    <Book trail={trail} end={<BookEnd />}>
      <div className="bk-head">
        <header className="pub-head">
          <h1>MDCAT preparation guides{" "}<br /><span>Plans and methods that work</span></h1>
        </header>
      </div>
      <ol className="bk-guides">
        {guides.map((g) => (
          <li key={g.slug}>
            <a href={`/guides/${g.slug}`}><b>{g.title}</b><span>{g.description}</span><em>{readMinutes(g.body)} min read</em></a>
          </li>
        ))}
      </ol>
    </Book>
  );
}
