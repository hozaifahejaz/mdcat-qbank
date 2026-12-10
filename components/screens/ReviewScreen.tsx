"use client";

import { Figure } from "@/components/test/Figure";
import { useEffect, useState } from "react";
import AppShell from "@/components/app/AppShell";
import { go } from "@/components/Nav";
import Explanation, { AnsweredOptions, ResultStrip } from "@/components/test/Explanation";
import Protected from "@/components/test/Protected";
import { ReportDialog } from "@/components/test/TestPlayer";
import { friendlyError } from "@/lib/auth";
import { type Question, subjects } from "@/lib/bank";
import { type Review as Data, type Scored, setBookmark, testHref, watchReview } from "@/lib/study";
import { band, clock, day, kindNames, letters, pct, script } from "@/lib/format";
import { mockFormats, paper } from "@/lib/site";
import type { AccountUser } from "@/lib/user";
import { rich } from "@/lib/rich";

type Filter = "all" | "wrong" | "skipped" | "flagged" | "correct";

export default function ReviewScreen() {
  return <AppShell title="Results">{(user) => <Review user={user} />}</AppShell>;
}

type Status = "correct" | "wrong" | "skipped";
const statusOf = (r: Scored): Status => (r.chosen === null ? "skipped" : r.chosen === r.q.answer ? "correct" : "wrong");

/* /review?id=… — the result of one test, then every question with the student's answer and the explanation. */
function Review({ user }: { user: AccountUser }) {
  const [data, setData] = useState<Data | null | undefined>(undefined);
  const [error, setError] = useState("");
  useEffect(() => {
    const id = new URLSearchParams(window.location.search).get("id") ?? "";
    watchReview(id, setData).catch((e) => {
      // Still open: back to the test to finish it.
      if ((e as { code?: string }).code === "open") return go(`/test?id=${encodeURIComponent(id)}`, true);
      setError(friendlyError(e));
      setData(null);
    });
  }, []);

  if (data === undefined) return <div className="dgrid"><div className="sk" style={{ height: 240 }} /></div>;
  if (data === null) {
    return (
      <div className="dgrid">
        <section className="dcard panel empty">
          <h1>We couldn&apos;t open that test</h1>
          <p className="muted">{error}</p>
          <a className="dpill dark" href="/history">See test history</a>
        </section>
      </div>
    );
  }
  return <Result user={user} data={data} />;
}

function Result({ user, data }: { user: AccountUser; data: Data }) {
  const { attempt } = data;
  const rows = data.items.map((r) => ({ ...r, status: statusOf(r) }));
  const [saved, setSaved] = useState(() => new Set(data.items.filter((r) => r.bookmarked).map((r) => r.q.id)));
  const [filter, setFilter] = useState<Filter>("all");
  const [report, setReport] = useState<Question | null>(null);
  // Every question starts closed so the list reads as a summary; one tap opens a question, or all of them.
  const [openAll, setOpenAll] = useState(false);
  const right = rows.filter((r) => r.status === "correct").length;
  const wrong = rows.filter((r) => r.status === "wrong").length;
  const skipped = rows.filter((r) => r.status === "skipped").length;
  const p = pct(right, rows.length);
  const per = Math.round(attempt.seconds / Math.max(1, rows.length));
  const toggleSave = (id: string) => {
    const on = !saved.has(id);
    setSaved((m) => { const c = new Set(m); if (on) c.add(id); else c.delete(id); return c; });
    setBookmark(id, on).catch(() => {});
  };

  const bySubject = subjects.map((s) => {
    const r = rows.filter((x) => x.q.subject === s);
    return { s, n: r.length, right: r.filter((x) => x.status === "correct").length };
  }).filter((x) => x.n);

  const counts: Record<Filter, number> = { all: rows.length, wrong, skipped, flagged: rows.filter((r) => r.flagged).length, correct: right };
  const shown = rows.map((r, i) => ({ r, i })).filter(({ r }) => filter === "all" || (filter === "flagged" ? r.flagged : r.status === filter));
  const retry = rows.filter((r) => r.status !== "correct").map((r) => r.q.id);

  return (
    <div className="dgrid">
      <section className="result dcard">
        <div className="result-main">
          <span className="kind">{kindNames[attempt.kind]} · {day(attempt.date)}</span>
          {/* The dot sticks to the word before it, so a wrapped title never starts a line with "·". */}
          <h1>{attempt.title.replace(/ · /g, "\u00a0· ")}</h1>
          <div className="big-score">
            <strong>{right}<small>/{rows.length}</small></strong>
            <span className={`acc ${band(p).cls}`}>{p}% · {band(p).word}</span>
          </div>
          <div className="hello-ctas">
            {retry.length > 0 && <a className="dpill dark" href={testHref({ kind: "practice", ids: retry, title: `Retry: ${attempt.title}` })}>Retry {retry.length} wrong{skipped > 0 ? " and skipped" : ""}</a>}
            <a className="dpill light" href="/history">All results</a>
          </div>
        </div>
        <dl className="result-facts">
          <div><dt>Correct</dt><dd className="up">{right}</dd></div>
          <div><dt>Wrong</dt><dd className="down">{wrong}</dd></div>
          <div><dt>Skipped</dt><dd>{skipped}</dd></div>
          <div><dt>Time</dt><dd>{clock(attempt.seconds)}</dd></div>
          <div><dt>Per question</dt><dd>{per}s</dd></div>
        </dl>
      </section>

      {(data.unanswered ?? 0) > 0 && (
        <p className="note-chip">
          {data.unanswered} question{data.unanswered === 1 ? " in this set wasn't" : "s in this set weren't"} answered, so {data.unanswered === 1 ? "it isn't" : "they aren't"} counted here.
        </p>
      )}
      {data.withdrawn > 0 && (
        <p className="note-chip">
          {data.withdrawn} question{data.withdrawn === 1 ? " from this test was" : "s from this test were"} taken down for a fix, so {data.withdrawn === 1 ? "it isn't" : "they aren't"} shown or counted here.
        </p>
      )}

      <section className="dcard panel" aria-labelledby="bys-h">
        <div className="panel-h"><h2 id="bys-h">By subject</h2></div>
        <ul className="bys">
          {bySubject.map((x) => {
            const sp = pct(x.right, x.n);
            // AKU Mathematics is not in the MDCAT paper, so its colour comes from the AKU mock (not Chemistry's blue).
            const c = [...paper, ...mockFormats.aku.split].find((pp) => pp.subject === x.s) ?? { solid: "var(--blue)" };
            return (
              <li key={x.s} style={{ ["--c" as string]: c.solid }}>
                <span className="subj-name"><i />{x.s}</span>
                <span className="meter" role="img" aria-label={`${sp}% correct`}><i style={{ width: `${sp}%` }} /></span>
                <span className="bys-n"><b>{x.right}</b>/{x.n}</span>
              </li>
            );
          })}
        </ul>
      </section>

      <section className="dcard panel" aria-labelledby="qs-h">
        <div className="panel-h">
          <h2 id="qs-h">Questions</h2>
          <div className="chips" role="group" aria-label="Show">
            {(["all", "wrong", "skipped", "flagged", "correct"] as Filter[]).map((f) => (
              <button key={f} type="button" className="chip" aria-pressed={filter === f} onClick={() => setFilter(f)}>
                {f[0]!.toUpperCase() + f.slice(1)} <span className="muted">{counts[f]}</span>
              </button>
            ))}
          </div>
        </div>
        {shown.length > 0 && <button type="button" className="link rlist-all" onClick={() => setOpenAll((v) => !v)}>{openAll ? "Close all" : "Open all explanations"}</button>}
        <Protected user={user}>
          <ol className="rlist">
            {shown.map(({ r, i }) => <ReviewItem key={`${r.q.id}-${i}-${openAll}`} open={openAll} r={r} n={i + 1} saved={saved.has(r.q.id)} onSave={() => toggleSave(r.q.id)} onReport={() => setReport(r.q)} />)}
            {!shown.length && <li className="muted">Nothing here.</li>}
          </ol>
        </Protected>
      </section>
      {report && <ReportDialog q={report} onClose={() => setReport(null)} />}
    </div>
  );
}

function ReviewItem({ r, n, open, saved, onSave, onReport }: { r: Scored & { status: Status }; n: number; open: boolean; saved: boolean; onSave: () => void; onReport: () => void }) {
  const label = { correct: "Correct", wrong: "Wrong", skipped: "Skipped" }[r.status];
  return (
    <li className={`ritem ${r.status}`}>
      <details open={open}>
        <summary>
          <span className={`rstat ${r.status}`}>{label}</span>
          <span className="rq"><b>Q{n}.</b> <span {...script(r.q.stem)}>{rich(r.q.stem)}</span></span>
          {r.flagged && <span className="badge">Flagged</span>}
          <svg className="chev" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="m6 9 6 6 6-6" /></svg>
        </summary>
        <div className="rbody">
          <Figure svg={r.q.figure} />
          <AnsweredOptions q={r.q} chosen={r.chosen} stats={r.stats} />
          <ResultStrip q={r.q} chosen={r.chosen} stats={r.stats} seconds={r.seconds} />
          <Explanation q={r.q} chosen={r.chosen} onReport={onReport} />
          <button type="button" className="dpill light small" aria-pressed={saved} onClick={onSave}>{saved ? "Bookmarked" : "Bookmark"}</button>
        </div>
      </details>
    </li>
  );
}
