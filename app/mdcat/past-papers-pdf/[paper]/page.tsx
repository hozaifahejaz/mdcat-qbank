import { notFound } from "next/navigation";
import Shell from "@/components/public/Shell";
import Question from "@/components/public/Question";
import { pageMeta } from "@/lib/public-meta";
import { pdfDocs, pdfHub, sizeLabel, split } from "@/lib/paper-pdfs";
import "../../../landing-new.css";
import "../../../public.css";

/* One paper's download page (/mdcat/past-papers-pdf/uhs-2026): what the PDF holds, the download, the first few
   questions as a taste, then the other papers. Made for searches like "MDCAT 2026 paper PDF". */
const find = async (params: Promise<{ paper: string }>) => { const slug = (await params).paper; return pdfDocs.find((d) => d.slug === slug); };
const unit = (slug: string) => (slug.startsWith("aku") ? "questions" : "MCQs");

export const generateStaticParams = () => pdfDocs.map((d) => ({ paper: d.slug }));

export async function generateMetadata({ params }: { params: Promise<{ paper: string }> }) {
  const d = await find(params);
  if (!d) return {};
  const past = d.year != null;
  return pageMeta({
    title: past ? `${d.title} Past Paper PDF Download (Solved)` : `${d.title.replace(/^./, (c) => c.toUpperCase())} PDF Download (Free, Solved)`,
    description: `Download the ${d.title}${past ? " paper" : ""} as a free PDF: ${d.count} ${unit(d.slug)} (${split(d.groups)}), the answer key and every answer explained. ${d.pages} pages, ${sizeLabel(d.kb)}.`,
    path: `${pdfHub}/${d.slug}`,
    updated: "2026-12-15",
  });
}

export default async function PdfPage({ params }: { params: Promise<{ paper: string }> }) {
  const d = await find(params);
  if (!d) notFound();
  const past = d.year != null;
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "Past papers PDF", href: pdfHub }, { name: d.title, href: `${pdfHub}/${d.slug}` }];
  const taste = d.groups.flatMap((g) => g.qs.slice(0, 1)).slice(0, 3);
  const more = pdfDocs.filter((x) => x.slug !== d.slug && x.set === d.set).slice(0, 8);
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>{d.title}{past ? " past paper" : ""} PDF{" "}<br /><span>{past ? "solved, free to download" : "free to download"}</span></h1>
        <p className="lede">
          <b>{d.count} {unit(d.slug)}</b>{past ? ` of the ${d.title} paper (${d.region})` : ""}, the answer key, and every answer explained, in one PDF to print or keep.
        </p>
      </header>

      <section className="pdf-get x3-card" data-notoc>
        <dl>
          <div><dt>Questions</dt><dd>{d.count}</dd></div>
          <div><dt>Time</dt><dd>{d.time}</dd></div>
          <div><dt>Pages</dt><dd>{d.pages}</dd></div>
          <div><dt>Size</dt><dd>{sizeLabel(d.kb)}</dd></div>
        </dl>
        <p className="pdf-split">{split(d.groups)}</p>
        <div className="pdf-acts">
          <a className="x3-btn x3-blue x3-big" href={d.file} download>Download PDF</a>
          <a className="x3-btn hm-ghost x3-big" href={d.online}>Solve it online</a>
        </div>
      </section>

      <h2>What is in the PDF</h2>
      <ol className="pdf-in">
        <li><b>The questions</b>, subject by subject in two columns, numbered as on the site.</li>
        <li><b>The answer key</b> on its own page, to mark the paper when you finish.</li>
        <li><b>Every answer explained</b>, with why each other option is wrong.</li>
      </ol>

      {taste.length > 0 && (
        <>
          <h2>A few of its questions</h2>
          <div className="pub-qs">{taste.map((q, i) => <Question key={q.id} q={q} n={i + 1} />)}</div>
          <p className="note">All {d.count} are in the PDF, or <a href={d.online}>solve them online</a> with a timed mode and your score.</p>
        </>
      )}

      {more.length > 0 && (
        <>
          <h2>More {d.set === "Sample papers" ? "sample papers" : `${d.set} papers`} as PDF</h2>
          <ul className="pdf-more">
            {more.map((x) => <li key={x.slug}><a href={`${pdfHub}/${x.slug}`}>{x.title}</a><span>{x.pages} pages</span></li>)}
          </ul>
        </>
      )}
      <p className="note">Every paper as a PDF: <a href={pdfHub}>MDCAT past papers PDF</a>.</p>
    </Shell>
  );
}
