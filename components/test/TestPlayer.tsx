"use client";

import { StemText } from "@/lib/blocks";
import { ZoomFigure as Figure } from "@/components/test/ZoomFigure";
import { useCallback, useEffect, useMemo, useRef, useState, useSyncExternalStore } from "react";
import { go as leave } from "@/components/Nav";
import Explanation, { AnsweredOptions, ResultStrip } from "@/components/test/Explanation";
import Protected from "@/components/test/Protected";
import ThemeToggle from "@/components/ThemeToggle";
import { ApiError } from "@/lib/api";
import { friendlyError } from "@/lib/auth";
import { clock, letters, script, span } from "@/lib/format";
import { type OpenAttempt, type Stats, checkAnswer, finishTest, lockAnswer, peekAnswer, reportQuestion, saveAnswer, savePosition, setBookmark } from "@/lib/study";
import { updateOpen } from "@/lib/open-copy";
import type { Question } from "@/lib/bank";
import type { AccountUser } from "@/lib/user";
import { rich } from "@/lib/rich";
import { NEG_MARK } from "@/lib/site";

const SIZE_KEY = "q-text-size";
const sizeNames = ["Normal", "Large", "Larger"];
const HOLD_MS = 450;

type Props = { user: AccountUser; attempt: OpenAttempt; note?: string };

/* One screen for every way of answering questions: the question and its options on a plain page, a thin bar on top,
   and Previous, Navigator and Next pinned to the bottom. Every answer is saved on the server as it's picked, so
   leaving, refreshing or switching device carries on where the student was.
   tutor: Submit under the options shows the answer and its explanation straight away.
   timed / mock: answers and explanations only on the results page. Either can run on the server's clock. */
export default function TestPlayer({ user, attempt, note }: Props) {
  const { mode, title, items } = attempt;
  const n = items.length;
  const tutor = mode === "tutor";
  const [i, setI] = useState(() => {
    // A one-way mock reopens on the first question not yet left behind, or the skipped one being answered.
    const p = attempt.position;
    if (attempt.noBack && attempt.mode !== "tutor" && p?.behind?.length) {
      const back = new Set(p.behind), ret = new Set(p.returned ?? []);
      const ahead = items.findIndex((_, k) => !back.has(k));
      if (ahead >= 0) return ahead;
      const open = items.findIndex((x, k) => x.answer === null && !ret.has(k));
      return open >= 0 ? open : items.length - 1;
    }
    return Math.max(0, items.findIndex((x) => x.answer === null && !x.checked));
  });
  // FCPS Part 1 mocks (attempt.noBack): Next can't be undone. Questions left behind are shut, except one left
  // unanswered, which comes back once after the last question. A page reload counts everything before the first
  // unanswered question as left behind.
  const oneWay = !!attempt.noBack && mode !== "tutor";
  // The place is kept on the server (savePosition), so a reload carries on exactly where the candidate was.
  const kept = attempt.position;
  const [behind, setBehind] = useState<Set<number>>(() => new Set(!oneWay ? [] : kept?.behind ?? items.map((_, k) => k).filter((k) => k < Math.max(0, items.findIndex((x) => x.answer === null && !x.checked)))));
  const [returned, setReturned] = useState<Set<number>>(() => new Set(oneWay ? kept?.returned ?? [] : []));
  const [answers, setAnswers] = useState<(number | null)[]>(() => items.map((x) => x.answer));
  const [flagged, setFlagged] = useState<boolean[]>(() => items.map((x) => x.flagged));
  const [reveals, setReveals] = useState<(Question | null)[]>(() => items.map((x) => x.reveal));
  const [stats, setStats] = useState<(Stats | null)[]>(() => items.map((x) => x.stats));
  const [marks, setMarks] = useState<Set<string>>(() => new Set(items.filter((x) => x.bookmarked).map((x) => x.q.id)));
  const [now, setNow] = useState(() => Date.now());
  const [sheet, setSheet] = useState(false);
  const [dialog, setDialog] = useState<null | "submit" | "exit" | "report" | "skip" | "returning">(null);
  const [problem, setProblem] = useState("");
  const [busy, setBusy] = useState(false);
  // When an answer was last submitted: Next can stand where Submit was, and the second click of a double click must
  // not skip the explanation.
  const checkedAt = useRef(0);
  const pending = useRef(0);
  // Options the student has ruled out, per question. A thinking aid only: nothing is saved or marked.
  const [struck, setStruck] = useState<Record<number, number[]>>({});
  const [size, setSize] = useState(0);
  useEffect(() => { try { setSize(Math.min(2, Math.max(0, Number(localStorage.getItem(SIZE_KEY)) || 0))); } catch {} }, []);
  const nextSize = () => { const v = (size + 1) % 3; setSize(v); try { localStorage.setItem(SIZE_KEY, String(v)); } catch {} };

  // Seconds spent on each question while it was on screen and still open to answer.
  const spent = useRef<number[]>(items.map((x) => x.seconds ?? 0));
  const since = useRef(Date.now());
  const [times, setTimes] = useState<number[]>(() => spent.current.slice());

  // The clock is the server's: the deadline it set, corrected for how far this device's clock is off.
  const skew = useMemo(() => attempt.now - Date.now(), [attempt.now]);
  const left = attempt.deadlineAt === null ? null : Math.max(0, Math.round((attempt.deadlineAt - (now + skew)) / 1000));
  const item = items[i]!;
  const q = item.q;
  const chosen = answers[i] ?? null;
  const reveal = tutor ? reveals[i] : null;
  const answered = tutor ? reveals.filter(Boolean).length : answers.filter((a) => a !== null).length;
  const modeName = attempt.kind === "past-paper" ? "Past paper" : mode === "mock" ? "Mock" : tutor ? (left === null ? "Tutor" : "Timed tutor") : left === null ? "Test" : "Timed test";

  /* Adds the time since the question came up to its total, and starts counting again from now. */
  const tally = (k: number, counts: boolean) => {
    const t = Date.now();
    if (counts) spent.current[k] = (spent.current[k] ?? 0) + Math.min(600, (t - since.current) / 1000);
    since.current = t;
    return Math.max(1, Math.round(spent.current[k] ?? 0));
  };

  const leaving = useRef(false);
  const flushRef = useRef<() => Promise<boolean>>(async () => true);
  const timeUp = useRef(false);
  // Answers still being locked in behind a result that is already on screen.
  const locks = useRef(new Set<Promise<void>>());
  // Practice: an answer picked but never submitted counts too, so it is locked in before the set is marked.
  const lockPicksRef = useRef<() => Promise<void>>(async () => {});
  const submit = useCallback(async () => {
    if (leaving.current) return;
    leaving.current = true;
    setBusy(true);
    try {
      await lockPicksRef.current();
      await Promise.allSettled([...locks.current]);
      // Every answer must be on the server before the test is marked. With the clock run out the server marks it
      // anyway, so then it goes ahead with what it has.
      if (!(await flushRef.current()) && !timeUp.current) {
        const k = unsaved.current.size;
        throw new Error(`${k} answer${k === 1 ? " hasn't" : "s haven't"} reached us yet. Check your connection and press End test again. Nothing is lost.`);
      }
      const done = await finishTest(attempt.id);
      // Nothing was checked, so there's no result to show.
      leave(done.empty ? "/practice" : `/review?id=${encodeURIComponent(attempt.id)}`, true);
    } catch (e) {
      leaving.current = false;
      setBusy(false);
      setProblem(e instanceof Error && !(e instanceof ApiError) ? e.message : friendlyError(e));
    }
  }, [attempt.id]);

  useEffect(() => {
    const t = setInterval(() => setNow(Date.now()), 1000);
    return () => clearInterval(t);
  }, []);
  useEffect(() => { if (left !== null && left <= 0) { timeUp.current = true; submit(); } }, [left, submit]);

  /* Answers and flags that haven't reached the server yet, the latest per question. A save that fails on a dropped
     connection stays here and is sent again every few seconds, as soon as the browser is back online, and before the
     test ends, so nothing picked offline is lost. Kept on this device too, so a reload while offline keeps them. */
  type Unsaved = { answer: number | null; flag: boolean; secs: number; seq: number; flagOnly: boolean };
  const store = `unsaved:${attempt.id}`;
  const unsaved = useRef(new Map<number, Unsaved>());
  const inflight = useRef(new Set<number>());
  const seq = useRef(0);
  const [waiting, setWaiting] = useState<number[]>([]);
  const sync = () => {
    setWaiting([...unsaved.current.keys()].sort((a, b) => a - b));
    try {
      if (unsaved.current.size) localStorage.setItem(store, JSON.stringify([...unsaved.current]));
      else localStorage.removeItem(store);
    } catch {}
  };
  const send = (k: number): Promise<boolean> => {
    const u = unsaved.current.get(k);
    if (!u) return Promise.resolve(true);
    if (inflight.current.has(k)) return Promise.resolve(false);
    inflight.current.add(k);
    pending.current++;
    const mine = u.seq;
    return saveAnswer(attempt.id, items[k]!.idx, u.answer, u.flag, u.secs, u.flagOnly)
      .then(() => true, (e) => {
        if (e instanceof ApiError && (e.code === "time_up" || e.code === "finished")) {
          if (!leaving.current) { leaving.current = true; leave(`/review?id=${encodeURIComponent(attempt.id)}`, true); }
          return true;
        }
        // Already checked, or refused outright: sending it again can't help.
        if (e instanceof ApiError && (e.code === "locked" || (e.status >= 400 && e.status < 500 && e.status !== 408 && e.status !== 429))) return true;
        return false;
      })
      .then((done) => {
        inflight.current.delete(k);
        pending.current--;
        const now = unsaved.current.get(k);
        if (done && now?.seq === mine) unsaved.current.delete(k);
        sync();
        // A newer pick came in while this one was on its way: send that too.
        if (done && now && now.seq !== mine) return send(k);
        return done;
      });
  };
  const flush = async () => (await Promise.all([...unsaved.current.keys()].map(send))).every(Boolean);
  flushRef.current = flush;
  const save = (k: number, answer: number | null, flag: boolean, flagOnly = false) => {
    unsaved.current.set(k, { answer, flag, secs: tally(k, !reveals[k]), seq: ++seq.current, flagOnly });
    sync();
    void send(k);
  };
  // Picks made offline before a reload come back from this device and are sent again.
  useEffect(() => {
    let kept: [number, Unsaved][] = [];
    try { kept = JSON.parse(localStorage.getItem(store) || "[]"); } catch {}
    if (!Array.isArray(kept) || !kept.length) return;
    for (const [k, u] of kept) if (items[k] && !items[k]!.checked) unsaved.current.set(k, { ...u, seq: ++seq.current });
    setAnswers((a) => a.map((x, k) => { const u = unsaved.current.get(k); return u && !u.flagOnly ? u.answer : x; }));
    setFlagged((f) => f.map((x, k) => unsaved.current.get(k)?.flag ?? x));
    sync();
    void flush();
  }, []); // eslint-disable-line react-hooks/exhaustive-deps
  useEffect(() => {
    const retry = () => { if (unsaved.current.size) void flush(); };
    const t = setInterval(retry, 5000);
    window.addEventListener("online", retry);
    return () => { clearInterval(t); window.removeEventListener("online", retry); };
  }, []); // eslint-disable-line react-hooks/exhaustive-deps

  // Only unsaved answers need a warning; everything else is already on the server.
  useEffect(() => {
    const warn = (e: BeforeUnloadEvent) => { if ((pending.current > 0 || unsaved.current.size > 0) && !leaving.current) e.preventDefault(); };
    window.addEventListener("beforeunload", warn);
    return () => window.removeEventListener("beforeunload", warn);
  }, []);

  const out = struck[i] ?? [];
  const strike = (o: number) => {
    if (reveal || busy) return;
    const on = !out.includes(o);
    setStruck((m) => ({ ...m, [i]: on ? [...out, o] : out.filter((x) => x !== o) }));
    // Ruling out the picked option unpicks it.
    if (on && chosen === o) {
      setAnswers((a) => a.map((x, k) => (k === i ? null : x)));
      if (!tutor) save(i, null, flagged[i]!);
    }
  };
  // Press and hold on a touch screen crosses an option out; the tap that follows the hold must not pick it.
  const hold = useRef<{ t: ReturnType<typeof setTimeout> | null; fired: boolean }>({ t: null, fired: false });
  const holdStart = (o: number, e: React.PointerEvent) => {
    if (e.pointerType === "mouse") return;
    hold.current.fired = false;
    hold.current.t = setTimeout(() => { hold.current.fired = true; strike(o); navigator.vibrate?.(12); }, HOLD_MS);
  };
  const holdEnd = () => { if (hold.current.t) clearTimeout(hold.current.t); hold.current.t = null; };

  const choose = (o: number) => {
    if (reveal || busy) return;
    if (hold.current.fired) { hold.current.fired = false; return; }
    if (out.includes(o)) setStruck((m) => ({ ...m, [i]: out.filter((x) => x !== o) }));
    const next = chosen === o && !tutor ? null : o;
    setAnswers((a) => a.map((x, k) => (k === i ? next : x)));
    if (!tutor) save(i, next, flagged[i]!);
  };
  const toggleFlag = () => {
    const f = !flagged[i];
    setFlagged((x) => x.map((v, k) => (k === i ? f : v)));
    // After the answer is shown only the flag changes; the answer itself is locked.
    save(i, answers[i] ?? null, f, !!reveal);
  };
  /* Tutor sets: the result of the question on screen is fetched while the student reads it, so Submit shows it
     without waiting on the network. Held in memory only, and never asked for in a timed test or a mock. */
  const peeks = useRef(new Map<number, { reveal: Question; stats: Stats | null }>());
  const revealed = !!reveals[i];
  useEffect(() => {
    if (!tutor) return;
    // Once this question's result is showing, the next one's is fetched while the explanation is read, so answering
    // straight after "Next" is just as quick.
    const k = revealed ? i + 1 : i;
    if (k >= items.length || reveals[k] || peeks.current.has(k)) return;
    // A short pause, so paging quickly through questions asks for nothing.
    const t = setTimeout(() => { peekAnswer(attempt.id, items[k]!.idx).then((r) => { peeks.current.set(k, r); }, () => {}); }, 250);
    return () => clearTimeout(t);
  }, [i, tutor, revealed, attempt.id, items]); // eslint-disable-line react-hooks/exhaustive-deps

  // This tab's copy of the test follows the answers, so a reload while offline shows them (lib/open-copy.ts).
  useEffect(() => {
    updateOpen(attempt.id, (x, k) => ({ ...x, answer: answers[k] ?? null, flagged: !!flagged[k], reveal: reveals[k] ?? null, checked: x.checked || !!reveals[k] }));
  }, [answers, flagged, reveals, attempt.id]);

  /* Answers whose result showed while offline, saved when the browser says the connection is back. */
  const offlineLocks = useRef(new Map<number, { answer: number; secs: number }>());
  useEffect(() => {
    const back = () => { const w = [...offlineLocks.current]; offlineLocks.current.clear(); for (const [k, x] of w) lock(k, x.answer, x.secs); };
    window.addEventListener("online", back);
    return () => window.removeEventListener("online", back);
  }); // eslint-disable-line react-hooks/exhaustive-deps

  /* Locks an answer in after its result is already showing. A dropped connection is tried again; if it still can't
     be saved the result is taken back, so what's on screen always matches what the server has. */
  const lock = (k: number, answer: number, secs: number) => {
    pending.current++;
    const run = async () => {
      for (let tries = 0; ; tries++) {
        try {
          await lockAnswer(attempt.id, items[k]!.idx, answer, secs);
          setProblem("");
          return;
        } catch (e) {
          if (e instanceof ApiError && (e.code === "time_up" || e.code === "finished")) {
            if (!leaving.current) { leaving.current = true; leave(`/review?id=${encodeURIComponent(attempt.id)}`, true); }
            return;
          }
          if (e instanceof ApiError && (e.status === 0 || e.status >= 500) && tries < 3) { await new Promise((r) => setTimeout(r, 1200 * (tries + 1))); continue; }
          // Still offline: the result stays on screen and the answer is saved as soon as the connection is back.
          if (e instanceof ApiError && e.status === 0) {
            offlineLocks.current.set(k, { answer, secs });
            setProblem("You're offline. Your answers are kept and saved when you're back online.");
            return;
          }
          setReveals((x) => x.map((v, j) => (j === k ? null : v)));
          setProblem(`Your answer to question ${k + 1} didn't save. ${friendlyError(e)}`);
          return;
        }
      }
    };
    const p = run().finally(() => { pending.current--; locks.current.delete(p); });
    locks.current.add(p);
  };

  lockPicksRef.current = async () => {
    if (!tutor) return;
    const open = answers.map((a, k) => ({ a, k })).filter((x) => x.a !== null && !reveals[x.k]);
    await Promise.all(open.map(({ a, k }) => lockAnswer(attempt.id, items[k]!.idx, a!, Math.max(1, Math.round(spent.current[k] ?? 0)))
      .catch((e) => { if (!(e instanceof ApiError && (e.code === "time_up" || e.code === "finished" || e.code === "locked"))) throw e; })));
  };

  const check = async () => {
    if (chosen === null || reveal) return;
    const ahead = peeks.current.get(i);
    if (ahead) {
      const k = i, secs = tally(i, true);
      setReveals((x) => x.map((v, j) => (j === k ? ahead.reveal : v)));
      setStats((x) => x.map((v, j) => (j === k ? ahead.stats : v)));
      setTimes((t) => t.map((v, j) => (j === k ? secs : v)));
      lock(k, chosen, secs);
      return;
    }
    setBusy(true);
    try {
      const secs = tally(i, true);
      const r = await checkAnswer(attempt.id, item.idx, chosen, secs);
      setAnswers((a) => a.map((x, k) => (k === i ? r.answer : x)));
      setReveals((x) => x.map((v, k) => (k === i ? r.reveal : v)));
      setStats((x) => x.map((v, k) => (k === i ? r.stats : v)));
      setTimes((t) => t.map((v, k) => (k === i ? secs : v)));
      setProblem("");
    } catch (e) {
      setProblem(friendlyError(e));
    }
    setBusy(false);
  };
  // Where Next goes: the next question, or in a one-way mock the next one not left behind, then each skipped one once.
  const ahead = (): number | null => {
    if (!oneWay) return i < n - 1 ? i + 1 : null;
    if (i + 1 < n && !behind.has(i + 1)) return i + 1;
    const back = items.findIndex((_, k) => k !== i && behind.has(k) && answers[k] === null && !returned.has(k));
    return back >= 0 ? back : null;
  };
  const go = (k: number) => {
    if (oneWay) {
      if (k !== ahead()) return;
      const nb = new Set(behind).add(i);
      const nr = new Set(returned);
      if (behind.has(k)) nr.add(k);
      setBehind(nb);
      setReturned(nr);
      // Shut for good: everything left behind that is answered or has had its one return, except where we're going.
      const closed = [...nb].filter((x) => x !== k && (answers[x] !== null || nr.has(x)));
      savePosition(attempt.id, { behind: [...nb], returned: [...nr], closed }).catch(() => {});
    }
    tally(i, !reveals[i]);
    setI(Math.max(0, Math.min(n - 1, k)));
    setSheet(false);
    window.scrollTo({ top: 0 });
  };
  const toggleMark = () => {
    const on = !marks.has(q.id);
    setMarks((m) => { const c = new Set(m); if (on) c.add(q.id); else c.delete(q.id); return c; });
    setBookmark(q.id, on).catch((e) => setProblem(friendlyError(e)));
  };

  const canSubmit = tutor && !reveal && chosen !== null;
  const nextUp = ahead();
  const last = nextUp === null;
  /* One-way mock: the skipped questions still to come back, and where the student is among the ones coming back. */
  const pendingBack = oneWay ? items.map((_, k) => k).filter((k) => k !== i && behind.has(k) && answers[k] === null && !returned.has(k)) : [];
  const returning = oneWay && behind.has(i);
  const skippedAll = returning ? [...new Set([...returned, ...pendingBack, i])].sort((a, b) => a - b) : [];
  // The first time a question is passed unanswered in a one-way mock, a line says what happens to it.
  const warnedKey = `oneway-skip-ok:${attempt.id}`;
  const warned = useRef(false);
  useEffect(() => { try { warned.current = !!sessionStorage.getItem(warnedKey); } catch {} }, [warnedKey]);
  // Questions that will come back once the last new one is left: those skipped so far, and this one if it is blank.
  const comingBack = pendingBack.length + (!returning && answers[i] === null ? 1 : 0);
  /* Next. In a one-way mock it may first ask (step 0: passing a question unanswered the first time; step 1: leaving
     the last new question for the skipped ones). */
  const forward = (step = 0) => {
    // Practice: Next on an answer that was picked but not submitted shows its result first, so it is never lost.
    if (canSubmit) {
      // Offline with no result already fetched: the pick stays on this question, to submit once back online, and
      // the student can carry on instead of being stuck.
      if (!busy && !navigator.onLine && !peeks.current.has(i)) setProblem("You're offline. Your pick is kept here; submit it when you're back online.");
      else { if (!busy) { checkedAt.current = Date.now(); check(); } return; }
    }
    if (nextUp === null) return;
    if (oneWay && step < 1 && !returning && answers[i] === null && !warned.current) { setDialog("skip"); return; }
    if (step === 1) { warned.current = true; try { sessionStorage.setItem(warnedKey, "1"); } catch {} }
    if (oneWay && step < 2 && !returning && behind.has(nextUp)) { setDialog("returning"); return; }
    setDialog(null);
    go(nextUp);
  };
  // A practice set ends at once only when every question has been checked; otherwise it asks first, like a timed test.
  const picked = tutor ? items.filter((_, k) => reveals[k] || answers[k] !== null).length : answered;
  const finish = () => (tutor && answered === n ? submit() : setDialog("submit"));

  // Keyboard: A–E or 1–5 to answer, Enter to submit then move on, arrows to move.
  useEffect(() => {
    const key = (e: KeyboardEvent) => {
      if (dialog || e.target instanceof HTMLInputElement || e.target instanceof HTMLTextAreaElement || e.metaKey || e.ctrlKey || e.altKey) return;
      const k = e.key.toLowerCase();
      const o = "abcde".indexOf(k) >= 0 ? "abcde".indexOf(k) : "12345".indexOf(k);
      if (o >= 0 && o < q.options.length) choose(o);
      else if (e.key === "Enter") {
        // Enter submits and then moves on, even with an option still focused from a click. Other focused controls keep their own Enter.
        const t = e.target as HTMLElement;
        if (sheet || (t.closest("button, a") && !t.closest(".opt, .pnext, .qsubmit"))) return;
        e.preventDefault();
        if (busy) return;
        if (canSubmit) check();
        else if (nextUp !== null) forward();
        else if (!tutor || reveal) finish();
      }
      else if (e.key === "ArrowRight" && nextUp !== null) forward();
      else if (e.key === "ArrowLeft" && !oneWay) go(i - 1);
      else if (e.key === "Escape") setSheet(false);
    };
    window.addEventListener("keydown", key);
    return () => window.removeEventListener("keydown", key);
  });

  // The result opens under the options: bring it into view on a small screen once the answer is submitted.
  const resultRef = useRef<HTMLDivElement>(null);
  // Only right after Submit: going back to a question already answered starts at its stem, like any other.
  const shown = useRef<{ i: number; r: Question | null }>({ i, r: reveal });
  useEffect(() => {
    if (reveal && shown.current.i === i && shown.current.r !== reveal && resultRef.current) {
      const r = resultRef.current.getBoundingClientRect();
      if (r.top > window.innerHeight * 0.6) window.scrollBy({ top: r.top - window.innerHeight * 0.4, behavior: "smooth" });
    }
    shown.current = { i, r: reveal };
  }, [reveal, i]);

  // The Navigator takes keyboard focus when it opens (the question on screen), and gives it back when it closes.
  const palRef = useRef<HTMLElement>(null);
  const palBtn = useRef<HTMLButtonElement>(null);
  const palWas = useRef(false);
  useEffect(() => {
    if (sheet) palRef.current?.querySelector<HTMLElement>(".cell.now, .cell:not(:disabled)")?.focus({ preventScroll: true });
    else if (palWas.current && palRef.current?.contains(document.activeElement)) palBtn.current?.focus({ preventScroll: true });
    palWas.current = sheet;
  }, [sheet]);

  // The navigator runs in question order. A paper set out subject by subject gets a heading over each block; a mixed
  // set is one plain grid, so the numbers never jump about.
  const groups = useMemo(() => {
    const runs: { s: string; idx: number[] }[] = [];
    items.forEach((x, k) => {
      const last = runs[runs.length - 1];
      if (last && last.s === x.q.subject) last.idx.push(k); else runs.push({ s: x.q.subject, idx: [k] });
    });
    return runs.length === new Set(runs.map((r) => r.s)).size ? runs : [{ s: "", idx: items.map((_, k) => k) }];
  }, [items]);
  const low = left !== null && left < 5 * 60;

  // Laptops: the numbers stand in a rail down the left edge, with the question on screen always in view.
  const wide = useSyncExternalStore(watchLaptop, isLaptop, () => false);
  const railRef = useRef<HTMLDivElement>(null);
  useEffect(() => {
    const box = railRef.current;
    const cell = box?.querySelector<HTMLElement>(".cell.now");
    if (box && cell) box.scrollTop += cell.getBoundingClientRect().top - box.getBoundingClientRect().top - (box.clientHeight - cell.offsetHeight) / 2;
  }, [i, wide]);
  const cellState = (k: number) => {
    if (!tutor) return answers[k] !== null ? " done" : "";
    const r = reveals[k];
    return r ? (r.answer === answers[k] ? " ok" : " no") : "";
  };
  const cellWord = (k: number) => {
    if (!tutor) return answers[k] !== null ? ", answered" : "";
    const r = reveals[k];
    return r ? (r.answer === answers[k] ? ", correct" : ", wrong") : "";
  };
  const marked = marks.has(q.id);
  const skippedCell = (k: number) => oneWay && k !== i && behind.has(k) && answers[k] === null && !returned.has(k);

  const cell = (k: number) => (
    <button
      key={k}
      type="button"
      className={`cell${cellState(k)}${flagged[k] ? " flag" : ""}${k === i ? " now" : ""}${waiting.includes(k) ? " unsaved" : ""}${oneWay && k !== i ? " shut" : ""}${skippedCell(k) ? " skipped" : ""}${(attempt.negFirst ?? 0) > items[k]!.idx && !tutor ? " neg" : ""}`}
      aria-label={`Question ${k + 1}${cellWord(k)}${skippedCell(k) ? ", skipped, comes back at the end" : ""}${flagged[k] ? ", flagged" : ""}${waiting.includes(k) ? ", not saved yet" : ""}`}
      aria-current={k === i || undefined}
      disabled={oneWay && k !== i}
      onClick={(e) => { go(k); if (e.detail > 0) e.currentTarget.blur(); }}
    >{k + 1}</button>
  );
  const acts = (
    <span className="qacts">
      {!oneWay && <button type="button" className={`qact${flagged[i] ? " on" : ""}`} aria-pressed={flagged[i]} title="Flag this question to come back to it in this test" onClick={(e) => { toggleFlag(); if (e.detail > 0) e.currentTarget.blur(); }}>
        <svg width="16" height="16" viewBox="0 0 24 24" fill={flagged[i] ? "currentColor" : "none"} stroke="currentColor" strokeWidth="2.2" strokeLinejoin="round" aria-hidden="true"><path d="M5 21V4h11l-2 4 2 4H5" /></svg>
        <span>{flagged[i] ? "Flagged" : "Flag"}</span>
      </button>}
      <button type="button" className={`qact${marked ? " on" : ""}`} aria-pressed={marked} title={marked ? "Remove this bookmark" : "Bookmark this question to find it again under My mistakes"} onClick={(e) => { toggleMark(); if (e.detail > 0) e.currentTarget.blur(); }}>
        <svg width="16" height="16" viewBox="0 0 24 24" fill={marked ? "currentColor" : "none"} stroke="currentColor" strokeWidth="2.2" strokeLinejoin="round" aria-hidden="true"><path d="M6 3h12v18l-6-4-6 4z" /></svg>
        <span>{marked ? "Bookmarked" : "Bookmark"}</span>
      </button>
    </span>
  );
  // The counter is the page's heading on laptops, where the question has no "Question 4" line of its own.
  const Place = wide ? "h1" : "b";
  const place = returning
    ? <>Skipped {skippedAll.indexOf(i) + 1} <span className="muted">of {skippedAll.length}</span></>
    : <>{wide && "Question "}{i + 1} <span className="muted">of {n}</span></>;

  return (
    <div className={`player ${tutor ? "is-tutor" : "is-timed"} qsize-${size}${wide ? " is-rail" : ""}`}>
      <header className="ptop-wrap">
        <div className="ptop dwrap">
          <button type="button" className="pbtn" onClick={() => (picked || left !== null ? setDialog("exit") : leave("/dashboard"))}>
            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.6" strokeLinecap="round" aria-hidden="true"><path d="M18 6 6 18M6 6l12 12" /></svg>
            <span>Exit</span>
          </button>
          <div className="ptitle">
            <Place>{place}{!tutor && <span className={`psaved${waiting.length ? " wait" : ""}`} title={waiting.length ? "Waiting to save" : "All answers saved"} aria-label={waiting.length ? `${waiting.length} waiting to save` : "All answers saved"}>{waiting.length ? `${waiting.length} unsaved` : "✓"}</span>}</Place>
            <span className="muted hide-xs">{modeName} · {title}</span>
          </div>
          <div className="ptop-end">
            {left !== null && (
              <span className={`timer${low ? " low" : ""}`} role="timer" aria-label="Time left">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" aria-hidden="true"><circle cx="12" cy="13" r="8" /><path d="M12 9v4l2 2M9 2h6" /></svg>
                {clock(left)}
              </span>
            )}
            {/* Timed tests and mocks can be ended from any question, not only from the last one. On laptops every set can. */}
            {(!tutor || wide) && <button type="button" className="pbtn pend" disabled={busy} onClick={finish}><span>End test</span></button>}
            <button type="button" className="pbtn ptext" onClick={nextSize} aria-label={`Text size: ${sizeNames[size]}. Change`} title="Text size">
              <span aria-hidden="true">A<small>A</small></span>
            </button>
            <span className="hide-xs"><ThemeToggle /></span>
            {wide && acts}
          </div>
        </div>
        {!wide && <div className="pbar" role="progressbar" aria-label={tutor ? "Questions answered" : "Questions answered"} aria-valuemin={0} aria-valuemax={n} aria-valuenow={answered}><i style={{ width: `${(answered / n) * 100}%` }} /></div>}
      </header>

      <main className="pbody dwrap">
        {note && i === 0 && <p className="note-chip">{note}</p>}
        {problem && !dialog && <p className="note-bad" role="alert">{problem}</p>}
        {waiting.length > 0 && (
          <p className="note-bad" role="status">
            {waiting.length === 1 ? `Your answer to question ${waiting[0]! + 1} is waiting to save.` : `${waiting.length} answers are waiting to save (questions ${waiting.slice(0, 6).map((k) => k + 1).join(", ")}${waiting.length > 6 ? "…" : ""}).`}{" "}
            It stays picked here and is sent as soon as the connection is back.
          </p>
        )}
        <Protected user={user} soft={wide}>
          <article key={i} className="qpage" aria-labelledby="stem">
            {!wide && <div className="qhead">
              <h1 className="qno">Question {i + 1}</h1>
              {acts}
            </div>}
            {!tutor && (attempt.negFirst ?? 0) > item.idx && <p className="neg-note">Minus {NEG_MARK} if wrong</p>}
            {returning && <p className="neg-note">Skipped question, shown once more. After Next it closes.</p>}
            <div id="stem" className={`stem${q.stem.length > 220 ? " long" : ""}`} {...script(q.stem)}><StemText text={q.stem} /></div>
            <Figure svg={q.figure} />

            {reveal ? (
              <AnsweredOptions q={reveal} chosen={chosen} stats={stats[i]} />
            ) : (
              <ul className="opts" role="list">
                {q.options.map((o, k) => {
                  const state = k === chosen ? "on" : out.includes(k) ? "out" : "";
                  return (
                    <li key={k}>
                      <button type="button" className={`opt ${state}`} aria-pressed={k === chosen} onClick={() => choose(k)}
                        onContextMenu={(e) => { e.preventDefault(); if (!hold.current.fired && !hold.current.t) strike(k); }}
                        onPointerDown={(e) => holdStart(k, e)} onPointerUp={holdEnd} onPointerLeave={holdEnd} onPointerCancel={holdEnd}>
                        <span className="omark" />
                        <span className="oradio" aria-hidden="true" />
                        <span className="oletter">{letters[k]}.</span>
                        <span className="otext" {...script(o)}>{rich(o)}{state === "out" && <span className="sr"> (crossed out)</span>}</span>
                      </button>
                    </li>
                  );
                })}
              </ul>
            )}

            {tutor && !reveal && !wide && (
              <div className="qsubmit-row">
                <button type="button" className="dpill dark qsubmit" disabled={chosen === null || busy} onClick={check}>{busy ? "Checking…" : "Submit"}</button>
              </div>
            )}

            {reveal && (
              <div ref={resultRef} className="qresult">
                <ResultStrip q={reveal} chosen={chosen} stats={stats[i]} seconds={times[i]} />
                <Explanation q={reveal} chosen={chosen} split={wide} onReport={() => setDialog("report")} />
              </div>
            )}

            {!reveal && (
              <p className="qfoot">
                <span className="kbd-hint muted hide-sm">{q.options.length > 4 ? "A to E" : "A to D"} or 1 to {q.options.length} to pick · Enter to {tutor ? "submit" : "move on"} · arrows to move · right-click to cross out</span>
                <span className="kbd-hint muted show-sm">Hold an option to cross it out</span>
                <button type="button" className="link quiet" onClick={() => setDialog("report")}>Report a problem</button>
              </p>
            )}
          </article>
        </Protected>
      </main>

      {wide && (
        <nav className="rail" aria-label="Questions">
          <div ref={railRef} className="rail-list">
            {groups.map((g) => (
              <div key={g.s} className="rail-group">
                {groups.length > 1 && <span className="rail-s">{g.s}</span>}
                {g.idx.map(cell)}
              </div>
            ))}
          </div>
          {/* A long set doesn't fit in one column: this opens all the numbers at once, with what each colour means. */}
          {(n > RAIL_FITS || !tutor) && <button ref={palBtn} type="button" className="rail-all" onClick={() => setSheet(true)} aria-expanded={sheet}>{gridIcon}View all</button>}
        </nav>
      )}

      <aside ref={palRef} className={`palette dcard${sheet ? " open" : ""}`} aria-label="Navigator" aria-hidden={!sheet || undefined}>
        <div className="pal-h">
          <b>Navigator</b>
          <button type="button" className="link" onClick={() => setSheet(false)}>Close</button>
        </div>
        {/* The numbers scroll; the key and the End button stay in view at the foot of the sheet. */}
        <div className="pal-body">
        {groups.map((g) => (
          <div key={g.s} className="pal-group">
            {groups.length > 1 && <span className="pal-s">{g.s}</span>}
            <div className="pal-grid">
              {g.idx.map(cell)}
            </div>
          </div>
        ))}
        </div>
        <div className="pal-foot">
        {tutor ? (
          <ul className="legend">
            <li><i className="cell ok" />Correct</li>
            <li><i className="cell no" />Incorrect</li>
            <li><i className="cell" />Not answered</li>
            <li><i className="cell flag" />Flagged</li>
          </ul>
        ) : oneWay ? (
          <>
            <p className="pal-note muted">One way, as in the CPSP test: only the question on screen is open.</p>
            <ul className="legend">
              <li><i className="cell done" />Answered</li>
              <li><i className="cell" />Not answered</li>
              <li><i className="cell skipped" />Skipped, comes back once at the end</li>
            </ul>
          </>
        ) : (
          <ul className="legend">
            <li><i className="cell done" />Answered</li>
            {(attempt.negFirst ?? 0) > 0 && <li><i className="cell neg" />Minus {NEG_MARK} if wrong</li>}
            <li><i className="cell" />Not answered</li>
            <li><i className="cell flag" />Flagged</li>
          </ul>
        )}
        <button type="button" className="dpill dark" disabled={busy} onClick={() => { setSheet(false); finish(); }}>End test and see results</button>
        </div>
      </aside>
      {sheet && <button type="button" className="pscrim" aria-label="Close" onClick={() => setSheet(false)} />}

      <footer className="pfoot-wrap">
        <div className="pfoot dwrap">
          {oneWay ? (
            <span className="pnoback muted">No going back, as in the CPSP test</span>
          ) : (
            <button type="button" className="pnavb" disabled={i === 0} onClick={() => go(i - 1)}>
              <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M19 12H5M11 6l-6 6 6 6" /></svg>
              <span className="pnav-t">Previous</span>
            </button>
          )}
          {!wide && <button ref={palBtn} type="button" className="pnavb pall" onClick={() => setSheet(true)} aria-expanded={sheet}>
            {gridIcon}
            Navigator
          </button>}
          {wide && tutor && !reveal ? (
            <span className="pfoot-end">
              {!last && chosen === null && <button type="button" className="pnavb pskip" onClick={(e) => { forward(); if (e.detail > 0) e.currentTarget.blur(); }}>Skip</button>}
              <button type="button" className="pnavb pnext main qsubmit" disabled={chosen === null || busy} onClick={() => { checkedAt.current = Date.now(); check(); }}>{busy ? "Checking…" : "Submit"}</button>
            </span>
          ) : last ? (
            <button type="button" className="pnavb pnext main" disabled={busy} onClick={() => { if (Date.now() - checkedAt.current <= 400) return; if (canSubmit) forward(); else finish(); }}>{canSubmit ? "Submit" : "End test"}</button>
          ) : (
            <button type="button" className={`pnavb pnext${!tutor || reveal ? " main" : ""}`} onClick={() => { if (Date.now() - checkedAt.current > 400) forward(); }}>
              Next
              <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6" /></svg>
            </button>
          )}
        </div>
      </footer>

      {dialog === "submit" && (
        <Dialog title="End this test?" onClose={() => setDialog(null)}>
          <p className="muted">
            {oneWay ? (n - answered ? <><b>{n - answered} not answered</b>.</> : <>Every question answered.</>) : <>
              {n - picked ? <><b>{n - picked} not answered</b> and </> : null}
              <b>{flagged.filter(Boolean).length} flagged</b>.</>}{waiting.length ? <> <b>{waiting.length} waiting to save.</b></> : null}{(attempt.negFirst ?? 0) > 0 && !tutor ? <> Each wrong answer in Q1 to Q{attempt.negFirst} loses {NEG_MARK}.</> : null} {tutor ? "Only the questions you answered count in your result." : attempt.kind === "mock" ? "You can't come back to this test once it ends." : attempt.kind === "mini-mock" ? "This is your one mini mock: it can't be sat again once it ends." : "There's no negative marking, so an answer on every question can only help."}
          </p>
          {problem && <p className="note-bad" role="alert">{problem}</p>}
          <div className="dlg-actions">
            <button type="button" className="dpill light" onClick={() => setDialog(null)}>Keep going</button>
            <button type="button" className="dpill dark" disabled={busy} onClick={submit}>{busy ? "Ending…" : "End test"}</button>
          </div>
        </Dialog>
      )}
      {dialog === "exit" && (
        <Dialog title="Leave this test?" onClose={() => setDialog(null)}>
          <p className="muted">
            {left !== null
              ? <>The clock keeps running while you&apos;re away: <b>{span(left)} left</b>. {picked ? "Your answers so far are saved. " : ""}Continue from your home screen before it runs out.</>
              : "Your answers so far are saved. Pick up where you left off from your home screen."}
          </p>
          <div className="dlg-actions">
            <button type="button" className="dpill light" onClick={() => setDialog(null)}>Stay</button>
            <a className="dpill dark" href="/dashboard" onClick={() => { leaving.current = true; }}>Save and exit</a>
          </div>
        </Dialog>
      )}
      {dialog === "report" && <ReportDialog q={q} onClose={() => setDialog(null)} />}
      {dialog === "skip" && (
        <Dialog title="Leave this one unanswered?" onClose={() => setDialog(null)}>
          <p className="muted">A question you skip comes back once, after the last question. Everything you answer closes when you press Next.</p>
          <div className="dlg-actions">
            <button type="button" className="dpill light" onClick={() => setDialog(null)}>Stay</button>
            <button type="button" className="dpill dark" onClick={() => forward(1)}>Skip for now</button>
          </div>
        </Dialog>
      )}
      {dialog === "returning" && (
        <Dialog title={`${comingBack} skipped question${comingBack === 1 ? "" : "s"}`} onClose={() => setDialog(null)}>
          <p className="muted">That was the last new question. {comingBack === 1 ? "The one you skipped is" : "Each one you skipped is"} shown once more, then the test ends.</p>
          <div className="dlg-actions">
            <button type="button" className="dpill light" onClick={() => setDialog(null)}>Stay here</button>
            <button type="button" className="dpill dark" onClick={() => forward(2)}>Go to skipped</button>
          </div>
        </Dialog>
      )}
    </div>
  );
}

/* The number rail is for laptops: a wide window and a mouse or trackpad. Phones and tablets keep the bottom sheet. */
const LAPTOP = "(min-width: 1000px) and (pointer: fine)";
const isLaptop = () => window.matchMedia(LAPTOP).matches;
const watchLaptop = (changed: () => void) => {
  const m = window.matchMedia(LAPTOP);
  m.addEventListener("change", changed);
  return () => m.removeEventListener("change", changed);
};
// About as many numbers as one column shows without scrolling.
const RAIL_FITS = 10;
const gridIcon = <svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><rect x="4" y="4" width="6.5" height="6.5" rx="1.6" /><rect x="13.5" y="4" width="6.5" height="6.5" rx="1.6" /><rect x="4" y="13.5" width="6.5" height="6.5" rx="1.6" /><rect x="13.5" y="13.5" width="6.5" height="6.5" rx="1.6" /></svg>;

export function Dialog({ title, onClose, children }: { title: string; onClose: () => void; children: React.ReactNode }) {
  const box = useRef<HTMLDivElement>(null);
  useEffect(() => {
    const esc = (e: KeyboardEvent) => { if (e.key === "Escape") onClose(); };
    window.addEventListener("keydown", esc);
    return () => window.removeEventListener("keydown", esc);
  }, [onClose]);
  // Focus moves into the dialog (to its first button, which is always the safe one), stays there while it is open,
  // and goes back to the button that opened it when it closes.
  useEffect(() => {
    const before = document.activeElement as HTMLElement | null;
    const all = () => [...(box.current?.querySelectorAll<HTMLElement>("button, a[href], input, textarea, select") ?? [])].filter((x) => !x.hasAttribute("disabled"));
    (box.current?.querySelector<HTMLElement>(".dlg-actions button, .dlg-actions a, input, button") ?? box.current)?.focus();
    const trap = (e: KeyboardEvent) => {
      if (e.key !== "Tab") return;
      const f = all();
      if (!f.length) return;
      const first = f[0]!, last = f[f.length - 1]!;
      if (e.shiftKey && document.activeElement === first) { e.preventDefault(); last.focus(); }
      else if (!e.shiftKey && document.activeElement === last) { e.preventDefault(); first.focus(); }
      else if (!box.current?.contains(document.activeElement)) { e.preventDefault(); first.focus(); }
    };
    document.addEventListener("keydown", trap);
    return () => { document.removeEventListener("keydown", trap); before?.focus?.(); };
  }, []);
  return (
    <div className="dlg-scrim" onClick={(e) => { if (e.target === e.currentTarget) onClose(); }}>
      <div ref={box} tabIndex={-1} className="dlg dcard" role="dialog" aria-modal="true" aria-labelledby="dlg-h">
        <h2 id="dlg-h">{title}</h2>
        {children}
      </div>
    </div>
  );
}

const reasons = ["The answer key is wrong", "More than one answer is correct", "The explanation is wrong or unclear", "Typo or formatting problem", "Something else"];

/* Report a question: goes to the reviewers' queue in the admin tool. Three open reports hide a question until it's checked. */
export function ReportDialog({ q, onClose }: { q: Pick<Question, "id" | "subject" | "topic">; onClose: () => void }) {
  const [reason, setReason] = useState("");
  const [details, setDetails] = useState("");
  const [sent, setSent] = useState(false);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");
  const send = async (e: React.FormEvent) => {
    e.preventDefault();
    setBusy(true); setError("");
    try {
      await reportQuestion(q.id, reason, details.trim());
      setSent(true);
    } catch (err) {
      setError(friendlyError(err));
    }
    setBusy(false);
  };
  return (
    <Dialog title={sent ? "Thanks, we'll check it" : "Report a problem"} onClose={onClose}>
      {sent ? (
        <>
          <p className="muted">We check every report. If the question changes, your stats are corrected.</p>
          <div className="dlg-actions"><button type="button" className="dpill dark" onClick={onClose}>Done</button></div>
        </>
      ) : (
        <form onSubmit={send}>
          <p className="muted small">{q.subject} · {q.topic}</p>
          <fieldset className="radios">
            <legend className="sr">What&apos;s wrong?</legend>
            {reasons.map((r) => (
              <label key={r}><input type="radio" name="reason" value={r} checked={reason === r} onChange={() => setReason(r)} />{r}</label>
            ))}
          </fieldset>
          <label className="fld"><span>Details (optional)</span><textarea rows={3} placeholder="For example: the textbook says…" value={details} onChange={(e) => setDetails(e.target.value)} maxLength={2000} /></label>
          {error && <p className="note-bad" role="alert">{error}</p>}
          <div className="dlg-actions">
            <button type="button" className="dpill light" onClick={onClose}>Cancel</button>
            <button className="dpill dark" disabled={!reason || busy}>{busy ? "Sending…" : "Send report"}</button>
          </div>
        </form>
      )}
    </Dialog>
  );
}
