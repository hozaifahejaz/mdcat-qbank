/* Every past paper question on one MDCAT chapter, from every paper the site has solved (UHS and the other testing
   bodies), for the chapter-wise past paper pages (/mdcat/<subject>/<chapter>/past-papers). Which chapter a question
   belongs to comes from lib/paper-chapters.json, written before each build by scripts/paper-chapters.mjs. */
import placed from "@/lib/paper-chapters.json";
import { boardPath, boards, paperPath, papers, type PaperData, type PublicQuestion } from "@/lib/public";

const chapterOf = placed as Record<string, string>;

export type ChapterPaper = { label: string; body: string; year: number; path: string; qs: PublicQuestion[] };

/* Newest first; within a year UHS first, then the other bodies by name. */
const allPapers: PaperData[] = [...papers, ...boards].sort((a, b) => b.year - a.year || (a.body ? 1 : 0) - (b.body ? 1 : 0) || (a.body ?? "").localeCompare(b.body ?? ""));

export function chapterPapers(subject: string, chapter: string): ChapterPaper[] {
  return allPapers
    .map((p) => {
      const body = p.body ?? "UHS";
      return {
        label: `${body} ${p.year}`, body, year: p.year,
        path: p.body ? boardPath(p.body, p.year) : paperPath(p.year),
        qs: p.samples.filter((q) => q.subject === subject && chapterOf[q.id] === chapter),
      };
    })
    .filter((x) => x.qs.length > 0);
}

/* Ideas asked again and again: a question topic (the bank's label, such as "Kidney and ADH") that came up in two or
   more different papers. Sorted by how many papers asked it, then how often. */
export function repeatedTopics(list: ChapterPaper[]) {
  const seen = new Map<string, { papers: Set<string>; n: number }>();
  for (const p of list) for (const q of p.qs) {
    if (!q.topic) continue;
    const t = seen.get(q.topic) ?? { papers: new Set<string>(), n: 0 };
    t.papers.add(p.label);
    t.n++;
    seen.set(q.topic, t);
  }
  return [...seen]
    .filter(([, v]) => v.papers.size >= 2)
    .map(([topic, v]) => ({ topic, papers: [...v.papers], n: v.n }))
    .sort((a, b) => b.papers.length - a.papers.length || b.n - a.n || a.topic.localeCompare(b.topic));
}

export const chapterPapersPath = (subjectSlug: string, chapterSlug: string) => `/mdcat/${subjectSlug}/${chapterSlug}/past-papers`;
