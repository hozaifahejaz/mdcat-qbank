import { SubjectMark } from "@/components/Marks";
import Frame from "@/components/experiment10/Frame";
import I from "@/components/experiment10/I";
import { B, goal, mine, mocks, student, subjectList, week } from "@/components/experiment10/data";

/* Experiment 10, home: one thing to do today, how the week went, and every subject at a glance. */
const today = 12;
const max = Math.max(...week.map((d) => d.n), goal);
const last = mocks[mocks.length - 1], before = mocks[mocks.length - 2];

export default function Home() {
  return (
    <Frame at="home">
      <div className="h10-hello">
        <h1>Good evening, {student.first}</h1>
        <p>{student.exam} {student.year} · <b>{student.daysLeft} days</b> to go</p>
      </div>

      <section className="today10">
        <div className="today10-copy">
          <small>Today</small>
          <h2>20 questions, picked for you</h2>
          <p>Mostly from Waves and Chemical equilibrium, where you lose the most marks.</p>
          <a className="b10 b10-white b10-big" href={`${B}/session`}>Start<I n="arrow" size={18} w={2.2} /></a>
        </div>
        <div className="today10-ring" style={{ ["--p" as string]: today / goal }} aria-label={`${today} of ${goal} questions today`}>
          <b>{today}</b><small>of {goal} today</small>
        </div>
      </section>

      <div className="pair10">
        <section className="c10">
          <div className="c10-head"><h3>This week</h3><span className="pill10"><I n="flame" size={14} />{student.streak}-day streak</span></div>
          <div className="wk10" aria-label="Questions answered each day this week">
            {week.map((d, i) => (
              <div key={d.d} className={i === week.length - 1 ? "wk10-day now" : "wk10-day"}>
                <u><s style={{ ["--h" as string]: d.n / max }} className={d.n >= goal ? "hit" : ""} /></u>
                <small>{d.d.slice(0, 1)}</small>
              </div>
            ))}
            <i className="wk10-goal" style={{ ["--g" as string]: goal / max }}><span>Goal {goal}</span></i>
          </div>
        </section>
        <a className="c10 c10-link" href={`${B}/progress`}>
          <div className="c10-head"><h3>Last mock</h3><I n="chev" size={18} /></div>
          <p className="big10">{last.score}<small>/180</small></p>
          <p className="c10-note"><b className="up">+{last.score - before.score}</b> on the one before</p>
        </a>
      </div>

      <section className="c10">
        <div className="c10-head"><h3>Subjects</h3><a className="c10-more" href={`${B}/practice`}>Practice<I n="chev" size={16} /></a></div>
        <ul className="sub10">
          {subjectList.map((s) => {
            const m = mine[s.name];
            return (
              <li key={s.name}>
                <a href={`${B}/practice?subject=${encodeURIComponent(s.name)}`} style={{ ["--t" as string]: s.tone, ["--s" as string]: s.solid }}>
                  <span className="sub10-mark"><SubjectMark subject={s.name} size={20} /></span>
                  <span className="sub10-name"><b>{s.short}</b><small>{Math.round(m.seen * 100)}% of the bank done</small></span>
                  <span className="sub10-bar"><s style={{ ["--w" as string]: m.seen }} /></span>
                  <span className="sub10-pct">{Math.round(m.right * 100)}%<small>right</small></span>
                </a>
              </li>
            );
          })}
        </ul>
      </section>

      <a className="free10" href={`${B}/plans`}>
        <span><b>68 of 100</b> free questions left</span>
        <span className="free10-go">See plans<I n="chev" size={16} /></span>
      </a>
    </Frame>
  );
}
