"use client";

import { type MouseEvent, useEffect, useLayoutEffect, useMemo, useRef, useState } from "react";
import { seen } from "@/lib/cache";
import AppShell, { PageHead } from "@/components/app/AppShell";
import Icon from "@/components/app/Icon";
import { type Bank, toneOf } from "@/lib/banks";
import { bankArea } from "@/lib/exams";
import { myBank, myBanks, myFirstBank, useMyBanks } from "@/lib/my-banks";
import { ExamMark, SubjectMark } from "@/components/Marks";
import { band, judged, pct } from "@/lib/format";
import { type Catalog, type ChapterPool, type Filter, type Pool, doneCount, filters, getPool, openCount, poolMatch, sumPools, testHref, totalCount, warmCatalog, warmPools, watchCatalog, watchPools } from "@/lib/study";

const counts = [10, 25, 50, 100];
const filterNames: Record<Filter, string> = { unused: "Unused", incorrect: "Incorrect", marked: "Bookmarked", omitted: "Omitted", correct: "Correct" };
const nf = (n: number) => n.toLocaleString("en-GB");

export default function PracticeScreen() {
  return <AppShell active="/practice">{() => <Practice />}</AppShell>;
}

const BANK_KEY = "practice-bank";

/* /practice opens Create a test on the bank used last (MDCAT the first time); /practice?bank=fsc1 on that bank. The
   bank tabs on the page switch between them in place: the address changes, the page does not load again. Older links
   that name a subject (?subject=Biology&chapter=Enzymes from the dashboard) open the MDCAT bank with it ticked. */
function Practice() {
  const [bank, setBank] = useState<Bank | undefined>(undefined);
  // Before the first paint, so the page opens on its bank with no placeholder in between.
  useLayoutEffect(() => {
    const p = new URLSearchParams(window.location.search);
    let last: string | null = null;
    try { last = localStorage.getItem(BANK_KEY); } catch {}
    // Only ever one of the student's own banks (lib/my-banks.ts).
    const picked = myBank(p.get("bank"));
    const b = picked ?? (p.get("subject") || p.get("mode") ? undefined : myBank(last)) ?? myFirstBank();
    if (picked) { try { localStorage.setItem(BANK_KEY, picked.id); } catch {} }
    setBank(b);
  }, []);
  // The other banks' numbers, fetched once in a quiet moment where this browser has never seen them, so the first
  // switch to each has them too. After that the copy kept from the last visit is shown and refreshed on the switch.
  useEffect(() => {
    if (!bank) return;
    const t = window.setTimeout(() => { for (const b of myBanks()) if (b.id !== bank.id) warmBank(b.id, true); }, 400);
    return () => window.clearTimeout(t);
  }, [bank]);
  function pick(b: Bank) {
    try { localStorage.setItem(BANK_KEY, b.id); } catch {}
    window.history.replaceState(window.history.state, "", `/practice?bank=${b.id}`);
    setBank(b);
  }
  if (bank === undefined) return <div className="dgrid" aria-busy="true"><div className="sk" style={{ height: 320 }} /></div>;
  return <BankPractice bank={bank} onBank={pick} />;
}

function warmBank(id: string, onlyNew = false) {
  if (!onlyNew || seen(`catalog:${id}`, true) === undefined) warmCatalog(id);
  if (!onlyNew || seen(`pools:${id}`, true) === undefined) warmPools(id);
}

/* The student's banks as big buttons. The phone home screen uses the same ones. */
export function BankButtons() {
  const banks = useMyBanks();
  return (
    <ul className="bank-grid">
      {banks.map((b) => (
        <li key={b.id}>
          <a className={`bank-btn bank-${b.id}`} href={`/practice?bank=${b.id}`}>
            <span className="bank-mark" aria-hidden="true"><ExamMark id={b.id} size={26} /></span>
            <span className="bank-txt"><b>{b.name}</b><span>{b.blurb}</span></span>
            <span className="bank-go" aria-hidden="true"><Icon name="chevron" size={18} /></span>
          </a>
        </li>
      ))}
    </ul>
  );
}

/* What's ticked: some whole subjects (books), or some chapters of one subject. Nothing ticked means the whole bank. */
type Sel = { kind: "subjects"; set: Set<string> } | { kind: "chapters"; subject: string; set: Set<string> };

function BankPractice({ bank, onBank }: { bank: Bank; onBank: (b: Bank) => void }) {
  const banks = useMyBanks();
  const [sel, setSel] = useState<Sel>({ kind: "subjects", set: new Set() });
  const [open, setOpen] = useState<Set<string>>(() => new Set());
  const [tutor, setTutor] = useState(true);
  const [timed, setTimed] = useState(false);
  const [count, setCount] = useState(25);
  // Unused is ticked to start with, so a new test serves questions the student has not seen yet.
  const [picked, setPicked] = useState<Filter[]>(["unused"]);
  const [pools, setPools] = useState<ChapterPool[] | null>(null);
  const [topicPool, setTopicPool] = useState<Pool | null>(null);
  const [topic, setTopic] = useState<string | null>(null);
  const [catalog, setCatalog] = useState<Catalog | null>(null);
  const isBook = bank.id === "fsc1" || bank.id === "fsc2";
  const noun = isBook ? "book" : "subject";
  // The tab of the bank on screen is always in view, even in a long row of banks (the owner has twelve).
  const tabsRef = useRef<HTMLElement>(null);
  useLayoutEffect(() => {
    const nav = tabsRef.current;
    const t = nav?.querySelector<HTMLElement>('[aria-current="page"]');
    if (!nav || !t || nav.scrollWidth <= nav.clientWidth) return;
    const a = nav.getBoundingClientRect(), r = t.getBoundingClientRect();
    if (r.left < a.left || r.right > a.right) nav.scrollLeft += r.left - a.left - (a.width - r.width) / 2;
  }, [bank.id, banks.length]);

  // Before the paint: a switch of bank draws the new bank with its own numbers in the same frame (the copy kept from
  // the last look; the fresh one follows), never the old bank's numbers or a blank in between.
  const first = useRef(true);
  useLayoutEffect(() => {
    let live = true;
    if (!first.current) { setSel({ kind: "subjects", set: new Set() }); setOpen(new Set()); setTopic(null); setCatalog(null); setPools(null); }
    first.current = false;
    watchCatalog(bank.id, (c) => { if (live) setCatalog(c); });
    watchPools(bank.id, (c) => { if (live) setPools(c); });
    const p = new URLSearchParams(window.location.search);
    const s = p.get("subject");
    const c = p.get("chapter");
    if (s && bank.subjects.some((x) => x.name === s)) {
      if (c) { setSel({ kind: "chapters", subject: s, set: new Set([c]) }); setOpen(new Set([s])); }
      else setSel({ kind: "subjects", set: new Set([s]) });
    }
    if (p.get("mode") === "timed") { setTutor(false); setTimed(true); }
    const t = p.get("topic");
    if (t) setTopic(t);
    // A weak topic or chapter is weak because it has been worked through, so its link opens on every question, not
    // only unused ones (which would often be none).
    if (t || p.get("all") === "1") setPicked([]);
    return () => { live = false; };
  }, [bank]);

  function tab(e: MouseEvent, b: Bank) {
    if (e.metaKey || e.ctrlKey || e.shiftKey || e.altKey || e.button !== 0) return;
    e.preventDefault();
    if (b.id !== bank.id) onBank(b);
  }

  const subjectNames = bank.subjects.map((s) => s.name);
  const chosenSubjects = sel.kind === "subjects" ? [...sel.set] : [sel.subject];
  const chosenChapters = sel.kind === "chapters" ? [...sel.set] : [];
  const pool = useMemo(() => openCount(catalog, chosenSubjects, chosenChapters), [catalog, sel]); // eslint-disable-line react-hooks/exhaustive-deps
  const locked = totalCount(catalog, chosenSubjects, chosenChapters) - pool;
  // For a free account: the whole free set in this bank and how much of it is already answered.
  const freeAll = catalog?.chapters.reduce((n, c) => n + c.open, 0) ?? 0;
  const freeDone = Math.min(freeAll, catalog?.chapters.reduce((n, c) => n + c.answered, 0) ?? 0);
  const freeRight = catalog?.chapters.reduce((n, c) => n + c.correct, 0) ?? 0;
  const qs = (k: number) => `${nf(k)} question${k === 1 ? "" : "s"}`;

  function toggleSubject(s: string) {
    setTopic(null);
    setSel((cur) => {
      const set = cur.kind === "subjects" ? new Set(cur.set) : new Set<string>();
      if (set.has(s)) set.delete(s); else set.add(s);
      return { kind: "subjects", set };
    });
  }
  function toggleChapter(s: string, c: string) {
    setTopic(null);
    setSel((cur) => {
      const set = cur.kind === "chapters" && cur.subject === s ? new Set(cur.set) : new Set<string>();
      if (set.has(c)) set.delete(c); else set.add(c);
      const all = bank.subjects.find((x) => x.name === s)!.chapters;
      // Every chapter ticked is the same as the whole book; none ticked is nothing.
      if (set.size === all.length) return { kind: "subjects", set: new Set([s]) };
      if (!set.size) return { kind: "subjects", set: new Set() };
      return { kind: "chapters", subject: s, set };
    });
  }
  const toggleOpen = (s: string) => setOpen((o) => { const n = new Set(o); if (n.has(s)) n.delete(s); else n.add(s); return n; });

  const scope = sel.kind === "chapters" ? { subject: sel.subject, chapters: [...sel.set] }
    : sel.set.size === 1 ? { subject: [...sel.set][0] }
    : sel.set.size > 1 ? { subjects: subjectNames.filter((s) => sel.set.has(s)) } : {};
  const scopeKey = JSON.stringify([bank.id, scope, topic]);

  // Where this student stands on the picked questions: the counts beside each filter. Every chapter's counts are
  // already here, so ticking a box adds them up on the spot; only a single topic (from a weak-topic link) is asked for.
  useEffect(() => {
    if (!topic) return;
    let live = true;
    setTopicPool(null);
    getPool({ bank: bank.id, topic, ...scope }).then((r) => { if (live) setTopicPool(r); }, () => {});
    return () => { live = false; };
  }, [scopeKey]); // eslint-disable-line react-hooks/exhaustive-deps
  const mine = useMemo(() => (topic ? topicPool : pools ? sumPools(pools, chosenSubjects, chosenChapters) : null), [topic, topicPool, pools, sel]); // eslint-disable-line react-hooks/exhaustive-deps

  const match = mine ? poolMatch(mine, picked) : pool;
  const start = Math.min(count, match);
  const href = testHref({ kind: "practice", tutor, timed, bank: bank.id, count, filters: picked, topic: topic ?? undefined, ...scope });
  const toggleFilter = (f: Filter) => setPicked((cur) => (cur.includes(f) ? cur.filter((x) => x !== f) : [...cur, f]));

  const summary = sel.kind === "chapters"
    ? `${sel.subject} · ${sel.set.size === 1 ? [...sel.set][0] : `${sel.set.size} chapters`}`
    : sel.set.size === 0 ? `All ${noun}s`
    : sel.set.size <= 2 ? subjectNames.filter((s) => sel.set.has(s)).join(" + ")
    : `${sel.set.size} ${noun}s`;
  const modeLine = tutor
    ? `Answer and explanation after each question${timed ? ", on the clock" : ""}.`
    : `Answers and explanations at the end${timed ? ", on the clock" : ", no clock"}.`;

  return (
    <div className="dgrid setup-page">
      <PageHead title="Create a test" sub={banks.length > 1 ? bank.name : undefined} />
      {catalog && !catalog.paid && freeAll > 0 && freeDone >= freeAll && (
        <section className="dcard panel freeout" aria-labelledby="freeout-h">
          <h2 id="freeout-h">You&apos;ve finished your free questions</h2>
          <p className="muted">
            {freeRight} of {nf(freeAll)} right so far ({pct(freeRight, freeAll)}%). A paid plan opens every question in this bank, every full mock{bankArea(bank.id) === "doctors" ? "" : " and every past paper"}.
          </p>
          <div className="hello-ctas">
            <a className="dpill dark" href="/pricing">See plans</a>
            <button type="button" className="dpill light" onClick={() => setPicked([])}>Redo free questions</button>
          </div>
        </section>
      )}

      <nav ref={tabsRef} className={`ptabs${banks.length > 5 ? " many" : ""}`} aria-label="Question bank">
        {banks.map((b) => (
          <a key={b.id} className="tab" href={`/practice?bank=${b.id}`} aria-current={b.id === bank.id ? "page" : undefined}
            onClick={(e) => tab(e, b)} onPointerEnter={() => b.id !== bank.id && warmBank(b.id)} onTouchStart={() => b.id !== bank.id && warmBank(b.id)}><ExamMark id={b.id} size={16} /><span className="tab-full">{b.name}</span><span className="tab-short" aria-hidden="true">{b.short}</span></a>
        ))}
      </nav>

      <div className="setup-grid">
      <div className="dcard setup su-a">
        <section className="setup-sec" aria-labelledby="mode-h">
          <h2 id="mode-h">Test mode</h2>
          <div className="switches">
            <Switch label="Tutor" on={tutor} onChange={setTutor} />
            <Switch label="Timed" on={timed} onChange={setTimed} />
          </div>
          <p className="muted small">{modeLine}{timed ? " One minute a question." : ""}</p>
        </section>

        <section className="setup-sec" aria-labelledby="q-h">
          <div className="setup-h">
            <h2 id="q-h">Questions</h2>
            {picked.length > 0 ? <button type="button" className="link" onClick={() => setPicked([])}>All questions</button> : <span className="muted small">All questions</span>}
          </div>
          <ul className="fchecks">
            {filters.map((f) => (
              <li key={f}>
                <label>
                  <input type="checkbox" checked={picked.includes(f)} onChange={() => toggleFilter(f)} />
                  <span>{filterNames[f]}</span>
                  <span className="fcount">{mine ? nf(mine[f]) : "…"}</span>
                </label>
              </li>
            ))}
          </ul>
        </section>

      </div>

      <div className="dcard setup su-b">
        <section className="setup-sec" aria-labelledby="ch-h">
          <div className="setup-h">
            <h2 id="ch-h">{isBook ? "Books" : "Subjects"}</h2>
            {(sel.kind === "chapters" || sel.set.size > 0) && <button type="button" className="link" onClick={() => setSel({ kind: "subjects", set: new Set() })}>Clear</button>}
            {sel.kind === "subjects" && sel.set.size === 0 && !topic && <span className="muted small">{isBook ? "All chapters" : "All subjects"}</span>}
          </div>
          {topic && (
            <p className="note-chip">Topic: <b>{topic}</b> <button type="button" className="link" onClick={() => setTopic(null)}>Remove</button></p>
          )}
          <ul className="booklist">
            {bank.subjects.map((s) => {
              const tone = toneOf(s.name);
              const checked = sel.kind === "subjects" && sel.set.has(s.name);
              const partial = sel.kind === "chapters" && sel.subject === s.name;
              const expanded = open.has(s.name);
              const d = doneCount(catalog, s.name);
              const n = openCount(catalog, s.name);
              return (
                <li key={s.name} className={expanded ? "open" : ""}>
                  <div className="book-row">
                    <label>
                      <input type="checkbox" checked={checked} ref={(el) => { if (el) el.indeterminate = partial; }} onChange={() => toggleSubject(s.name)} />
                      <span className="row-ic" style={{ background: tone.tone, color: tone.solid }}><SubjectMark subject={s.name} /></span>
                      <span className="book-name">
                        <b>{s.name}</b>
                        <span className="muted">{s.chapters.length} chapters{partial ? ` · ${sel.set.size} picked` : ""}</span>
                      </span>
                      <Score ready={!!catalog} n={n} total={totalCount(catalog, s.name)} answered={d.answered} correct={d.correct} />
                    </label>
                    <button type="button" className="icon-btn book-open" aria-expanded={expanded} aria-label={`${expanded ? "Hide" : "Show"} ${s.name} chapters`} onClick={() => toggleOpen(s.name)}>
                      <Icon name="chevron" size={18} />
                    </button>
                  </div>
                  {expanded && (
                    <ul className="picklist chapter-list">
                      {s.chapters.map((c, i) => {
                        const cd = doneCount(catalog, s.name, [c]);
                        return (
                          <li key={c}>
                            <label>
                              <input type="checkbox" checked={checked || (partial && sel.set.has(c))} onChange={() => toggleChapter(s.name, c)} />
                              <span className="pk-name">{isBook && <span className="muted pk-no">{i + 1}.</span>}{c}</span>
                              <Score ready={!!catalog} n={openCount(catalog, s.name, [c])} total={totalCount(catalog, s.name, [c])} answered={cd.answered} correct={cd.correct} />
                            </label>
                          </li>
                        );
                      })}
                    </ul>
                  )}
                </li>
              );
            })}
          </ul>
        </section>

      </div>

      <div className="dcard setup su-c">
        <section className="setup-sec" aria-labelledby="n-h">
          <h2 id="n-h">Number of questions</h2>
          <div className="chips big">
            {counts.map((c) => <button key={c} type="button" className="chip" aria-pressed={count === c} onClick={() => setCount(c)}>{c}</button>)}
          </div>
          {catalog && !catalog.paid && locked > 0 && (freeAll > 0
            ? <p className="muted small">Free plan: {nf(pool)} of {qs(pool + locked)} here are open to you, and you have answered {nf(freeDone)} of your {nf(freeAll)} free questions. <a className="link" href="/pricing">A paid plan opens them all.</a></p>
            : <p className="muted small">Free questions for this exam are coming. <a className="link" href="/pricing">A paid plan opens the whole bank.</a></p>)}
        </section>

      <div className="setup-go">
        <span className="setup-go-txt">
          <b>{!catalog ? "…" : match ? (start < match ? `${start} of ${qs(match)}` : qs(match)) : pool ? "None match" : locked ? "With a paid plan" : "Not open yet"}</b>
          <span className="muted">{summary}</span>
        </span>
        {!catalog ? <button type="button" className="dpill dark" disabled>Loading…</button>
          : match ? <a className="dpill dark" href={href}><span className="hide-m">Start {qs(start)}</span><span className="show-m">Start</span></a>
          : pool && !catalog.paid && freeDone >= freeAll ? <a className="dpill dark" href="/pricing">See plans</a>
          : pool ? <button type="button" className="dpill dark" onClick={() => setPicked([])}>Use all questions</button>
          : locked ? <a className="dpill dark" href="/pricing">Upgrade</a>
          : <button type="button" className="dpill dark" disabled>Coming soon</button>}
      </div>
      </div>
      </div>
    </div>
  );
}

function Switch({ label, on, onChange }: { label: string; on: boolean; onChange: (v: boolean) => void }) {
  return (
    <button type="button" role="switch" aria-checked={on} className="sw" onClick={() => onChange(!on)}>
      <span>{label}</span><i aria-hidden="true" />
    </button>
  );
}

/* A subject's or chapter's progress chip: accuracy once practiced, otherwise whether questions are there yet. */
function Score({ ready, n, total, answered, correct }: { ready: boolean; n: number; total: number; answered: number; correct: number }) {
  if (!ready) return <span className="acc none" aria-hidden="true">…</span>;
  if (!n) return <span className="acc none">{total ? "With a paid plan" : "Coming soon"}</span>;
  if (!answered) return <span className="acc none">Not started</span>;
  const p = pct(correct, answered);
  if (!judged(answered)) return <span className="acc none" title={`${answered} answered so far`}>{p}%</span>;
  return <span className={`acc ${band(p).cls}`} title={`${band(p).word} · ${answered} answered`}>{p}%</span>;
}
