"use client";

import { useEffect, useState } from "react";
import { SubjectMark } from "@/components/Marks";
import { B } from "./data";
import I from "./I";

type Subject = { name: string; short: string; tone: string; solid: string; chapters: { name: string; total: number }[] };

/* Build your own set in three choices: subject, chapters, how many. Learn or test is one switch. */
export default function Builder({ subjects }: { subjects: Subject[] }) {
  const [sub, setSub] = useState(subjects[0].name);
  const [chosen, setChosen] = useState<string[]>([]);
  const [count, setCount] = useState(20);
  const [mode, setMode] = useState<"learn" | "test">("learn");

  useEffect(() => {
    const s = new URLSearchParams(location.search).get("subject");
    if (s && subjects.some((x) => x.name === s)) setSub(s);
  }, [subjects]);

  const s = subjects.find((x) => x.name === sub)!;
  const toggle = (c: string) => setChosen((x) => (x.includes(c) ? x.filter((y) => y !== c) : [...x, c]));
  const pickSubject = (n: string) => { setSub(n); setChosen([]); };
  const what = chosen.length === 0 ? `all ${s.short} chapters` : chosen.length === 1 ? chosen[0] : `${chosen.length} chapters`;

  return (
    <section className="c10 bd10" id="build">
      <div className="c10-head"><h3>Build your own set</h3></div>

      <p className="bd10-label">Subject</p>
      <div className="bd10-subs" role="radiogroup" aria-label="Subject">
        {subjects.map((x) => (
          <button key={x.name} type="button" role="radio" aria-checked={x.name === sub} className={x.name === sub ? "on" : ""} onClick={() => pickSubject(x.name)} style={{ ["--t" as string]: x.tone, ["--s" as string]: x.solid }}>
            <span><SubjectMark subject={x.name} size={18} /></span>{x.short}
          </button>
        ))}
      </div>

      <p className="bd10-label">Chapters <small>{chosen.length === 0 ? "All" : `${chosen.length} chosen`}</small></p>
      <div className="bd10-chs">
        <button type="button" className={chosen.length === 0 ? "on" : ""} aria-pressed={chosen.length === 0} onClick={() => setChosen([])}>All chapters</button>
        {s.chapters.map((c) => (
          <button key={c.name} type="button" className={chosen.includes(c.name) ? "on" : ""} aria-pressed={chosen.includes(c.name)} onClick={() => toggle(c.name)}>{c.name}</button>
        ))}
      </div>

      <div className="bd10-row">
        <div>
          <p className="bd10-label">Questions</p>
          <div className="seg10" role="radiogroup" aria-label="How many questions">
            {[10, 20, 40].map((n) => (
              <button key={n} type="button" role="radio" aria-checked={count === n} className={count === n ? "on" : ""} onClick={() => setCount(n)}>{n}</button>
            ))}
          </div>
        </div>
        <div>
          <p className="bd10-label">Answers</p>
          <div className="seg10" role="radiogroup" aria-label="When to see answers">
            <button type="button" role="radio" aria-checked={mode === "learn"} className={mode === "learn" ? "on" : ""} onClick={() => setMode("learn")}>As I go</button>
            <button type="button" role="radio" aria-checked={mode === "test"} className={mode === "test" ? "on" : ""} onClick={() => setMode("test")}><I n="clock" size={15} />At the end</button>
          </div>
        </div>
      </div>

      <div className="bd10-go">
        <p>{count} questions from {what}</p>
        <a className="b10 b10-blue b10-big" href={`${B}/session`}>Start<I n="arrow" size={18} w={2.2} /></a>
      </div>
    </section>
  );
}
