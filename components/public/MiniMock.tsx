"use client";

import { useCallback, useEffect, useMemo, useRef, useState } from "react";
import { Figure } from "@/components/test/Figure";
import type { PublicQuestion } from "@/lib/public";
import { Blocks, isBlocks, StemText } from "@/lib/blocks";
import { readDeck, saveDeck, type DeckEntry } from "@/lib/deck-memory";
import { rich } from "@/lib/rich";

const letters = ["A", "B", "C", "D", "E"];
type Pool = { subject: string; count: number; colour: string; questions: PublicQuestion[] }[];

/* Pick n questions from a list at random, without repeats. */
const pick = <T,>(list: T[], n: number) => {
  const a = [...list];
  for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(Math.random() * (i + 1)); [a[i], a[j]] = [a[j]!, a[i]!]; }
  return a.slice(0, n);
};
const clock = (s: number) => `${Math.floor(s / 60)}:${String(s % 60).padStart(2, "0")}`;

/* The free mini mock on /mdcat/mock-test: a short timed paper drawn from the public sample questions, in the same
   subject proportions as the MDCAT. One question at a time with a numbered palette, then a score ring, a bar per
   subject and every answer explained. Runs entirely in the browser; no account and nothing sent anywhere.
   The mock is kept on the visitor's device as they go: after a reload or a closed tab it waits, clock stopped, for
   Continue (2026-12-25). Phones get the same full-screen question screen as the other free players. */
export default function MiniMock({ pool, minutes, fullMcqs, note = "Same pace and subject mix as the real paper. No negative marking.", fullLabel = "On a full paper" }: { pool: Pool; minutes: number; fullMcqs: number; note?: string; fullLabel?: string }) {
  const total = pool.reduce((n, p) => n + p.count, 0);
  const colour = Object.fromEntries(pool.map((p) => [p.subject, p.colour]));
  const [stage, setStage] = useState<"start" | "test" | "done">("start");
  const [qs, setQs] = useState<(PublicQuestion & { subject: string })[]>([]);
  const [picked, setPicked] = useState<Record<number, number>>({});
  const [at, setAt] = useState(0);
  const [left, setLeft] = useState(minutes * 60);
  const [saved, setSaved] = useState<DeckEntry | null>(null);
  const [phone, setPhone] = useState(false);
  const [sheet, setSheet] = useState(false);
  const screen = useRef<HTMLDivElement>(null);

  useEffect(() => {
    // The page is built without a visitor, so what this device remembers is read once it is on screen.
    setSaved(readDeck("mini"));
    const m = matchMedia("(max-width: 640px)");
    const on = () => setPhone(m.matches);
    on();
    m.addEventListener("change", on);
    return () => m.removeEventListener("change", on);
  }, []);

  /* Everything needed to carry on, always current, for the saves below. */
  const now = useRef({ stage, qs, picked, at, left });
  useEffect(() => { now.current = { stage, qs, picked, at, left }; });
  const keep = useCallback(() => {
    const s = now.current;
    if (s.stage === "test") saveDeck("mini", { n: document.title.split(/[:|]/)[0]!.trim(), e: { q: s.qs.map((q) => q.id), p: s.picked, c: s.at, x: s.left } });
  }, []);
  useEffect(() => { if (stage === "test") keep(); }, [stage, picked, at, keep]);
  useEffect(() => { if (stage === "test" && left % 5 === 0) keep(); }, [stage, left, keep]);
  useEffect(() => { window.addEventListener("pagehide", keep); return () => window.removeEventListener("pagehide", keep); }, [keep]);

  const every = useMemo(() => new Map(pool.flatMap((p) => p.questions.map((q) => [q.id, { ...q, subject: p.subject }] as const))), [pool]);
  const waiting = saved?.e && saved.e.x > 0 && saved.e.q.length > 0 && saved.e.q.every((id) => every.has(id)) ? saved.e : null;

  const resume = () => {
    if (!waiting) return;
    setQs(waiting.q.map((id) => every.get(id)!));
    setPicked(waiting.p);
    setAt(Math.min(waiting.c, waiting.q.length - 1));
    setLeft(waiting.x);
    setStage("test");
    toTop();
  };
  /* Exit on a phone: back to the page, with the mock waiting there. */
  const exit = useCallback(() => { keep(); setSaved(readDeck("mini")); setSheet(false); setStage("start"); }, [keep]);
  const start = () => {
    setQs(pool.flatMap((p) => pick(p.questions, p.count).map((q) => ({ ...q, subject: p.subject }))));
    setPicked({});
    setAt(0);
    setLeft(minutes * 60);
    setStage("test");
    toTop();
  };
  /* Bring the top of the mock into view when it starts and when it is marked. */
  const toTop = () => requestAnimationFrame(() => document.querySelector(".tm-run")?.scrollIntoView({ block: "start" }));
  const finish = () => {
    const work = Object.fromEntries(qs.flatMap((q, i) => (picked[i] === undefined ? [] : [[q.id, picked[i]!]])));
    const n = qs.filter((q, i) => picked[i] === q.answer).length;
    saveDeck("mini", { n: document.title.split(/[:|]/)[0]!.trim(), e: undefined, ...(Object.keys(work).length ? { l: { n, of: qs.length } } : {}) }, work);
    setSheet(false);
    setStage("done");
    toTop();
  };

  /* The phone screen covers the page: the page behind stays still, and the phone's back button closes the screen. */
  const full = phone && stage === "test";
  useEffect(() => {
    if (!full) return;
    const root = document.documentElement;
    root.classList.add("qz-full");
    history.pushState({ mock: 1 }, "");
    let popped = false;
    const back = () => { popped = true; exit(); };
    window.addEventListener("popstate", back);
    return () => {
      root.classList.remove("qz-full");
      window.removeEventListener("popstate", back);
      if (!popped && history.state?.mock) history.back();
    };
  }, [full, exit]);
  useEffect(() => { screen.current?.scrollTo(0, 0); }, [at]);

  useEffect(() => {
    if (stage !== "test") return;
    if (left <= 0) { finish(); return; }
    const t = setTimeout(() => setLeft((s) => s - 1), 1000);
    return () => clearTimeout(t);
  }, [stage, left]);

  const score = useMemo(() => qs.reduce((n, q, i) => n + (picked[i] === q.answer ? 1 : 0), 0), [qs, picked]);
  const bySubject = useMemo(() => pool.map((p) => {
    const mine = qs.map((q, i) => ({ q, i })).filter((x) => x.q.subject === p.subject);
    return { subject: p.subject, n: mine.length, right: mine.filter((x) => picked[x.i] === x.q.answer).length };
  }), [pool, qs, picked]);
  const answered = Object.keys(picked).length;

  if (stage === "start") {
    return (
      <div className="tm-start x3-card">
        <div className="tm-big"><b>{total}</b> <span>MCQs</span><i /><b>{minutes}</b> <span>minutes</span></div>
        <div className="tm-split" aria-hidden="true">
          {pool.map((p) => <i key={p.subject} style={{ flexGrow: p.count, background: p.colour }} />)}
        </div>
        <ul className="tm-keys">
          {pool.map((p) => <li key={p.subject}><i style={{ background: p.colour }} />{p.subject}<b>{p.count}</b></li>)}
        </ul>
        <p>{note}</p>
        {waiting ? (
          <>
            <p><b>Your mock is waiting:</b> {Object.keys(waiting.p).length} of {waiting.q.length} answered, {clock(waiting.x)} left.</p>
            <button type="button" className="x3-btn x3-blue x3-big" onClick={resume}>Continue the mock</button>
            <button type="button" className="tm-new" onClick={start}>Start a new one</button>
          </>
        ) : (
          <>
            {saved?.l && <p>{saved.l.n} of {saved.l.of} right last time</p>}
            <button type="button" className="x3-btn x3-blue x3-big" onClick={start}>Start the mock</button>
          </>
        )}
      </div>
    );
  }

  if (stage === "test") {
    const q = qs[at]!;
    const mine = picked[at];
    const options = (
      <ol className="pick">
        {q.options.map((o, j) => (
          <li key={j}>
            <button type="button" className={j === mine ? "on" : ""} aria-pressed={j === mine}
              onClick={() => setPicked({ ...picked, [at]: j })}>
              <b>{letters[j]}</b>{" "}<span>{rich(o)}</span>
            </button>
          </li>
        ))}
      </ol>
    );
    if (phone) {
      const blank = qs.length - answered;
      return (
        <div ref={screen} className={`qz js full pd exam${sheet ? " sheet" : ""}`} aria-label="Mock test">
          <div className="qz-top">
            <button type="button" className="qz-exit" onClick={exit}>Exit</button>
            <p><span>Question {at + 1} of {qs.length}</span></p>
            <div className="pd-tools"><span className="pd-clock" role="timer" aria-live="off">{clock(Math.max(left, 0))}</span></div>
            <div className="qz-bar" aria-hidden="true"><i style={{ width: `${((at + 1) / qs.length) * 100}%` }} /></div>
            <div className="qz-row">
              <div className="qz-sheet-h"><b>Navigator</b><button type="button" className="qz-close" onClick={() => setSheet(false)}>Close</button></div>
              <ol className="qz-nav" aria-label="Questions">
                {qs.map((x, i) => (
                  <li key={x.id}><button type="button" aria-label={`Question ${i + 1}`} aria-current={i === at ? "true" : undefined}
                    className={picked[i] !== undefined ? "ans" : ""} onClick={() => { setAt(i); setSheet(false); }}>{i + 1}</button></li>
                ))}
              </ol>
              <button type="button" className="qz-submit" onClick={finish}>{blank ? `Finish with ${blank} unanswered` : "Finish the mock"}</button>
            </div>
          </div>
          <div className="qz-cards">
            <article className="pq on">
              <h3><span>Q{at + 1}</span>{" "}<span><StemText text={q.stem} /></span></h3>
              <Figure svg={q.figure} />
              {options}
            </article>
          </div>
          <div className="qz-foot">
            <button type="button" className="x3-btn hm-ghost" data-qz-prev="" disabled={at === 0} onClick={() => setAt(at - 1)}>Previous</button>
            <button type="button" className="qz-pal" onClick={() => setSheet(true)}>Navigator</button>
            {at < qs.length - 1
              ? <button type="button" className="x3-btn x3-blue" data-qz-main="" onClick={() => setAt(at + 1)}>Next</button>
              : <button type="button" className="x3-btn x3-blue" data-qz-main="" onClick={() => (blank ? setSheet(true) : finish())}>Finish</button>}
          </div>
          <button type="button" className="qz-scrim" aria-label="Close the navigator" onClick={() => setSheet(false)} />
        </div>
      );
    }
    return (
      <div className="tm-run">
        <div className="tm-bar x3-card" role="timer" aria-live="off">
          <b>{clock(Math.max(left, 0))}</b>
          <span className="tm-prog" aria-label={`${answered} of ${qs.length} answered`}><i style={{ width: `${(answered / qs.length) * 100}%` }} /></span>
          <small>{answered}/{qs.length}</small>
          <button type="button" className="x3-btn x3-dark" onClick={finish}>Finish</button>
        </div>

        <article className="pq tm-q x3-card">
          <div className="tm-qhead"><span style={{ "--c": colour[q.subject] } as React.CSSProperties}>{q.subject}</span><small>Question {at + 1} of {qs.length}</small></div>
          <h3><StemText text={q.stem} /></h3>
          <Figure svg={q.figure} />
          {options}
          <div className="tm-nav">
            <button type="button" className="x3-btn x3-line" disabled={at === 0} onClick={() => setAt(at - 1)}>Back</button>
            {at < qs.length - 1
              ? <button type="button" className="x3-btn x3-blue" onClick={() => setAt(at + 1)}>Next</button>
              : <button type="button" className="x3-btn x3-blue" onClick={finish}>See my score</button>}
          </div>
        </article>

        <nav className="tm-pal" aria-label="Questions">
          {qs.map((x, i) => (
            <button key={x.id} type="button" aria-current={i === at ? "true" : undefined}
              className={picked[i] !== undefined ? "done" : ""} onClick={() => setAt(i)}>{i + 1}</button>
          ))}
        </nav>
      </div>
    );
  }

  const pct = Math.round((score / qs.length) * 100);
  return (
    <div className="tm-run">
      <div className="tm-result x3-card" aria-live="polite">
        <div className="tm-ring" style={{ "--p": pct } as React.CSSProperties}>
          <svg viewBox="0 0 120 120" aria-hidden="true"><circle cx="60" cy="60" r="52" /><circle cx="60" cy="60" r="52" pathLength="100" /></svg>
          <div><b>{score}<small>/{qs.length}</small></b> <span>{pct}%</span></div>
        </div>
        <div className="tm-sum">
          <p>{fullLabel}, about <b>{Math.round((score / qs.length) * fullMcqs)} / {fullMcqs}</b></p>
          <div className="tm-subs">
            {bySubject.filter((s) => s.n > 0).map((s) => (
              <div key={s.subject} style={{ "--c": colour[s.subject] } as React.CSSProperties}>
                <span>{s.subject}</span><em>{s.right}/{s.n}</em>
                <i><u style={{ width: `${(s.right / s.n) * 100}%` }} /></i>
              </div>
            ))}
          </div>
          <button type="button" className="x3-btn x3-line" onClick={start}>Try a new mock</button>
        </div>
      </div>

      <div className="pub-qs">
        {qs.map((q, i) => {
          const mine = picked[i];
          return (
            <article key={q.id} className="pq x3-card">
              <h3><span data-nosnippet>Q{i + 1}</span>{" "}<span><StemText text={q.stem} /></span></h3>
              <Figure svg={q.figure} />
              <ol className="pick">
                {q.options.map((o, j) => (
                  <li key={j}>
                    <button type="button" className={j === q.answer ? "right" : j === mine ? "wrong" : ""} disabled>
                      <b>{letters[j]}</b>{" "}<span>{rich(o)}</span>
                    </button>
                  </li>
                ))}
              </ol>
              <div className="why">
                <p className="ans"><b>{mine === undefined ? "Not answered." : mine === q.answer ? "Correct." : "Wrong."} Answer: {letters[q.answer]}.</b> {rich(q.options[q.answer])}</p>
                {isBlocks(q.why) ? <Blocks text={q.why} /> : <p>{rich(q.why)}</p>}
              </div>
            </article>
          );
        })}
      </div>
    </div>
  );
}
