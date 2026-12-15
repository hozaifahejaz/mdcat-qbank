import { papers, subjects } from "@/lib/public";
import { topics } from "@/lib/topics";

/* What the UHS papers asked again and again, per subject, for the "most repeated MCQs" pages and the important-topics
   page. Topics: the topic pages' own counts (questions of every solved UHS paper whose topic label fits the topic).
   Chapters: the chapter placing used by the chapter-wise weightage page. Nothing here is guessed. */
export const solved = [...papers].sort((a, b) => b.year - a.year);
export const firstYear = solved.at(-1)!.year;
export const lastYear = solved[0]!.year;

const chapterCount = (subject: string, chapter: string) =>
  solved.map((p) => p.chapters[subject]?.find((c) => c.chapter === chapter)?.n ?? 0);

export const repeated = subjects.map((s) => {
  const topicRows = topics
    .filter((t) => t.subject.slug === s.slug && t.inPapers > 0)
    .map((t) => ({ t, papers: t.years.length, asked: t.inPapers, last: t.years[0] ?? 0 }))
    .sort((a, b) => b.papers - a.papers || b.asked - a.asked);
  const chapterRows = s.chapters
    .map((c) => {
      const per = chapterCount(s.name, c.name);
      return { c, asked: per.reduce((a, b) => a + b, 0), papers: per.filter((n) => n > 0).length };
    })
    .filter((r) => r.asked > 0)
    .sort((a, b) => b.papers - a.papers || b.asked - a.asked);
  return { s, topicRows, chapterRows };
});
export const repeatedOf = (slug: string) => repeated.find((r) => r.s.slug === slug);
