import Frame from "@/components/experiment10/Frame";
import Builder from "@/components/experiment10/Builder";
import I from "@/components/experiment10/I";
import { B, chapterList, subjectList } from "@/components/experiment10/data";

/* Experiment 10, practice: every way to practice on one screen. Three ready-made sets, then your own. */
const subjects = subjectList.map((s) => ({ ...s, chapters: chapterList.find((c) => c.name === s.name)?.chapters ?? [] }));

export default function Practice() {
  return (
    <Frame at="practice">
      <div className="h10-hello">
        <h1>Practice</h1>
        <p>Pick a ready set, or build your own below.</p>
      </div>

      <div className="tiles10">
        <a className="tile10 quick" href={`${B}/session`}>
          <span className="tile10-ic"><I n="bolt" size={22} /></span>
          <span className="tile10-txt"><b>Quick 10</b><small>Mixed, from the chapters you find hardest</small></span>
          <span className="tile10-meta">About 8 min</span>
        </a>
        <a className="tile10" href={`${B}/session`}>
          <span className="tile10-ic mint"><I n="clock" size={22} /></span>
          <span className="tile10-txt"><b>Full mock</b><small>180 MCQs · 3 hours, like the real paper</small></span>
        </a>
        <a className="tile10" href={`${B}/session`}>
          <span className="tile10-ic sky"><I n="paper" size={22} /></span>
          <span className="tile10-txt"><b>Past papers</b><small>PMDC 2026, 2025 and NUMS, in our own words</small></span>
        </a>
        <a className="tile10" href={`${B}/session`}>
          <span className="tile10-ic rose"><I n="redo" size={22} /></span>
          <span className="tile10-txt"><b>My mistakes</b><small>24 questions to try again</small></span>
        </a>
      </div>

      <Builder subjects={subjects} />
    </Frame>
  );
}
