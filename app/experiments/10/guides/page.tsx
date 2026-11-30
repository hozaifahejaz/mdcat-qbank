import I from "@/components/experiment10/I";
import { Bar, End, Foot, Head } from "@/components/experiment10/Public";
import { guides } from "@/lib/guides";

/* Experiment 10, guides: each guide as one card with its short answer, so the list itself is useful. */
const date = (d: string) => new Date(d).toLocaleDateString("en-GB", { day: "numeric", month: "long", year: "numeric" });

export default function Guides() {
  return (
    <div className="l10">
      <Bar at="guides" />
      <main>
        <Head title="Guides" lead="Short, practical help with planning your preparation and getting more from every MCQ." />
        <section className="s10 s10-tight">
          <div className="w10 gd10">
            {guides.map((g, i) => (
              <a key={g.slug} href={`/guides/${g.slug}`} className={i === 0 ? "gd10-card lead" : "gd10-card"}>
                <small>Updated {date(g.updated)}</small>
                <b>{g.title}</b>
                <p>{g.answer}</p>
                <span className="gd10-go">Read<I n="arrow" size={16} w={2.2} /></span>
              </a>
            ))}
          </div>
        </section>
        <End />
      </main>
      <Foot />
    </div>
  );
}
