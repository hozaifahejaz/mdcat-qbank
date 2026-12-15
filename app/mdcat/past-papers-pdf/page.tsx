import Shell from "@/components/public/Shell";
import { ToolHead, ToolHero } from "@/components/public/Drawn";
import { faqData, ld } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { pastPdfs, pdfDocs, pdfHub, samplePdfDocs, type PdfDoc } from "@/lib/paper-pdfs";
import "../../landing-new.css";
import "../../public.css";
import "../../tools.css";

/* Every paper as a PDF to download (2026-12-15, Huzaifa: "make a separate download pages too"): one block per body
   as on /mdcat/past-papers, each year opening its own download page, with the file one tap away beside it. */
const years = pastPdfs.map((d) => d.year!);
const sets = [...new Set(pdfDocs.map((d) => d.set))].map((set) => ({ set, items: pdfDocs.filter((d) => d.set === set) }));

export const metadata = pageMeta({
  title: "MDCAT Past Papers PDF Download (Solved, Free)",
  description: `Download every MDCAT past paper as a free PDF: UHS ${Math.min(...years)} to ${Math.max(...years)}, KMU, SZABMU, SIBA and BUMHS, plus MDCAT and NUMS sample papers. Each has the answer key and every answer explained.`,
  path: pdfHub,
  updated: "2026-12-15",
});

const faqs = [
  { q: "Are these MDCAT past paper PDFs free?", a: "Yes. Every PDF downloads free, with no sign-up." },
  { q: "What is in each PDF?", a: "The paper's questions subject by subject, the answer key, then every answer explained, with why each wrong option is wrong." },
  { q: "Can I print them?", a: "Yes. They are A4, with the questions in two columns, so a whole paper prints on about 12 pages before the answers." },
  { q: "Are these the real past paper questions?", a: "They are the questions of each published paper, rewritten in our own words, with our own answers and explanations." },
];

const cell = (d: PdfDoc) => (
  <li key={d.slug} className="pdl">
    <a href={`${pdfHub}/${d.slug}`}>
      <b>{d.year ?? d.title.split(" ")[0]}</b>
      <span>{d.count} {d.slug.startsWith("aku") ? "Qs" : "MCQs"} · {d.pages} pages</span>
    </a>
    <a className="pdl-get" href={d.file} download aria-label={`Download the ${d.title} PDF`}>Download PDF</a>
  </li>
);

export default function PdfHub() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Past papers PDF", href: pdfHub }];
  return (
    <Shell trail={trail}>
      <div className="tl">
        <ToolHero kicker="Free · no sign-up" title="MDCAT past papers" accent="PDF download" left="papers" right="pencil"
          sub={<><b>{pastPdfs.length} solved papers</b> and {samplePdfDocs.length} sample papers, each with the answer key and every answer explained.</>} />

        <div className="ppl">
          {sets.map(({ set, items }) => (
            <section key={set} className="ppl-group">
              <h3>{set === "Sample papers" ? set : `${set} MDCAT`}<span>{items[0]!.region ?? "Practice papers"}</span></h3>
              <ul>{items.map(cell)}</ul>
            </section>
          ))}
        </div>

        <section className="tl-sec">
          <ToolHead title="What each PDF has" />
          <ol className="tl-how">
            <li className="x3-card"><b>The questions</b><p>Subject by subject in two columns, ready to sit against the clock.</p></li>
            <li className="x3-card"><b>The answer key</b><p>On its own page, to mark the paper when you finish.</p></li>
            <li className="x3-card"><b>Every answer explained</b><p>Why the answer is right and why each other option is wrong.</p></li>
          </ol>
          <p className="tl-note">Rather solve on screen? Every paper is also <a href="/mdcat/past-papers">free to solve online</a>, with a timed mode and your score.</p>
        </section>

        <section className="tl-sec">
          <ToolHead title="Questions" />
          <div className="pub-faq">
            {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
          </div>
        </section>
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
