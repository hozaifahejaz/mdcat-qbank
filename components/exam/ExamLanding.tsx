import Ahead, { AheadReading } from "@/components/Ahead";
import { PublicFooter, PublicNav } from "@/components/public/Frame";
import { ExamMark, SubjectMark } from "@/components/Marks";
import Plans from "@/components/landing/Plans";
import { crumbData, faqData, ld } from "@/lib/public";
import { signupHref } from "@/lib/exams";

/* One page per test (/mdcat, /nums-mdcat, /aku-test), built 2026-12-01 in the home page's style: a centred hero for
   that test, its paper drawn one square per question, its subjects and chapters, anything only that test needs, the
   plans and its FAQ. No trail of links on screen (the trail stays in the page data for search engines). Styles are
   in app/exam.css (xe-*) on top of the home page's home.css (hm-*). The page has no script of its own (data-plain). */

export type Part = { subject: string; count: number };
export type ExamPageData = {
  exam: "mdcat" | "nums" | "aku";
  path: string;
  name: string;
  kicker: string;
  h1: [string, string];
  lede: string;
  second: { label: string; href: string };
  stats: { b: string; s: string }[];
  paper: { title: [string, string]; groups: { label?: string; note?: string; parts: Part[] }[]; facts: { b: string; s: string }[] };
  subjects: { title: [string, string]; list: { name: string; inPaper?: number; href?: string; total?: string; chapters: { name: string; href?: string }[] }[]; unit?: [string, string] };
  extra?: React.ReactNode;
  faqs: { q: string; a: string }[];
  note: React.ReactNode;
};

export const colours: Record<string, string> = {
  Biology: "#11804a", Chemistry: "#2f55f0", Physics: "#b06a00", English: "#8a63ff", "Logical Reasoning": "#c9a400", Mathematics: "#0f9fb5",
};
const c = (s: string) => colours[s] ?? "var(--x-mute)";

export const Arrow = () => (
  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6" /></svg>
);

export default function ExamLanding({ d }: { d: ExamPageData }) {
  const start = (then?: string) => signupHref({ area: "medical", exam: d.exam, then });
  const total = d.paper.groups.reduce((n, g) => n + g.parts.reduce((m, p) => m + p.count, 0), 0);
  const legend = d.paper.groups.flatMap((g) => g.parts).reduce<Part[]>((acc, p) => {
    const had = acc.find((x) => x.subject === p.subject);
    if (had) had.count += p.count; else acc.push({ ...p });
    return acc;
  }, []);
  const [one, many] = d.subjects.unit ?? ["chapter", "chapters"];
  const trail = [{ name: "Home", href: "/" }, { name: d.name, href: d.path }];

  return (
    <div className="x3 hm xe" id="top" data-plain="1">
      <PublicNav start={start()} />

      <header className="hm-hero">
        <div className="x3-wrap hm-herowrap">
          <span className="xe-mark"><ExamMark id={d.exam} size={30} /></span>
          <p className="hm-kicker">{d.kicker}</p>
          <h1>{d.h1[0]}<br /><span>{d.h1[1]}</span></h1>
          <p className="hm-lede">{d.lede}</p>
          <div className="hm-ctas">
            <a className="x3-btn x3-blue x3-big" href={start()}>Start free</a>
            <a className="x3-btn hm-ghost x3-big" href={d.second.href}>{d.second.label}</a>
          </div>
          <small className="hm-proof">100 questions free. No card needed.</small>
          <ul className="hm-stats">
            {d.stats.map((s) => <li key={s.s}><b>{s.b}</b><span>{s.s}</span></li>)}
          </ul>
        </div>
        <svg className="hm-waves" viewBox="0 0 1440 200" preserveAspectRatio="none" aria-hidden="true">
          <path d="M0 120 C 200 80 340 40 520 60 S 820 150 1000 110 S 1280 30 1440 60" />
          <path d="M0 150 C 220 120 360 90 540 105 S 840 180 1020 145 S 1290 80 1440 105" />
          <path d="M0 185 C 240 165 380 140 560 150 S 860 200 1040 180 S 1300 130 1440 150" />
        </svg>
      </header>

      <main>
        <section id="paper" className="x3-sec">
          <div className="x3-wrap">
            <div className="x3-head">
              <h2>{d.paper.title[0]}<br /><span className="mute">{d.paper.title[1]}</span></h2>
            </div>
            <div className="xe-paper">
              <div className="xe-sheet">
                {d.paper.groups.map((g, k) => (
                  <div key={k} className="xe-group">
                    {g.label && <p className="xe-glabel"><b>{g.label}</b>{g.note && <span>{g.note}</span>}</p>}
                    <div className="xe-squares" aria-hidden="true">
                      {g.parts.flatMap((p) => Array.from({ length: p.count }, (_, i) => <i key={`${p.subject}${i}`} style={{ background: c(p.subject) }} />))}
                    </div>
                  </div>
                ))}
                <p className="xe-sheetnote">One square for each of the {total} questions.</p>
              </div>
              <div className="xe-side">
                <ul className="xe-legend">
                  {legend.map((p) => (
                    <li key={p.subject} style={{ ["--c" as string]: c(p.subject) }}>
                      <i aria-hidden="true" /><span>{p.subject}</span><b>{p.count}</b>
                    </li>
                  ))}
                </ul>
                <dl className="xe-facts">
                  {d.paper.facts.map((f) => <div key={f.s}><dt>{f.b}</dt><dd>{f.s}</dd></div>)}
                </dl>
              </div>
            </div>
          </div>
        </section>

        <section id="chapters" className="x3-sec xe-tint">
          <div className="x3-wrap">
            <div className="x3-head">
              <h2>{d.subjects.title[0]}<br /><span className="mute">{d.subjects.title[1]}</span></h2>
            </div>
            <div className="xe-subjects">
              {d.subjects.list.map((s, i) => (
                <details key={s.name} className="xe-subject" open={i === 0} style={{ ["--c" as string]: c(s.name) }}>
                  <summary>
                    <span className="xe-smark"><SubjectMark subject={s.name} size={20} /></span>
                    <span className="xe-sname"><b>{s.name}</b><small>{s.chapters.length} {s.chapters.length === 1 ? one : many}{s.total ? ` · ${s.total} MCQs` : ""}</small></span>
                    {s.inPaper !== undefined && <span className="xe-sin"><b>{s.inPaper}</b><small>in the paper</small></span>}
                    <i aria-hidden="true" />
                  </summary>
                  <ol>
                    {s.chapters.map((ch, j) => (
                      <li key={ch.name}><span>{j + 1}</span>{ch.href ? <a href={ch.href}>{ch.name}</a> : ch.name}</li>
                    ))}
                  </ol>
                  {s.href && <a className="xe-slink" href={s.href}>All {s.name} MCQs<Arrow /></a>}
                </details>
              ))}
            </div>
          </div>
        </section>

        {d.extra}

        <section id="pricing" className="x3-sec">
          <div className="x3-wrap">
            <div className="x3-head">
              <h2>Pricing</h2>
            </div>
            <Plans href={{ free: start(), month: start("/checkout?plan=monthly"), three: start("/checkout?plan=season") }} />
          </div>
        </section>

        <section id="faq" className="x3-sec">
          <div className="x3-wrap x3-faqwrap">
            <div className="x3-head">
              <h2>{d.name},<br /><span className="mute">answered.</span></h2>
            </div>
            <div className="x3-faq">
              {d.faqs.map((f, i) => (
                <details key={f.q} className="x3-card" open={i === 0}>
                  <summary>{f.q}<i aria-hidden="true" /></summary>
                  <p>{f.a}</p>
                </details>
              ))}
            </div>
            <p className="xe-note">{d.note}</p>
          </div>
        </section>
      </main>

      <PublicFooter />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(d.faqs))} />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(crumbData(trail))} />
      <Ahead />
      <AheadReading />
    </div>
  );
}

/* A list of links in the tests-list style: a title, a line under it and an arrow. */
export function LinkRows({ title, rows }: { title: [string, string]; rows: { t: string; s: string; href: string }[] }) {
  return (
    <section className="x3-sec">
      <div className="x3-wrap">
        <div className="x3-head">
          <h2>{title[0]}<br /><span className="mute">{title[1]}</span></h2>
        </div>
        <ul className="xe-links">
          {rows.map((r) => (
            <li key={r.href}><a href={r.href}><span><b>{r.t}</b><small>{r.s}</small></span><Arrow /></a></li>
          ))}
        </ul>
      </div>
    </section>
  );
}
