import { ExamMark } from "@/components/Marks";

/* The home page's exams under the hero: four flat cards in one straight row (two by two on phones), each with its
   mark, who sets it and how many questions its bank holds, linking to the exam's page. Replaces the tilted ticket fan
   on the home page only; area pages keep the tickets. */

export type ExamCard = { id: string; mark: string; name: string; by: string; count: string; href: string; colour: string };

const Arrow = () => (
  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6" /></svg>
);

export default function ExamCards({ exams }: { exams: ExamCard[] }) {
  return (
    <ul className="x8-exams" aria-label="Tests">
      {exams.map((e, i) => (
        <li key={e.id} style={{ ["--c" as string]: e.colour, ["--d" as string]: `${i * 60}ms` }}>
          <a href={e.href}>
            <span className="x8-ex-top">
              <span className="x8-ex-mark"><ExamMark id={e.mark} size={20} /></span>
              <span className="x8-ex-go"><Arrow /></span>
            </span>
            <b>{e.name}</b>
            <small>{e.by}</small>
            <em>{e.count} MCQs</em>
          </a>
        </li>
      ))}
    </ul>
  );
}
