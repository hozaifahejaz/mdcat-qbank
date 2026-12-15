import type { PaperData } from "@/lib/public";

/* Download copies of the free papers (public/pdf/, made by scripts/paper-pdfs.tsx from the same questions the pages
   show): questions, answer key, then every answer explained. Names are what the student sees in their downloads. */
export const pdfDir = "/pdf";
export const paperPdf = (p: Pick<PaperData, "body" | "year">) => `${pdfDir}/${(p.body ?? "UHS").toLowerCase()}-mdcat-${p.year}-past-paper.pdf`;
export const samplePdfs = {
  mdcat: `${pdfDir}/mdcat-sample-paper.pdf`,
  nums: `${pdfDir}/nums-sample-paper.pdf`,
  aku: `${pdfDir}/aku-sample-questions.pdf`,
};
