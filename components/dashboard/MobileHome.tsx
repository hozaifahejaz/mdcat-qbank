"use client";

import NextCard from "@/components/dashboard/NextCard";
import FirstQuestion from "@/components/dashboard/FirstQuestion";
import { daysUntil } from "@/components/dashboard/Insights";
import { examOfBank, usersExams } from "@/components/exams/ExamLabel";
import { BankButtons } from "@/components/screens/PracticeScreen";
import type { Dashboard } from "@/lib/dashboard-data";
import { band, judged, pct } from "@/lib/format";
import { examDateFor } from "@/lib/prefs";
import { testHref } from "@/lib/study";

const weekday = (iso: string) => new Date(iso + "T12:00:00").toLocaleDateString("en-GB", { weekday: "narrow" });

/* The phone home screen: a button per question bank, straight into practice, and one progress card. Everything else
   lives on the Progress tab. */
export default function MobileHome({ data, onChosen }: { data: Dashboard; onChosen: () => void }) {
  // A student who has answered nothing yet gets one clear place to start, as on the desktop dashboard.
  const brandNew = !data.resume && data.recent.length === 0
    && data.subjects.some((x) => x.chapters.some((c) => c.available > 0)) && !data.subjects.some((x) => x.chapters.some((c) => c.answered > 0));
  return (
    <div className="dgrid m-home">
      <TodayLine data={data} />
      <FirstQuestion data={data} onDone={onChosen} />
      {data.resume && <NextCard data={data} />}
      {brandNew && (
        <section className="next-card" aria-label="Start here">
          <div className="next-txt">
            <span className="next-k">Start here</span>
            <b>Your first 10 questions</b>
            <span>Easy ones first, each with a full explanation.</span>
          </div>
          <div className="next-act">
            <a className="dpill dark" href={testHref({ kind: "practice", count: 10, title: "Your first 10 questions" })}>Start</a>
          </div>
        </section>
      )}
      <section aria-labelledby="mh-start">
        <div className="m-home-top">
          <h1 id="mh-start" className="m-home-h">Start practicing</h1>
        </div>
        <BankButtons />
      </section>
      <WeekCard data={data} />
    </div>
  );
}

/* One line at the top: days to the test, today's count against the goal, and the streak once there is one. */
function TodayLine({ data }: { data: Dashboard }) {
  const exam = examOfBank(usersExams(), data.bank);
  const date = examDateFor(data.examYear);
  const today = data.daily.at(-1)?.answered ?? 0;
  return (
    <p className="m-today">
      {(!exam || exam.id === "mdcat") && <span><b>{daysUntil(date)}</b> days to MDCAT {date.slice(0, 4)}</span>}
      <span><b>{today}</b> of {data.dailyGoal} today</span>
      {data.streakDays > 1 && <span><b>{data.streakDays}</b> days in a row</span>}
    </p>
  );
}

/* Questions answered each of the last seven days, with the week's total and accuracy. Taps through to Progress. */
function WeekCard({ data }: { data: Dashboard }) {
  const week = data.daily.slice(-7);
  const answered = week.reduce((n, d) => n + d.answered, 0);
  const correct = week.reduce((n, d) => n + d.correct, 0);
  const top = Math.max(1, ...week.map((d) => d.answered));
  return (
    <a className="week-card" href="/progress" aria-label={`This week: ${answered} questions answered${answered ? `, ${pct(correct, answered)}% right` : ""}. See your progress.`}>
      <span className="week-top">
        <span>
          <span className="week-k">This week</span>
          <strong>{answered.toLocaleString("en-GB")}<small> answered</small></strong>
        </span>
        <span className="week-acc">
          <b className={judged(answered) ? band(pct(correct, answered)).cls : undefined}>{answered ? `${pct(correct, answered)}%` : "–"}</b>
          <span className="muted">right</span>
        </span>
      </span>
      <span className="week-bars" aria-hidden="true">
        {week.map((d, i) => (
          <span key={d.date} className={[i === week.length - 1 ? "today" : "", d.answered ? "" : "zero"].join(" ").trim() || undefined}>
            <i style={{ height: `${d.answered ? Math.max(8, (d.answered / top) * 100) : 4}%` }} />
            <em>{weekday(d.date)}</em>
          </span>
        ))}
      </span>
      <span className="week-more">See progress</span>
    </a>
  );
}
