"use client";

import { useEffect, useRef, useState } from "react";
import Phone from "@/components/experiment7/Phone";

/* The app section of landing experiment 8, taken from experiment 7's story: on wide screens one phone sits beside the
   text and stays there while the visitor scrolls; each step of practicing scrolls past and the phone moves to that
   screen, with a rail showing which step is on. On phones the steps stack, each with its own screen. It takes the
   place of the live landing's apps card, so it opens with a section heading (not the page's h1) and keeps the
   "apps coming soon" line. */

/* Three steps, each on its own screen of the phone (components/experiment7/Phone.tsx numbers them 0 to 5: home,
   chapters, question, mock, mistakes, progress). The intro shows home. */
const steps = [
  { screen: 2, h: "Answer.", m: "Then see why.", p: "Each answer shows why it's right, and why the other options aren't." },
  { screen: 3, h: "Sit the real paper.", m: "Same count, same clock.", p: "Full mocks timed like the exam you're taking, with every question marked." },
  { screen: 4, h: "Miss one?", m: "It comes back.", p: "Wrong answers wait in My mistakes until you get them right. Then they leave." },
];
const shown = [0, ...steps.map((s) => s.screen)];

/* A small card that floats beside the phone, one per screen shown, in the way the live landing floats cards around
   its headline: it names the detail worth noticing on that screen. */
const floats: Record<number, { t: string; s: string }> = {
  0: { t: "MDCAT, NUMS and AKU", s: "FSc Part 1 and 2 too" },
  2: { t: "Why B, and why not A, C, D", s: "A reason for each option" },
  3: { t: "Real count, real clock", s: "MDCAT: 180 MCQs in 3 hours" },
  4: { t: "18 mistakes cleared", s: "This week" },
};

export default function AppStory() {
  const [active, setActive] = useState(0);
  const [seen, setSeen] = useState<number[]>([]);
  const box = useRef<HTMLElement>(null);

  useEffect(() => {
    const els = Array.from(box.current!.querySelectorAll<HTMLElement>("[data-step]"));
    const io = new IntersectionObserver((es) => {
      for (const e of es) if (e.isIntersecting) {
        const i = Number((e.target as HTMLElement).dataset.step);
        setActive(i);
        setSeen((s) => (s.includes(i) ? s : [...s, i]));
      }
    }, { rootMargin: "-45% 0px -45% 0px" });
    els.forEach((el) => io.observe(el));
    return () => io.disconnect();
  }, []);

  return (
    <section id="app" className="x7 x7-story" ref={box}>
      <div className="x3-wrap x7-storyin">
        <div className="x7-steps">
          <div className="x7-step x7-intro x8-appintro" data-step={0}>
            <h2>Practice that<span>explains itself.</span></h2>
            <p>Every chapter, every mock and every mistake in one place, with the reason behind every answer.</p>
            <small className="x3-proof">iOS and Android apps coming soon.</small>
            <div className="x7-inline"><Phone active={seen.includes(0) ? 0 : -1} only={0} /></div>
          </div>
          {steps.map((s, k) => {
            const i = s.screen;
            return (
              <div key={s.h} className={active === i ? "x7-step on" : "x7-step"} data-step={i}>
                <span className="x7-num">{String(k + 1).padStart(2, "0")}</span>
                <h2>{s.h}<span>{s.m}</span></h2>
                <p>{s.p}</p>
                <div className="x7-inline"><Phone active={seen.includes(i) ? i : -1} only={i} /></div>
              </div>
            );
          })}
        </div>
        <div className="x7-stage">
          <div className="x7-sticky">
            <ol className="x7-rail" aria-hidden="true">
              {shown.map((i) => <li key={i} className={i === active ? "on" : i < active ? "past" : ""} />)}
            </ol>
            <Phone active={active} />
            <div key={active} className={shown.indexOf(active) % 2 ? "x7-float low" : "x7-float"} aria-hidden="true">
              <i><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.6" strokeLinecap="round" strokeLinejoin="round"><path d="M5 12.5l4.5 4.5L19 7.5" /></svg></i>
              <span><b>{floats[active].t}</b><small>{floats[active].s}</small></span>
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}
