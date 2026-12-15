import { REASONING, akuMathematics } from "@/lib/banks";
import { boardPath, boards, bodyInfo, data, mdcat, nums, paperPath, papers, subjects, type PaperData, type PublicQuestion } from "@/lib/public";
import { paperMinutes } from "@/lib/site";
import made from "@/lib/paper-pdfs.json";

/* Download copies of the free papers (public/pdf/, made by scripts/paper-pdfs.tsx from the same questions the pages
   show): questions, answer key, then every answer explained. Each has a download page of its own
   (/mdcat/past-papers-pdf/<slug>) and the list of them all is /mdcat/past-papers-pdf. File names are what the student
   sees in their downloads. lib/paper-pdfs.json holds each file's pages and size, written by the same script. */
export const pdfDir = "/pdf";
export const pdfHub = "/mdcat/past-papers-pdf";
export const paperPdf = (p: Pick<PaperData, "body" | "year">) => `${pdfDir}/${(p.body ?? "UHS").toLowerCase()}-mdcat-${p.year}-past-paper.pdf`;
export const paperPdfPage = (p: Pick<PaperData, "body" | "year">) => `${pdfHub}/${(p.body ?? "UHS").toLowerCase()}-${p.year}`;
export const samplePdfs = {
  mdcat: `${pdfDir}/mdcat-sample-paper.pdf`,
  nums: `${pdfDir}/nums-sample-paper.pdf`,
  aku: `${pdfDir}/aku-sample-questions.pdf`,
};

export type PdfGroup = { name: string; qs: PublicQuestion[] };
export type PdfDoc = {
  slug: string; file: string; title: string; kind: string; set: string; region?: string; year?: number;
  minutes?: number; time: string; online: string; groups: PdfGroup[]; pages: number; kb: number; count: number;
};

export const hrs = (m: number) => {
  const h = Math.floor(m / 60), r = m % 60;
  if (r === 30) return `${h}½ hours`;
  return [h ? `${h} hour${h > 1 ? "s" : ""}` : "", r ? `${r} minutes` : ""].filter(Boolean).join(" ");
};
export const split = (groups: PdfGroup[]) => groups.map((g) => `${g.name} ${g.qs.length}`).join(", ");
const info = made as Record<string, { pages: number; kb: number }>;
const done = (d: Omit<PdfDoc, "pages" | "kb" | "count">): PdfDoc => ({ ...d, count: d.groups.reduce((n, g) => n + g.qs.length, 0), pages: info[d.slug]?.pages ?? 0, kb: info[d.slug]?.kb ?? 0 });

const paperDoc = (p: PaperData) => {
  const body = p.body ?? "UHS";
  const minutes = p.body ? mdcat.hours * 60 : paperMinutes(p.year);
  return done({
    slug: `${body.toLowerCase()}-${p.year}`, file: paperPdf(p), title: `${body} MDCAT ${p.year}`, kind: "Past paper, solved", set: body,
    region: bodyInfo[body]?.region ?? "Punjab", year: p.year, minutes, time: hrs(minutes),
    online: p.body ? boardPath(body, p.year) : paperPath(p.year),
    groups: subjects.map((s) => ({ name: s.name, qs: p.samples.filter((q) => (q as { subject?: string }).subject === s.name) })).filter((g) => g.qs.length),
  });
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
const akuGroups = [
  { name: "Maths reasoning", qs: akuMathematics.flatMap((c) => aku.Mathematics?.[c]?.samples ?? []) },
  { name: "Science reasoning", qs: ["Biology", "Chemistry", "Physics"].flatMap((s) => aku[s]?.[REASONING]?.samples.slice(0, 2) ?? []) },
].filter((g) => g.qs.length);

export const pastPdfs: PdfDoc[] = [...papers, ...boards].map(paperDoc);
export const samplePdfDocs: PdfDoc[] = [
  done({ slug: "mdcat-sample-paper", file: samplePdfs.mdcat, title: "MDCAT sample paper", kind: "Full-length practice paper", set: "Sample papers", minutes: mdcat.hours * 60, time: hrs(mdcat.hours * 60), online: "/mdcat/full-mock-test", groups: sample(Object.fromEntries(subjects.map((s) => [s.name, s.count]))) }),
  done({ slug: "nums-sample-paper", file: samplePdfs.nums, title: "NUMS sample paper", kind: "Full-length practice paper", set: "Sample papers", time: nums.time, online: "/nums-mdcat/past-papers", groups: sample(Object.fromEntries(nums.split)) }),
  done({ slug: "aku-sample-questions", file: samplePdfs.aku, title: "AKU sample questions", kind: "Practice set", set: "Sample papers", time: "Maths and science reasoning", online: "/aku-test/sample-questions", groups: akuGroups }),
];
export const pdfDocs = [...pastPdfs, ...samplePdfDocs];
export const sizeLabel = (kb: number) => (kb >= 1000 ? `${(kb / 1024).toFixed(1)} MB` : `${kb} KB`);
