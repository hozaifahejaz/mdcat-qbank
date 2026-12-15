/* Makes the download copies of the free papers in public/pdf/: every past paper on the site, plus the MDCAT and NUMS
   sample papers and the AKU sample questions. Each PDF is the questions (two columns, subject by subject, numbered as
   the page's player numbers them), then the answer key, then every answer explained.

   Run after the questions change:  npx tsx scripts/paper-pdfs.tsx  [name-filter]
   Needs Playwright with Chromium (npm i -g playwright && npx playwright install chromium). */
import fs from "node:fs";
import path from "node:path";
import { renderToStaticMarkup } from "react-dom/server";
import { Blocks, isBlocks, StemText } from "@/lib/blocks";
import { Figure } from "@/components/test/Figure";
import { rich } from "@/lib/rich";
import { REASONING, akuMathematics } from "@/lib/banks";
import { boards, data, mdcat, nums, papers, subjects, type PaperData, type PublicQuestion } from "@/lib/public";
import { paperPdf, samplePdfs } from "@/lib/paper-pdfs";
import { paperMinutes, site } from "@/lib/site";

const root = path.join(__dirname, "..");
const out = path.join(root, "public");
/* Plus Jakarta Sans (the site's font, SIL Open Font License, scripts/pdf/OFL.txt) in fixed weights: a variable font
   would be embedded as outlines, which reads badly and triples the file size. */
const faces = [400, 700, 800].map((w) => `@font-face { font-family: Jakarta; font-weight: ${w}; src: url(data:font/woff2;base64,${fs.readFileSync(path.join(__dirname, `pdf/jakarta-${w}.woff2`)).toString("base64")}) format("woff2"); }`).join("\n");
const logo = fs.readFileSync(path.join(root, "public/favicon.svg"), "utf8").replace(/<style>.*?<\/style>/, "").replace("<path ", '<path fill="#2445ff" ');
const L = "ABCDE";

type Group = { name: string; qs: PublicQuestion[] };
type Doc = { file: string; title: string; kind: string; facts: string[]; online: string; groups: Group[] };

const hrs = (m: number) => { const h = Math.floor(m / 60), r = m % 60; return [h ? `${h} hour${h > 1 ? "s" : ""}` : "", r ? `${r} minutes` : ""].filter(Boolean).join(" ").replace("1 hour 30 minutes", "1½ hours").replace(/(\d) hours 30 minutes/, "$1½ hours"); };
const split = (groups: Group[]) => groups.map((g) => `${g.name} ${g.qs.length}`).join(", ");

/* Every paper the site solves, grouped by subject in the player's order. */
const paperDoc = (p: PaperData): Doc => {
  const body = p.body ?? "UHS";
  const groups = subjects.map((s) => ({ name: s.name, qs: p.samples.filter((q) => (q as { subject?: string }).subject === s.name) })).filter((g) => g.qs.length);
  const minutes = p.body ? mdcat.hours * 60 : paperMinutes(p.year);
  return {
    file: paperPdf(p), title: `${body} MDCAT ${p.year}`, kind: "Past paper, solved",
    facts: [`${p.samples.length} MCQs`, hrs(minutes), split(groups)],
    online: p.body ? `/mdcat/${body.toLowerCase()}-past-paper-${p.year}` : `/mdcat/past-paper-${p.year}`,
    groups,
  };
};

/* A sample paper in a given split, taken chapter by chapter in turn (the first sample of every chapter, then the
   second...), so it covers the whole syllabus and comes out the same every time. */
const sample = (counts: Record<string, number>) => subjects.filter((s) => counts[s.name]).map((s) => {
  const lists = s.chapters.map((c) => c.samples);
  const qs: PublicQuestion[] = [];
  for (let k = 0; qs.length < counts[s.name]! && lists.some((l) => l[k]); k++) for (const l of lists) if (l[k] && qs.length < counts[s.name]!) qs.push(l[k]!);
  return { name: s.name, qs };
});

const aku = data.aku ?? {};
const akuMaths = akuMathematics.flatMap((c) => aku.Mathematics?.[c]?.samples ?? []);
const akuScience = ["Biology", "Chemistry", "Physics"].flatMap((s) => aku[s]?.[REASONING]?.samples.slice(0, 2) ?? []);

const mdcatSample = sample(Object.fromEntries(subjects.map((s) => [s.name, s.count])));
const numsSample = sample(Object.fromEntries(nums.split));
const docs: Doc[] = [
  ...papers.map(paperDoc),
  ...boards.map(paperDoc),
  { file: samplePdfs.mdcat, title: "MDCAT sample paper", kind: "Full-length practice paper", facts: [`${mdcat.mcqs} MCQs`, hrs(mdcat.hours * 60), split(mdcatSample)], online: "/mdcat/full-mock-test", groups: mdcatSample },
  { file: samplePdfs.nums, title: "NUMS sample paper", kind: "Full-length practice paper", facts: [`${nums.mcqs} MCQs`, nums.time, split(numsSample)], online: "/nums-mdcat/past-papers", groups: numsSample },
  { file: samplePdfs.aku, title: "AKU sample questions", kind: "Practice set", facts: [`${akuMaths.length + akuScience.length} questions`, "Maths reasoning and science reasoning"], online: "/aku-test/sample-questions", groups: [{ name: "Maths reasoning", qs: akuMaths }, { name: "Science reasoning", qs: akuScience }].filter((g) => g.qs.length) },
];

function Paper({ d }: { d: Doc }) {
  let n = 0;
  const numbered = d.groups.map((g) => ({ ...g, items: g.qs.map((q) => ({ q, n: ++n })) }));
  return (
    <>
      <header className="cover">
        <div className="brand"><span dangerouslySetInnerHTML={{ __html: logo }} /><b>Markhor Prep</b><span className="url">markhorprep.com</span></div>
        <p className="kind">{d.kind}</p>
        <h1>{d.title}</h1>
        <p className="facts">{d.facts.map((f, i) => <span key={i}>{f}</span>)}</p>
        <ol className="how">
          <li>Answer the questions first, against the clock.</li>
          <li>Mark them with the answer key at the end of the questions.</li>
          <li>Then read why each answer is right, and why the others are wrong.</li>
        </ol>
        <p className="online">Solve it online, free, with your score: <a href={`${site.url}${d.online}`}>{site.url.replace(/^https?:\/\//, "")}{d.online}</a></p>
      </header>

      <section className="part">
        {numbered.map((g) => (
          <div key={g.name} className="sub">
            <h2><span>{g.name}</span><small>Questions {g.items[0]!.n} to {g.items.at(-1)!.n}</small></h2>
            <div className="cols">
              {g.items.map(({ q, n }) => (
                <article key={q.id} className="q">
                  <p className="stem"><b>{n}.</b> <span><StemText text={q.stem} /></span></p>
                  <Figure svg={q.figure} />
                  <ol className={q.options.every((o) => o.length < 26) ? "opts short" : "opts"}>
                    {q.options.map((o, i) => <li key={i}><b>{L[i]}</b> <span>{rich(o)}</span></li>)}
                  </ol>
                </article>
              ))}
            </div>
          </div>
        ))}
      </section>

      <section className="part key">
        <h2 className="big">Answer key</h2>
        {numbered.map((g) => (
          <div key={g.name} className="keyset">
            <h3>{g.name}</h3>
            <ol>{g.items.map(({ q, n }) => <li key={q.id}><span>{n}</span><b>{L[q.answer]}</b></li>)}</ol>
          </div>
        ))}
      </section>

      <section className="part why">
        <h2 className="big">Answers explained</h2>
        {numbered.map((g) => (
          <div key={g.name} className="sub">
            <h2><span>{g.name}</span></h2>
            <div className="cols">
              {g.items.map(({ q, n }) => (
                <article key={q.id} className="x">
                  <p className="xa"><b>{n}. {L[q.answer]}</b> <span>{rich(q.options[q.answer])}</span></p>
                  {isBlocks(q.why) ? <Blocks text={q.why} /> : <p>{rich(q.why)}</p>}
                  {Object.keys(q.wrong).length > 0 && (
                    <ul>{q.options.map((_, i) => (q.wrong[String(i)] ? <li key={i}><b>{L[i]}:</b> {rich(q.wrong[String(i)])}</li> : null))}</ul>
                  )}
                </article>
              ))}
            </div>
          </div>
        ))}
        <p className="end">More questions like these, chapter by chapter, with your progress saved: <b>markhorprep.com</b></p>
      </section>
    </>
  );
}

const css = `
${faces}
@page { size: A4; margin: 14mm 13mm 16mm; }
* { box-sizing: border-box; }
html { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
body { margin: 0; font: 9.4pt/1.45 Jakarta, "DejaVu Sans", Arial, sans-serif; color: #14161f; }
b { font-weight: 700; }
sub, sup { font-size: .72em; line-height: 0; }
a { color: #2445ff; text-decoration: none; }
.cover { padding: 0 0 6mm; margin-bottom: 5mm; border-bottom: 1.2pt solid #14161f; }
.brand { display: flex; align-items: center; gap: 6pt; font-size: 10pt; }
.brand svg { width: 16pt; height: 18pt; display: block; }
.brand .url { margin-left: auto; color: #6a6f80; font-size: 8.5pt; }
.kind { margin: 10mm 0 1mm; color: #2445ff; font-weight: 700; font-size: 9pt; letter-spacing: .06em; text-transform: uppercase; }
h1 { margin: 0; font-size: 26pt; line-height: 1.1; letter-spacing: -0.02em; font-weight: 800; }
.facts { margin: 3mm 0 0; display: flex; flex-wrap: wrap; gap: 2pt 0; color: #3c4152; }
.facts span + span::before { content: "·"; margin: 0 6pt; color: #9aa0b2; }
.how { margin: 5mm 0 0; padding: 0; list-style: none; display: grid; grid-template-columns: repeat(3, 1fr); gap: 4mm; counter-reset: s; }
.how li { counter-increment: s; padding: 3mm 3.5mm; background: #f2f4fb; border-radius: 6pt; font-size: 8.6pt; color: #3c4152; }
.how li::before { content: counter(s); display: block; font-weight: 800; color: #2445ff; font-size: 11pt; margin-bottom: 1pt; }
.online { margin: 4mm 0 0; font-size: 8.6pt; color: #6a6f80; }
.sub h2 { display: flex; align-items: baseline; gap: 8pt; margin: 4mm 0 2.5mm; padding: 2mm 3mm; background: #14161f; color: #fff; border-radius: 4pt; font-size: 10.5pt; break-after: avoid; }
.sub h2 small { margin-left: auto; font-weight: 500; font-size: 8pt; color: #c9ccd8; }
.sub:first-child h2 { margin-top: 0; }
.cols { column-count: 2; column-gap: 7mm; column-rule: .5pt solid #dde0ea; }
.q { break-inside: avoid; margin: 0 0 3.2mm; }
.stem { margin: 0 0 1.2mm; }
.stem > b { margin-right: 1pt; }
.stem .passage { display: block; margin: 1mm 0; padding-left: 2.5mm; border-left: 1.5pt solid #dde0ea; }
.stem .stem-table, .xtable { display: block; margin: 1mm 0; font-size: 8.4pt; }
table { border-collapse: collapse; width: 100%; }
th, td { border: .5pt solid #c9ccd8; padding: 1pt 4pt; text-align: left; vertical-align: top; }
th { background: #f2f4fb; }
.opts { margin: 0; padding: 0 0 0 3.5mm; list-style: none; display: grid; gap: .6mm 4mm; }
.opts.short { grid-template-columns: 1fr 1fr; }
.opts li { display: flex; gap: 4pt; }
.opts li b { flex: none; width: 9pt; color: #2445ff; }
.qfig { margin: 1mm 0 1.5mm; }
.qfig img { max-width: 100%; max-height: 52mm; }
.part.key, .part.why { break-before: page; }
.big { margin: 0 0 4mm; font-size: 17pt; letter-spacing: -0.01em; }
.keyset { break-inside: avoid; margin-bottom: 4mm; }
.keyset h3 { margin: 0 0 1.5mm; font-size: 10pt; }
.keyset ol { margin: 0; padding: 0; list-style: none; display: grid; grid-template-columns: repeat(10, 1fr); gap: 1.2mm; }
.keyset li { display: flex; justify-content: space-between; padding: 1mm 2mm; border-radius: 3pt; background: #f2f4fb; font-variant-numeric: tabular-nums; font-size: 8.6pt; }
.keyset li span { color: #6a6f80; }
.x { margin: 0 0 3mm; font-size: 8.8pt; }
.x p, .x .xblocks p { margin: 0 0 1mm; }
.xa { break-after: avoid; }
.xa b { color: #2445ff; }
.x ul, .x .xlist { margin: 0 0 1mm; padding-left: 3.5mm; color: #3c4152; }
.x ul { list-style: none; padding-left: 0; }
.x ul li { margin: .4mm 0; padding-left: 3.5mm; text-indent: -3.5mm; }
.x ul li::before { content: "–"; display: inline-block; width: 3.5mm; text-indent: 0; color: #9aa0b2; }
.xblocks { display: block; }
.xkey { padding: 1mm 2mm; background: #f2f4fb; border-radius: 3pt; margin: 0 0 1mm; }
.end { margin: 6mm 0 0; padding-top: 3mm; border-top: .5pt solid #dde0ea; color: #3c4152; }
`;

const footer = (title: string) => `<div style="width:100%;padding:0 13mm;font:7.5pt Arial,sans-serif;color:#8a8fa0;display:flex;justify-content:space-between">
<span>Markhor Prep · markhorprep.com</span><span>${title}</span><span><span class="pageNumber"></span> / <span class="totalPages"></span></span></div>`;

(async () => {
  const only = process.argv[2];
  // eslint-disable-next-line @typescript-eslint/no-require-imports
  type Page = { setContent(html: string, o: object): Promise<void>; pdf(o: object): Promise<unknown> };
  const { chromium } = require("playwright") as { chromium: { launch(o: object): Promise<{ newPage(): Promise<Page>; close(): Promise<void> }> } };
  const browser = await chromium.launch(process.env.CHROMIUM ? { executablePath: process.env.CHROMIUM } : {});
  const page = await browser.newPage();
  fs.mkdirSync(path.join(out, "pdf"), { recursive: true });
  for (const d of docs) {
    if (only && !d.file.includes(only)) continue;
    const html = `<!doctype html><html lang="en"><head><meta charset="utf-8"><title>${d.title} · Markhor Prep</title><style>${css}</style></head><body>${renderToStaticMarkup(<Paper d={d} />)}</body></html>`;
    await page.setContent(html, { waitUntil: "load" });
    const file = path.join(out, d.file);
    await page.pdf({ path: file, format: "A4", printBackground: true, displayHeaderFooter: true, headerTemplate: "<span></span>", footerTemplate: footer(d.title), margin: { top: "14mm", bottom: "16mm", left: "13mm", right: "13mm" } });
    console.log(`${d.file}  ${d.groups.reduce((n, g) => n + g.qs.length, 0)} questions  ${Math.round(fs.statSync(file).size / 1024)} KB`);
  }
  await browser.close();
})();
