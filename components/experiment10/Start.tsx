"use client";

import { useState } from "react";
import Logo from "@/components/Logo";
import { ExamMark } from "@/components/Marks";
import { B } from "./data";
import I from "./I";

/* Setting up, one question per screen: which exam, which year, then straight into the first questions. */
const EXAMS = [
  { id: "mdcat", name: "PMDC MDCAT", note: "180 MCQs · 3 hours" },
  { id: "nums", name: "NUMS MDCAT", note: "150 MCQs · 2 hours 45 minutes" },
  { id: "aku", name: "AKU test", note: "Science, English and reasoning" },
  { id: "fsc1", name: "FSc Pre-Medical", note: "Part 1 and Part 2 chapters" },
];
const SOON = ["FCPS Part 1", "PGET", "MD and MS tests", "NLE"];
const YEARS = ["2026", "2027", "2028", "Not sure yet"];

export default function Start() {
  const [step, setStep] = useState(0);
  const [exams, setExams] = useState<string[]>(["mdcat"]);
  const [year, setYear] = useState("2027");
  const toggle = (id: string) => setExams((x) => (x.includes(id) ? x.filter((y) => y !== id) : [...x, id]));

  return (
    <div className="st10">
      <header className="st10-top">
        <Logo href={B} size={22} />
        <ol className="st10-dots" aria-label={`Step ${step + 1} of 3`}>
          {[0, 1, 2].map((i) => <li key={i} className={i <= step ? "on" : ""} />)}
        </ol>
        <span className="st10-n">{step + 1} of 3</span>
      </header>

      <main className="st10-body">
        {step === 0 && (
          <section>
            <h1>Which exam are you preparing for?</h1>
            <p className="st10-sub">Pick one or more. You can change this later.</p>
            <ul className="st10-list">
              {EXAMS.map((e) => {
                const on = exams.includes(e.id);
                return (
                  <li key={e.id}>
                    <button type="button" className={on ? "st10-opt on" : "st10-opt"} aria-pressed={on} onClick={() => toggle(e.id)}>
                      <span className="st10-mark"><ExamMark id={e.id} size={22} /></span>
                      <span className="st10-txt"><b>{e.name}</b><small>{e.note}</small></span>
                      <span className="st10-tick">{on && <I n="check" size={14} w={3} />}</span>
                    </button>
                  </li>
                );
              })}
            </ul>
            <p className="st10-soon"><b>For doctors, coming soon:</b> {SOON.join(", ")}</p>
          </section>
        )}

        {step === 1 && (
          <section>
            <h1>When is your exam?</h1>
            <p className="st10-sub">We use it to count down and pace your practice.</p>
            <div className="st10-years">
              {YEARS.map((y) => (
                <button key={y} type="button" className={year === y ? "on" : ""} aria-pressed={year === y} onClick={() => setYear(y)}>{y}</button>
              ))}
            </div>
          </section>
        )}

        {step === 2 && (
          <section className="st10-ready">
            <div className="st10-badge"><I n="check" size={30} w={2.6} /></div>
            <h1>You&apos;re all set</h1>
            <p className="st10-sub">Let&apos;s see where you stand with ten quick questions from every subject. It takes about five minutes.</p>
          </section>
        )}
      </main>

      <footer className="st10-foot">
        {step > 0 ? <button type="button" className="b10 b10-soft" onClick={() => setStep(step - 1)}>Back</button> : <span />}
        {step < 2
          ? <button type="button" className="b10 b10-blue" disabled={step === 0 && exams.length === 0} onClick={() => setStep(step + 1)}>Continue<I n="arrow" size={16} w={2.2} /></button>
          : <div className="st10-two"><a className="b10 b10-soft" href={`${B}/home`}>Skip for now</a><a className="b10 b10-blue" href={`${B}/session`}>Start 10 questions<I n="arrow" size={16} w={2.2} /></a></div>}
      </footer>
    </div>
  );
}
