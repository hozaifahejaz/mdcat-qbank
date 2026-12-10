"use client";

import { Fragment, useState } from "react";
import Icon from "@/components/app/Icon";
import { SubjectMark } from "@/components/Marks";
import { banks, toneOf } from "@/lib/banks";
import { useMyBanks } from "@/lib/my-banks";
import { warm } from "@/lib/cache";
import { type ChapterStat, type Dashboard, ESTIMATE_AFTER, estimateScore, getDashboard } from "@/lib/dashboard-data";
import { band, ENOUGH, pct } from "@/lib/format";
import { bankArea } from "@/lib/exams";
import { examDateFor, goalChoices, savePrefs } from "@/lib/prefs";
import { mockFormat, paper } from "@/lib/site";

/* The parts of the dashboard that tell a student where they stand and what to study next: today's goal and streak,
   coverage and pace, and the subjects table that opens into chapters. */

const nf = (n: number) => n.toLocaleString("en-GB");
/* Whole calendar days from today in Pakistan to the exam day. */
export const daysUntil = (iso: string) => {
  const today = new Date(Date.now() + 5 * 3_600_000).toISOString().slice(0, 10);
  return Math.max(0, Math.round((Date.parse(`${iso.slice(0, 10)}T00:00:00Z`) - Date.parse(`${today}T00:00:00Z`)) / 86_400_000));
};
const totalsOf = (d: Dashboard) => d.subjects.flatMap((s) => s.chapters).reduce((t, c) => ({ answered: t.answered + c.answered, available: t.available + c.available, correct: t.correct + c.correct }), { answered: 0, available: 0, correct: 0 });

/* Today's goal and the streak in one strip, with the goal changed in place. */
export function GoalStrip({ data, onGoal, cta }: { data: Dashboard; onGoal?: (n: number) => void; cta?: boolean }) {
  const [editing, setEditing] = useState(false);
  const [saving, setSaving] = useState(false);
  const today = data.daily.at(-1)?.answered ?? 0;
  const goal = data.dailyGoal;
  const left = Math.max(0, goal - today);
  const options = [...new Set([...goalChoices.map((g) => g.n), 60, 100, goal])].sort((a, b) => a - b);

  async function pick(n: number) {
    setSaving(true);
    try { await savePrefs({ dailyGoal: n }); onGoal?.(n); setEditing(false); } catch {}
    setSaving(false);
  }

  return (
    <section className="gs" aria-label="Today's goal and streak">
      <div className="gs-streak">
        <span className="gs-ic" aria-hidden="true"><Icon name="flame" size={18} /></span>
        <span><b>{data.streakDays}</b> day{data.streakDays === 1 ? "" : "s"} in a row</span>
      </div>
      <div className="gs-goal">
        <div className="gs-row">
          <span>Today <b>{today}</b> of {goal}</span>
          <span className="muted">{left > 0 ? `${left} to go` : "Goal done"}</span>
        </div>
        <span className="meter" role="img" aria-label={`${today} of ${goal} questions today`}><i style={{ width: `${Math.min(100, pct(today, goal))}%` }} /></span>
      </div>
      {onGoal && (editing ? (
        <div className="gs-edit" role="group" aria-label="Questions a day">
          {options.map((n) => (
            <button key={n} type="button" className="gs-opt" aria-pressed={n === goal} disabled={saving} onClick={() => pick(n)}>{n}</button>
          ))}
        </div>
      ) : (
        <button type="button" className="dpill light small" onClick={() => setEditing(true)}>Change goal</button>
      ))}
      {cta && <a className="dpill dark small" href="/practice">Create a test</a>}
    </section>
  );
}

/* Coverage of the bank, pace per question and (for MDCAT) a rough score out of 180. */
export function Stand({ data, free }: { data: Dashboard; free?: boolean }) {
  const t = totalsOf(data);
  const bank = banks.find((b) => b.id === (data.bank ?? "mdcat")) ?? banks.find((b) => b.id === "mdcat")!;
  // The date the pace is worked out to is the MDCAT's; doctors' exams sit several times a year, so they get no pace line.
  const doctor = bankArea(bank.id) === "doctors";
  const days = doctor ? 0 : daysUntil(examDateFor(data.examYear));
  const left = Math.max(0, t.available - t.answered);
  const perDay = days > 0 ? Math.ceil(left / days) : left;
  const secs = data.secondsPerQuestion ?? null;
  const est = bank.id === "mdcat" ? estimateScore(data, paper) : null;
  const total = paper.reduce((n, p) => n + p.count, 0);
  // The seconds a question the student's own paper allows (MDCAT 60, NUMS 66, doctors' papers 72).
  const f = mockFormat(bank.id);
  const allowed = Math.round((f.minutes * 60) / Math.max(1, f.split.reduce((n, p) => n + p.count, 0)));
  return (
    <section className="st" aria-label="Where you stand">
      <div className="st-cell">
        <h2>Bank covered</h2>
        <strong>{pct(t.answered, t.available)}<small>%</small></strong>
        <span className="meter" role="img" aria-label={`${pct(t.answered, t.available)}% of the ${bank.name} bank answered`}><i style={{ width: `${pct(t.answered, t.available)}%` }} /></span>
        {free && !t.available
          ? <p className="muted">Free questions for this exam are coming. <a className="link" href="/pricing">A paid plan opens the whole bank.</a></p>
          : <p className="muted">{nf(t.answered)} of {nf(t.available)} {free ? "free" : bank.short} questions.{free ? <> <a className="link" href="/pricing">A paid plan opens the whole bank.</a></> : left > 0 && days > 0 && bank.id === "mdcat" && <> About <b>{nf(perDay)} a day</b> finishes it by the exam.</>}</p>}
      </div>
      <div className="st-cell">
        <h2>Time per question</h2>
        <strong>{secs === null ? "–" : secs}<small>{secs === null ? "" : " sec"}</small></strong>
        <p className="muted">{secs === null ? "Shows after 20 answers." : secs <= allowed ? <>Inside the <b>{allowed} seconds</b> the paper allows.</> : <>The paper allows <b>{allowed} seconds</b>. Timed tests build speed.</>}</p>
      </div>
      {bank.id === "mdcat" && (
        <div className="st-cell">
          <h2>Estimated score</h2>
          <strong>{est === null ? "–" : est}<small>/{total}</small></strong>
          {est === null && free
            ? <p className="muted">Your free mini mock gives a first score. <a className="link" href="/pricing">Full mocks</a> give the true one.</p>
            : est === null
            ? <p className="muted">Shows after {ESTIMATE_AFTER} answers with at least 30 in Biology, Chemistry and Physics.</p>
            : <p className="muted">From your latest answer to each question. A full mock is the truer test.</p>}
        </div>
      )}
    </section>
  );
}

/* Weakest first among the chapters with enough answers to judge, then the ones barely started, in syllabus order. */
function ordered(chapters: ChapterStat[]) {
  const judged = chapters.filter((c) => c.answered >= 3).sort((a, b) => a.correct / a.answered - b.correct / b.answered);
  return [...judged, ...chapters.filter((c) => c.answered < 3)];
}

/* Subjects, each opening into its chapters with accuracy, coverage and a link straight into practice. The bank
   tabs lay the same answers out in another test's subjects and chapters. */
export function Subjects({ data, onBank, free }: { data: Dashboard; onBank?: (bank: string) => void; free?: boolean }) {
  const mine = useMyBanks();
  const [open, setOpen] = useState<string | null>(null);
  const bankId = data.bank ?? "mdcat";
  // The tab lights the moment it is pressed, and its numbers are fetched as soon as it is pointed at or touched.
  const [pressed, setPressed] = useState<string | null>(null);
  const lit = pressed ?? bankId;
  const ahead = (id: string) => { if (id !== bankId) warm(`dashboard:${id}`, () => getDashboard(undefined, id), true); };
  const practice = (subject: string, chapter?: string) => `/practice?${new URLSearchParams({ bank: bankId, subject, ...(chapter ? { chapter, all: "1" } : {}) })}`;
  return (
    <section className="box" aria-labelledby="subj-h">
      <div className="panel-h">
        <h2 id="subj-h">Subjects and chapters</h2>
        {onBank && (
          <div className="bk-tabs" role="tablist" aria-label="Question bank">
            {mine.map((b) => (
              <button key={b.id} type="button" role="tab" aria-selected={b.id === lit} onPointerEnter={() => ahead(b.id)} onTouchStart={() => ahead(b.id)} onFocus={() => ahead(b.id)}
                onClick={() => { if (b.id !== lit) { setPressed(b.id); onBank(b.id); } }}>{b.short}</button>
            ))}
          </div>
        )}
      </div>
      <ul className="sj">
        {data.subjects.map((s) => {
          const t = s.chapters.reduce((x, c) => ({ answered: x.answered + c.answered, available: x.available + c.available, correct: x.correct + c.correct }), { answered: 0, available: 0, correct: 0 });
          const acc = pct(t.correct, t.answered);
          const tone = toneOf(s.subject);
          const onPaper = bankId === "mdcat" ? paper.find((x) => x.subject === s.subject)?.count : undefined;
          const b = t.answered >= ENOUGH ? band(acc) : t.answered ? { cls: "", word: "Just started" } : { cls: "", word: t.available ? "Not started" : free ? "Paid plan" : "Coming soon" };
          const isOpen = open === s.subject;
          return (
            <li key={s.subject} className={isOpen ? "open" : undefined}>
              <button type="button" className="sj-row" aria-expanded={isOpen} onClick={() => setOpen(isOpen ? null : s.subject)}>
                <span className="row-ic" style={{ background: tone.tone, color: tone.solid }}><SubjectMark subject={s.subject} /></span>
                <span className="sj-main">
                  <b>{s.subject}</b>
                  <span className="muted">{t.available ? `${nf(t.answered)} of ${nf(t.available)} answered` : t.answered ? `${nf(t.answered)} answered` : free ? "No free questions here yet" : "Questions coming soon"}{onPaper ? ` · ${onPaper} on the paper` : ""}</span>
                </span>
                <span className="sj-cover"><span className="meter" style={{ ["--c" as string]: tone.solid }} role="img" aria-label={`${pct(t.answered, t.available)}% answered`}><i style={{ width: `${pct(t.answered, t.available)}%` }} /></span></span>
                <span className="sj-acc"><b>{t.answered ? <>{acc}%<small> right</small></> : "–"}</b><span className={`status-chip ${b.cls}`}><i />{b.word}</span></span>
                <span className="sj-chev" aria-hidden="true"><Icon name="chevron" size={18} /></span>
              </button>
              {isOpen && (
                <div className="sj-chapters">
                  {s.chapters.length === 0 && <p className="muted small">No questions here yet.</p>}
                  {ordered(s.chapters).map((c, i, list) => {
                    const cacc = pct(c.correct, c.answered);
                    const judged = c.answered >= 3;
                    return (
                      <Fragment key={c.chapter}>
                        {i > 0 && judged !== (list[i - 1]!.answered >= 3) && <p className="sj-sep muted small">Not enough answers yet</p>}
                        <a className="sj-ch" href={practice(s.subject, c.chapter)}>
                          <span className="sj-ch-name">{c.chapter}</span>
                          <span className="muted sj-ch-n">{c.available ? `${c.answered} of ${c.available}` : c.answered || "–"}</span>
                          <span className="sj-ch-acc">{judged ? <b className={band(cacc).cls}>{cacc}%</b> : <span className="muted">–</span>}</span>
                          <span className="sj-ch-go">Practice<Icon name="chevron" size={14} /></span>
                        </a>
                      </Fragment>
                    );
                  })}
                  <a className="dpill light small" href={practice(s.subject)}>Practice all of {s.subject}</a>
                </div>
              )}
            </li>
          );
        })}
      </ul>
    </section>
  );
}
