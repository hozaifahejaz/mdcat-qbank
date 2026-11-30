"use client";

import { Markhor } from "@/components/Logo";
import { ExamMark, SubjectMark, hasSubjectMark } from "@/components/Marks";
import { useArea } from "@/components/experiment4/ExamState";
import TrackMark from "@/components/experiment4/TrackMark";

/* The live landing's subjects orbit, made to follow the area picked in the hero on landing experiment 8: the inner
   ring is that area's subjects and the outer ring its tests plus the practice tools. Pre-medical keeps the live
   landing's rings exactly, and only pre-medical shows the links to the subject pages (the only area that has them). */

type Sat = { name: string; id?: string };
const tools: Sat[] = [{ name: "Timed mocks" }, { name: "My mistakes" }];
const medicalOuter: Sat[] = [
  { name: "MDCAT", id: "mdcat" }, { name: "NUMS", id: "nums" }, { name: "AKU", id: "aku" }, { name: "Past papers" },
  { name: "FSc Part 1", id: "fsc1" }, { name: "FSc Part 2", id: "fsc2" }, ...tools,
];
const markName = (s: string) => (s === "Maths" ? "Mathematics" : s);

/* soon: on the live landing an area with no open test says so under its orbit. */
/* counts: pre-medical's five subjects with their page and question count. Given, the orbit is just those five on
   one ring, each a link to its MCQ page (no tests, no tools), and the links row under it gives way to one syllabus
   link. */
type Counted = { name: string; href: string; count: string };
export default function Orbit({ links, soon = false, counts }: { links: React.ReactNode; soon?: boolean; counts?: Counted[] }) {
  const { area } = useArea();
  if (counts && area.id === "medical") return (
    <>
      <div className="orbit x8-orbit5" aria-label={`${area.name} subjects`}>
        <div className="orb r2">
          {counts.map((s, i) => (
            <span key={s.name} className="sat" style={{ ["--a" as string]: `${(360 / counts.length) * i - 90}deg` }}>
              <a href={s.href}>
                <em style={{ color: area.page.subjects.find((x) => x.name === s.name)?.c }}>{hasSubjectMark(markName(s.name)) ? <SubjectMark subject={markName(s.name)} size={18} /> : null}</em>
                <span><b>{s.name}</b><small>{s.count} MCQs</small></span>
              </a>
            </span>
          ))}
        </div>
        <div className="orb r1" />
        <div className="core"><Markhor height={52} /></div>
      </div>
      {links}
    </>
  );
  const subjects = area.page.subjects;
  const outer: Sat[] = area.id === "medical" ? medicalOuter : [...area.exams.slice(0, 6).map((e) => ({ name: e.name, id: e.id })), ...tools];
  const examMark = (id: string) => ExamMark({ id, size: 16 }) ?? <TrackMark id={area.id} size={16} />;

  return (
    <>
      <div className="orbit" aria-label={`${area.name} subjects and tests`} key={area.id}>
        <div className="orb r2">
          {outer.map((o, i) => (
            <span key={o.name} className="sat" style={{ ["--a" as string]: `${(360 / outer.length) * i}deg` }}><i>{o.id && examMark(o.id)}{o.name}</i></span>
          ))}
        </div>
        <div className="orb r1">
          {subjects.map((s, i) => (
            <span key={s.name} className="sat" style={{ ["--a" as string]: `${(360 / subjects.length) * i + 20}deg` }}>
              <i><em style={{ color: s.c }}>{hasSubjectMark(markName(s.name)) ? <SubjectMark subject={markName(s.name)} size={16} /> : <b className="x8-dot" style={{ background: s.c }} />}</em>{s.name}</i>
            </span>
          ))}
        </div>
        <div className="core"><Markhor height={52} /></div>
      </div>
      {area.id === "medical" && links}
      {soon && !area.exams.some((e) => e.live) && <p className="x8-orbitsoon"><span className="x8-soonbadge">Coming soon</span>{area.name} subjects and tests are on the way.</p>}
    </>
  );
}
