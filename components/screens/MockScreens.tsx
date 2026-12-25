"use client";

import { useEffect, useState } from "react";
import AppShell, { PageHead } from "@/components/app/AppShell";
import Empty from "@/components/app/Empty";
import type { TestResult } from "@/lib/dashboard-data";
import { band, day, dayTime, kindNames, mins, pct, span } from "@/lib/format";
import { friendlyError } from "@/lib/auth";
import { useMyBanks } from "@/lib/my-banks";
import { hoursText, paperMinutes, type MockFormat, type MockFormatId, mockFormat, mockFormats, NEG_MARK, provincialPapers } from "@/lib/site";
import { type Catalog, type OpenTest, finishTest, getOpenTests, testHref, watchCatalog, watchHistory } from "@/lib/study";
import type { AccountUser } from "@/lib/user";

/* Every finished test, newest first. */
function useRecent() {
  const [recent, setRecent] = useState<TestResult[] | null>(null);
  useEffect(() => { watchHistory(setRecent).catch(() => setRecent([])); }, []);
  return recent;
}

function useCatalog(bank: MockFormatId = "mdcat") {
  const [catalog, setCatalog] = useState<Catalog | null>(null);
  useEffect(() => {
    let live = true;
    watchCatalog(bank, (c) => { if (live) setCatalog(c); });
    return () => { live = false; };
  }, [bank]);
  return catalog;
}

/* The timed test whose clock is running now, if there is one. Only one can be open at a time. */
function useRunning() {
  const [running, setRunning] = useState<OpenTest | null>(null);
  useEffect(() => { getOpenTests().then((o) => setRunning(o.find((t) => t.mode !== "tutor" && (t.left ?? 0) > 0) ?? null), () => {}); }, []);
  return running;
}
const testLink = (t: OpenTest) => `/test?id=${encodeURIComponent(t.id)}`;

function RunningTest({ test }: { test: OpenTest }) {
  return (
    <section className="next-card running" aria-label="Test in progress">
      <div className="next-txt">
        <span className="next-k">The clock is running</span>
        <b>{test.title}</b>
        <span>{span(test.left ?? 0)} left · {test.done} of {test.total} answered</span>
      </div>
      <div className="next-act"><a className="dpill dark" href={testLink(test)}>Continue</a></div>
    </section>
  );
}

type Format = MockFormat;
const countOf = (f: Format) => f.split.reduce((n, p) => n + p.count, 0);
const BANK_KEY = "practice-bank";

function Split({ format = mockFormats.mdcat }: { format?: Format }) {
  return (
    <div className="split" role="img" aria-label={format.split.map((p) => `${p.label ?? p.subject} ${p.count}`).join(", ")}>
      {format.split.map((p) => <i key={p.subject} style={{ flex: p.count, background: p.solid }} />)}
    </div>
  );
}

/* The mini mock is 30 questions in the paper's proportions (the same numbers as server/study.ts), so its bar shows
   those 30, not the full paper. */
const MINI_SPLIT = [13, 8, 6, 2, 1];
const miniFormat = (format: Format) => ({ ...format, split: format.split.map((p, k) => ({ ...p, count: MINI_SPLIT[k] ?? 0 })) }) as unknown as Format;

function SplitLegend({ format = mockFormats.mdcat }: { format?: Format }) {
  return (
    <ul className="split-legend">
      {format.split.map((p) => <li key={p.subject}><i style={{ background: p.solid }} />{p.label ?? p.subject} <b>{p.count}</b></li>)}
    </ul>
  );
}

/* /mocks — the full-length mocks, taken and still to sit. */
export function MocksScreen() {
  return <AppShell active="/mocks">{(user) => <Mocks user={user} />}</AppShell>;
}

function Mocks({ user }: { user: AccountUser }) {
  const recent = useRecent();
  // Opens on the paper practiced last: the NUMS mock for a NUMS student, the MDCAT mock for everyone else.
  // Only the papers of the student's own exams (lib/my-banks.ts). A student on the textbooks alone has none.
  const mine = useMyBanks();
  // A paper whose speciality has no questions yet is left out, unless it is all the student has.
  const theirs: Format[] = Object.values(mockFormats).filter((f) => mine.some((b) => b.id === f.id));
  const formats = theirs.some((f) => !f.soon) ? theirs.filter((f) => !f.soon) : theirs;
  const [asked, setBank] = useState<MockFormatId>("mdcat");
  useEffect(() => { try { const last = localStorage.getItem(BANK_KEY); if (last && last in mockFormats) setBank(last as MockFormatId); } catch {} }, []);
  const bank = formats.some((f) => f.id === asked) ? asked : formats[0]?.id ?? "mdcat";
  const format: Format = mockFormats[bank];
  // The free mini mock is a pre-medical one (the MDCAT paper in small); doctors start with their free questions.
  const premed = bank === "mdcat" || bank === "nums" || bank === "aku";
  const facts = `${countOf(format)} MCQs · ${hoursText(format.minutes)}`;
  const catalog = useCatalog(bank);
  const taken = (recent ?? []).filter((t) => t.kind === "mock");
  const mini = (recent ?? []).find((t) => t.kind === "mini-mock");
  const byTitle = new Map(taken.map((t) => [t.title, t]));
  const paid = catalog?.paid ?? user.plan !== "free";
  const ready = !!catalog?.mockReady;
  const mocks = catalog?.mocks ?? 12;
  const link = bank === "mdcat" ? "" : `&bank=${bank}`;
  const takenHere = Array.from({ length: mocks }, (_, k) => byTitle.has(`${format.name} ${k + 1}`)).filter(Boolean).length;
  const running = useRunning();
  const nextMock = Array.from({ length: mocks }, (_, k) => k + 1).find((k) => !byTitle.has(`${format.name} ${k}`)) ?? 1;
  if (!formats.length) {
    return (
      <div className="dgrid">
        <PageHead title="Full mocks" sub="Full-length papers, split by subject like the real one." />
        <section className="dcard panel">
          <Empty title="Mocks come with an entrance test" text="You are on the FSc textbooks. Add MDCAT, NUMS or the AKU Test to sit its full-length mocks.">
            <a className="dpill dark small" href="/account/exams">My exams</a>
          </Empty>
        </section>
      </div>
    );
  }
  return (
    <div className="dgrid">
      <PageHead title="Full mocks" sub={`${countOf(format)} MCQs in ${hoursText(format.minutes)}, split by subject like the real paper.`}>
        {ready && paid && !running && <a className="dpill dark" href={`/mocks/new?n=${nextMock}${link}`}>Start the next mock</a>}
      </PageHead>
      {running && <RunningTest test={running} />}
      <section className="dcard panel">
        <div className="chips" role="group" aria-label="Paper">
          {formats.length > 1 && formats.map((f) => (
            <button key={f.id} type="button" className="chip" aria-pressed={bank === f.id} onClick={() => setBank(f.id)}>{f.label}</button>
          ))}
        </div>
        <Split format={format} />
        <SplitLegend format={format} />
      </section>
      {catalog && !paid && premed && (
        <section className="dcard panel">
          <div className="panel-h">
            <h2>Your free mini mock</h2>
            {mini && <span className="badge good">Taken</span>}
          </div>
          {mini ? (
            <p className="muted"><b>{mini.score}</b>/{mini.total} on {day(mini.date)}. <a className="link" href={`/review?id=${mini.id}`}>Review answers</a> · <a className="link" href="/pricing">Upgrade for every full mock</a></p>
          ) : catalog.miniOpen ? (
            <>
              <p className="muted">You started your mini mock. Its clock keeps running, so finish it while you can.</p>
              <div><a className="dpill dark small" href={`/test?id=${encodeURIComponent(catalog.miniOpen)}`}>Resume the mini mock</a></div>
            </>
          ) : catalog.miniReady ? (
            <>
              <p className="muted">30 questions in 30 minutes, in the real paper&apos;s proportions. One per free account.</p>
              <div><a className="dpill dark small" href="/mocks/new?mini=1">Start the mini mock</a></div>
            </>
          ) : <p className="muted">Opens once the free set has a few more questions.</p>}
        </section>
      )}
      {catalog && !ready && (
        <section className="dcard panel">
          <Empty title="Mocks open soon" text="Full-length mocks open once the question bank has enough questions in every subject. Your scores and reviews will show here." />
        </section>
      )}
      {ready && !paid && takenHere === 0 && (
        <section className="dcard panel">
          <div className="panel-h">
            <h2>{mocks} full mocks</h2>
            <a className="dpill dark small" href="/pricing">See plans</a>
          </div>
          <p className="muted">{facts} each, timed and marked like the real paper. They open with a paid plan.</p>
        </section>
      )}
      {ready && (paid || takenHere > 0) && <section className="mock-grid" aria-label="Mocks">
        {Array.from({ length: mocks }, (_, k) => {
          const title = `${format.name} ${k + 1}`;
          const t = byTitle.get(title);
          // A free student sees the mocks they have taken; the locked ones are one line below, not a wall of buttons.
          if (!paid && !t) return null;
          const on = running?.title === title ? running : null;
          const next = paid && !running && k + 1 === nextMock;
          const p = t ? pct(t.score, t.total) : 0;
          return (
            <article key={title} className={`dcard mock${t ? " done" : ""}${next ? " next" : ""}`}>
              <div className="panel-h">
                <h2>{title}</h2>
                {on ? <span className="badge good">Running</span> : t ? <span className={`acc ${band(p).cls}`}>{p}%</span> : next ? <span className="badge good">Up next</span> : null}
              </div>
              {on ? (
                <>
                  <p className="muted small">{span(on.left ?? 0)} left · {on.done} of {on.total} answered</p>
                  <a className="dpill dark small" href={testLink(on)}>Continue</a>
                </>
              ) : t ? (
                <>
                  <p className="mock-score"><b>{t.score}</b>/{t.total}</p>
                  <p className="muted small">Taken {day(t.date)} · {mins(t.minutes)}</p>
                  <a className="link" href={`/review?id=${t.id}`}>Review answers</a>
                </>
              ) : (
                <>
                  <p className="muted small">{facts}</p>
                  {paid
                    ? <a className={`dpill ${next ? "dark" : "light"} small`} href={`/mocks/new?n=${k + 1}${link}`}>Start</a>
                    : <a className="dpill light small" href="/pricing">With a paid plan</a>}
                </>
              )}
            </article>
          );
        })}
      </section>}
      {ready && !paid && takenHere > 0 && takenHere < mocks && (
        <section className="dcard panel">
          <div className="panel-h">
            <h2>{mocks - takenHere} more full mocks</h2>
            <a className="dpill dark small" href="/pricing">See plans</a>
          </div>
          <p className="muted">{facts} each, timed and marked like the real paper. They open with a paid plan.</p>
        </section>
      )}
    </div>
  );
}

/* /mocks/new — the rules before a mock starts. */
export function MockIntroScreen() {
  return <AppShell active="/mocks" title="New mock">{() => <MockIntro />}</AppShell>;
}

function MockIntro() {
  const [n, setN] = useState(1);
  const [mini, setMini] = useState(false);
  const [bank, setBank] = useState<MockFormatId>("mdcat");
  const format: Format = mockFormats[mini ? "mdcat" : bank];
  const catalog = useCatalog(mini ? "mdcat" : bank);
  useEffect(() => {
    const p = new URLSearchParams(window.location.search);
    const v = Number(p.get("n"));
    if (v) setN(v);
    setMini(p.get("mini") === "1");
    setBank(mockFormat(p.get("bank")).id);
  }, []);
  const running = useRunning();
  const title = mini ? "Mini mock" : `${format.name} ${n}`;
  const ready = mini ? catalog?.miniReady : catalog?.mockReady;
  return (
    <div className="dgrid">
      <section className="dcard intro">
        <div className="intro-col">
        <span className="kind">{mini ? "Free mini mock" : `${format.label} full mock`}</span>
        <h1>{title}</h1>
        <div className="intro-facts">
          <div><b>{mini ? 30 : countOf(format)}</b><span className="muted">MCQs</span></div>
          <div><b>{mini ? "30 min" : format.minutes % 60 ? `${format.minutes} min` : `${format.minutes / 60} h`}</b><span className="muted">time limit</span></div>
          <div><b>{!mini && format.negFirst ? NEG_MARK : 0}</b><span className="muted">{!mini && format.negFirst ? `off per wrong answer, Q1 to ${format.negFirst}` : "negative marks"}</span></div>
        </div>
        <Split format={mini ? miniFormat(format) : format} />
        <SplitLegend format={mini ? miniFormat(format) : format} />
        </div>
        <div className="intro-col">
        <h2 className="panel-title">Before you start</h2>
        <ul className="rules">
          <li>The clock runs once you start, and keeps running if you leave. At zero the test submits itself.</li>
          {!mini && format.noBack
            ? <li>As in the CPSP computer-based test: once you press Next you can&apos;t go back. A question you skip comes back once, after the last one.</li>
            : <li>Move freely between questions and flag any to come back to.</li>}
          <li>Answers and explanations open when you submit.</li>
          <li>If you switch devices, the test picks up where you left off.</li>
          {mini && <li>Free accounts get one mini mock, so sit it when you have 30 quiet minutes.</li>}
          {!mini && format.negFirst > 0 && <li>Questions 1 to {format.negFirst} are Science Achievement (Biology, Chemistry, Physics): a wrong answer takes off {NEG_MARK} marks. Questions {format.negFirst + 1} to {countOf(format)} are Science and Mathematics Reasoning, with no negative marking. Attempt them in any order.</li>}
        </ul>
        {running && running.title !== title && <p className="note-chip">{running.title} is still running, with {span(running.left ?? 0)} left. Finish it before you start another.</p>}
        {running ? <a className="dpill dark block" href={testLink(running)}>Continue {running.title}</a>
          : !catalog ? <button type="button" className="dpill dark block" disabled>Loading…</button>
          : !mini && !catalog.paid ? <a className="dpill dark block" href="/pricing">Full mocks come with a paid plan</a>
          : mini && !catalog.paid && catalog.miniUsed && !catalog.miniOpen ? <a className="dpill dark block" href="/pricing">You&apos;ve sat your free mini mock. See plans</a>
          : mini && catalog.miniOpen ? <a className="dpill dark block" href={`/test?id=${encodeURIComponent(catalog.miniOpen)}`}>Resume the mini mock</a>
          : ready ? <a className="dpill dark block" href={testHref(mini ? { kind: "mini-mock" } : { kind: "mock", mock: n, bank })}>Start {mini ? "the mini mock" : "mock"}</a>
          : <button type="button" className="dpill dark block" disabled>Mocks open soon</button>}
        </div>
      </section>
    </div>
  );
}

/* /past-papers — PMDC papers by year, reconstructed and explained. */
export function PastPapersScreen() {
  return <AppShell active="/past-papers">{(user) => <PastPapers user={user} />}</AppShell>;
}

function PastPapers({ user }: { user: AccountUser }) {
  const recent = useRecent();
  const catalog = useCatalog();
  const papers = catalog?.papers ?? [];
  const running = useRunning();
  /* UHS papers first, then each province's, all in one kind of row. */
  const groups = [
    { name: "UHS, Punjab", list: papers.map((p) => ({ title: `UHS MDCAT ${p.year}`, year: p.year, count: p.count, body: undefined as string | undefined, page: `/mdcat/past-paper-${p.year}` })) },
    ...provincialPapers.map((b) => ({
      name: `${b.short}, ${b.place}`,
      list: (catalog?.sets ?? []).filter((s) => s.body === b.body).map((s) => ({ title: `${b.short} MDCAT ${s.year}`, year: s.year, count: s.count, body: b.body as string | undefined, page: `/mdcat/${b.slug}-past-paper-${s.year}` })),
    })),
  ].filter((g) => g.list.length > 0);
  const paid = catalog?.paid ?? user.plan !== "free";
  const mine = useMyBanks();
  if (!mine.some((b) => b.id === "mdcat")) {
    // NUMS doesn't release its papers, so a NUMS student is pointed to the full NUMS-pattern mocks instead.
    const nums = mine.some((b) => b.id === "nums");
    return (
      <div className="dgrid">
        <PageHead title="Past papers" sub="Real MDCAT papers, rebuilt in our own words with a full explanation on every question." />
        <section className="dcard panel">
          {nums ? (
            <Empty title="NUMS doesn't release its papers" text="Sit a full NUMS-pattern mock instead. Or add MDCAT to your exams: its past papers cover the same syllabus.">
              <span className="nothing-acts">
                <a className="dpill dark small" href="/mocks">NUMS mocks</a>
                <a className="dpill light small" href="/account/exams">My exams</a>
              </span>
            </Empty>
          ) : (
            <Empty title="Past papers come with MDCAT" text="These are MDCAT papers. Add MDCAT to your exams to sit them.">
              <a className="dpill dark small" href="/account/exams">My exams</a>
            </Empty>
          )}
        </section>
      </div>
    );
  }
  return (
    <div className="dgrid">
      <PageHead title="Past papers" sub="Real MDCAT papers, rebuilt in our own words with a full explanation on every question. Every answer is worked out and explained by us." />
      <section className="dcard panel">
        {catalog && !papers.length && <Empty title="Past papers coming soon" text="Real MDCAT papers, each with a full explanation on every question." />}
        {groups.map((g) => (
          <div key={g.name} className="pp-group">
            <h2>{g.name}</h2>
            <ul className="pp">
              {g.list.map((x) => {
                const t = recent?.find((r) => r.kind === "past-paper" && r.title === x.title);
                const on = running?.title === x.title ? running : null;
                return (
                  <li key={x.title}>
                    <div>
                      <b>{x.title}</b>
                      <span className="muted">{x.count} MCQ{x.count === 1 ? "" : "s"} · {hoursText(paperMinutes(x.year))}</span>
                    </div>
                    {on ? <span className="muted small">{span(on.left ?? 0)} left</span> : t ? <span className="pp-score"><b>{t.score}</b>/{t.total} <span className="muted">· {day(t.date)}</span></span> : <span className="muted small">Not taken</span>}
                    <div className="pp-act">
                      {t && <a className="link" href={`/review?id=${t.id}`}>Review</a>}
                      {on ? <a className="dpill dark small" href={testLink(on)}>Continue</a>
                        : paid ? <a className="dpill light small" href={testHref({ kind: "past-paper", paper: x.year, body: x.body })}>{t ? "Retake" : "Start"}</a>
                        : <a className="dpill light small" href={x.page}>Solve free</a>}
                    </div>
                  </li>
                );
              })}
            </ul>
          </div>
        ))}
        {/* Every paper is free to solve on its public page; a paid plan adds the timed sitting, the score and the review here. */}
        {papers.length > 0 && !paid && <p className="muted small pp-note">Every paper is free to solve on its own page, and your answers there are added to Results when you come back. <a className="link" href="/pricing">A paid plan</a> lets you sit it timed here, like the real test.</p>}
      </section>
    </div>
  );
}

/* /history — every test taken. */
export function HistoryScreen() {
  return <AppShell active="/history">{() => <History />}</AppShell>;
}

function History() {
  const [recent, setRecent] = useState<TestResult[] | null>(null);
  useEffect(() => { watchHistory(setRecent).catch(() => setRecent([])); }, []);
  const [open, setOpen] = useState<OpenTest[]>([]);
  useEffect(() => { getOpenTests().then(setOpen, () => {}); }, []);
  const [kind, setKind] = useState<TestResult["kind"] | "all">("all");
  const rows = (recent ?? []).filter((t) => kind === "all" || t.kind === kind);
  // Only the kinds of test this account has actually taken get a filter (a doctor never sits a mini mock or a past paper).
  const present = new Set((recent ?? []).map((t) => t.kind));
  const kinds = (["mock", "mini-mock", "past-paper", "timed", "practice"] as const).filter((k) => present.has(k) || k === kind);
  return (
    <div className="dgrid">
      <PageHead title="Results" sub={recent?.length ? `${recent.length} test${recent.length > 1 ? "s" : ""}` : undefined} />
      {open.length > 0 && <InProgress open={open} onEnded={(id) => { setOpen((o) => o.filter((t) => t.id !== id)); watchHistory(setRecent).catch(() => {}); }} />}
      <section className="dcard panel">
        {kinds.length > 1 && <div className="chips" role="group" aria-label="Type">
          {(["all", ...kinds] as const).map((k) => (
            <button key={k} type="button" className="chip" aria-pressed={kind === k} onClick={() => setKind(k)}>{k === "all" ? "All" : kindNames[k]}</button>
          ))}
        </div>}
        {recent && !rows.length && <Empty title={recent.length ? "No tests of this type yet" : "No tests yet"} text="Every practice set, timed test and mock you finish is listed here with its review." />}
        {rows.length > 0 && <div className="table-scroll">
          <table className="recent">
            <thead>
              <tr><th scope="col">Test</th><th scope="col" className="num">Score</th><th scope="col">Type</th><th scope="col">Date</th><th scope="col" className="num">Time</th><th scope="col"><span className="sr">Review</span></th></tr>
            </thead>
            <tbody>
              {rows.map((t) => {
                const p = pct(t.score, t.total);
                return (
                  <tr key={t.id}>
                    <th scope="row">{t.title}</th>
                    <td className="num"><b>{t.score}</b>/{t.total} <span className={`acc ${band(p).cls}`}>{p}%</span></td>
                    <td><span className="kind">{kindNames[t.kind]}</span></td>
                    <td>{dayTime(t.date)}</td>
                    <td className="num">{mins(t.minutes)}</td>
                    <td className="num"><a className="link" href={`/review?id=${t.id}`}>Review</a></td>
                  </tr>
                );
              })}
            </tbody>
          </table>
        </div>}
      </section>
    </div>
  );
}

/* Every set or test started and not yet ended, so an older one is never out of reach: carry on, or end it now. */
function InProgress({ open, onEnded }: { open: OpenTest[]; onEnded: (id: string) => void }) {
  const [sure, setSure] = useState("");
  const [busy, setBusy] = useState("");
  const [err, setErr] = useState("");
  const end = async (id: string) => {
    setBusy(id); setErr("");
    try { await finishTest(id); onEnded(id); } catch (e) { setErr(friendlyError(e)); }
    setBusy(""); setSure("");
  };
  return (
    <section className="dcard panel" aria-labelledby="open-h">
      <div className="panel-h"><h2 id="open-h">In progress</h2></div>
      {err && <p className="note-bad" role="alert">{err}</p>}
      <ul className="open-list">
        {open.map((t) => (
          <li key={t.id}>
            <span className="open-t">
              <b>{t.title}</b>
              <span className="muted small">{kindNames[t.kind]} · started {dayTime(t.date)} · {t.done} of {t.total} answered</span>
            </span>
            <span className="open-acts">
              {sure === t.id
                ? <>
                    <button type="button" className="dpill light small" onClick={() => setSure("")}>Keep it</button>
                    <button type="button" className="dpill dark small" disabled={busy === t.id} onClick={() => end(t.id)}>{busy === t.id ? "Ending…" : t.done ? "End and see results" : "End it"}</button>
                  </>
                : <>
                    <button type="button" className="dpill light small" onClick={() => setSure(t.id)}>End</button>
                    <a className="dpill dark small" href={`/test?id=${encodeURIComponent(t.id)}`}>Continue</a>
                  </>}
            </span>
          </li>
        ))}
      </ul>
    </section>
  );
}
