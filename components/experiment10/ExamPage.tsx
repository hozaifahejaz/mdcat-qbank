import { ExamMark, SubjectMark } from "@/components/Marks";
import I from "./I";
import Try from "./Try";
import { Bar, End, Faq, Foot } from "./Public";
import { B, exams, subjectList, type ExamInfo } from "./data";
import { tracks } from "@/lib/catalogue";

/* Experiment 10, one exam's page: what the paper looks like, what you can practice, one question to try, and the
   other two tests that come in the same plan. The three exams switch with tabs under the bar. */
const sample = tracks.find((t) => t.id === "medical")!.sample;
const fmt = (n: number) => `${(Math.floor(n / 100) * 100).toLocaleString("en-GB")}+`;

export default function ExamPage({ e, faqs }: { e: ExamInfo; faqs: { q: string; a: string }[] }) {
  const total = e.pattern?.parts.reduce((n, p) => n + p.n, 0) ?? 0;
  const subs = e.id === "nums" ? subjectList.filter((s) => s.name !== "Logical Reasoning") : subjectList;
  return (
    <div className="l10">
      <Bar at="exams" />
      <nav className="tabs10" aria-label="Exams">
        <div className="w10 tabs10-in">
          {Object.values(exams).map((x) => (
            <a key={x.id} href={`${B}/${x.id}`} aria-current={x.id === e.id ? "page" : undefined}><ExamMark id={x.id} size={18} />{x.name}</a>
          ))}
        </div>
      </nav>

      <main>
        <section className="xh10">
          <div className="w10 xh10-in">
            <div>
              <p className="ph10-kick">{e.body}</p>
              <h1>{e.name} practice</h1>
              <p className="ph10-lead">{e.lead}</p>
              <div className="hero10-cta">
                <a className="b10 b10-blue b10-big" href={`${B}/signin`}>Start free<I n="arrow" size={18} w={2.2} /></a>
                <span>100 questions free. No card needed.</span>
              </div>
              <ul className="facts10">
                <li><b>{fmt(e.bank)}</b><span>questions</span></li>
                <li><b>100%</b><span>explained</span></li>
                <li><b>{subs.length}</b><span>subjects</span></li>
              </ul>
            </div>

            <div className="paper10">
              <div className="paper10-top">
                <span className="paper10-mark"><ExamMark id={e.id} size={24} /></span>
                <div><b>The paper</b><small>{e.pattern?.summary ?? "Science, English and reasoning"}</small></div>
              </div>
              {e.pattern ? (
                <>
                  <div className="paper10-bar" role="img" aria-label={e.pattern.parts.map((p) => `${p.name} ${p.n}`).join(", ")}>
                    {e.pattern.parts.map((p) => <span key={p.name} style={{ flex: p.n, background: p.solid }} />)}
                  </div>
                  <ul className="paper10-list">
                    {e.pattern.parts.map((p) => (
                      <li key={p.name}><i style={{ background: p.solid }} />{p.name}<b>{p.n}</b><small>{Math.round((p.n / total) * 100)}%</small></li>
                    ))}
                  </ul>
                </>
              ) : (
                <ul className="paper10-list">
                  {subs.map((s) => <li key={s.name}><i style={{ background: s.solid }} />{s.short}<b /><small /></li>)}
                </ul>
              )}
              <p className="paper10-note">{e.sitting}</p>
            </div>
          </div>
        </section>

        <section className="s10">
          <div className="w10">
            <h2 className="h10">What you can practice</h2>
            <div className="subs10">
              {subs.map((s) => (
                <div key={s.name} className="subs10-card" style={{ ["--t" as string]: s.tone, ["--s" as string]: s.solid }}>
                  <div className="subs10-head">
                    <span className="sub10-mark"><SubjectMark subject={s.name} size={20} /></span>
                    <div><b>{s.short}</b><small>{fmt(s.total)} questions · {s.chapters.length} chapters</small></div>
                  </div>
                  <ul>
                    {s.chapters.slice(0, 4).map((c) => <li key={c}>{c}</li>)}
                    {s.chapters.length > 4 && <li className="more">+{s.chapters.length - 4} more</li>}
                  </ul>
                </div>
              ))}
            </div>
          </div>
        </section>

        <section className="s10">
          <div className="w10 trysec10">
            <div>
              <h2 className="h10">Try one</h2>
              <p className="subh10">Every question has an explanation like this, for the right answer and each wrong one.</p>
            </div>
            <Try q={sample} exam={e.name} />
          </div>
        </section>

        <section className="s10">
          <div className="w10">
            <h2 className="h10">In the same plan</h2>
            <div className="also10">
              {e.also.map((id) => {
                const x = exams[id];
                return (
                  <a key={id} href={`${B}/${id}`}>
                    <span className="paper10-mark"><ExamMark id={id} size={22} /></span>
                    <span className="also10-txt"><b>{x.name}</b><small>{x.pattern?.summary ?? "Science, English and reasoning"}</small></span>
                    <em>Included</em>
                  </a>
                );
              })}
            </div>
          </div>
        </section>

        <Faq items={faqs} />
        <End title={`Start ${e.short} practice free.`} />
      </main>
      <Foot />
    </div>
  );
}
