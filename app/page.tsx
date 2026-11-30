import type { Metadata } from "next";
import Ahead, { AheadReading } from "@/components/Ahead";
import { PublicFooter, PublicNav } from "@/components/public/Frame";
import { Markhor } from "@/components/Logo";
import { ExamMark, SubjectMark } from "@/components/Marks";
import { abs, bankSize, data, faqData, ld, round, subjects as subjectPages } from "@/lib/public";
import { hoursText, mockFormats, prices, site } from "@/lib/site";
import { trackPages } from "@/lib/track-pages";
import { startHref } from "@/lib/exams";
import { medicalFaqs } from "@/lib/area-pages";
import "./landing-new.css";
import "./home.css";

/* The home page, rethought from scratch (2026-11-30): one centred hero, a grid of four things the bank does, the
   tests as a plain list, pricing in one joined block, the FAQ and a closing call. Same palette as before (.x3 tokens
   in landing-new.css); everything new is scoped under .hm in home.css. No fades: nothing animates in. */
export const metadata: Metadata = { alternates: { canonical: "/" } };

const faqs = medicalFaqs();
const page = trackPages.medical;
const rs = (n: number) => n.toLocaleString("en-GB");
const save = Math.round((1 - page.price.three / (page.price.month * 3)) * 100);

const mcqs = (id: keyof typeof mockFormats) => mockFormats[id].split.reduce((n, s) => n + s.count, 0);

/* The tests, one row each: who sets it, the paper, and how many questions its bank holds. */
const exams = [
  { id: "mdcat", name: "MDCAT", by: "Set by PMDC", paper: `${mcqs("mdcat")} MCQs · ${hoursText(mockFormats.mdcat.minutes)}`, count: round(data.banks.mdcat ?? 0), href: "/mdcat" },
  { id: "nums", name: "NUMS MDCAT", by: "Set by NUMS", paper: `${mcqs("nums")} MCQs · ${hoursText(mockFormats.nums.minutes)}`, count: round(data.banks.nums ?? 0), href: "/nums-mdcat" },
  { id: "aku", name: "AKU test", by: "Aga Khan University", paper: `${mcqs("aku")} MCQs · ${hoursText(mockFormats.aku.minutes)}`, count: round(data.banks.aku ?? 0), href: "/aku-test" },
  { id: "fsc1", name: "FSc Pre-Medical", by: "Part 1 and Part 2", paper: "Chapter by chapter", count: round((data.banks.fsc1 ?? 0) + (data.banks.fsc2 ?? 0)), href: "/mdcat/syllabus" },
];

/* Subject bars: each bar's length follows its share of the biggest subject. */
const colours: Record<string, string> = { Biology: "#11804a", Chemistry: "#2f55f0", Physics: "#b06a00", English: "#8a63ff", "Logical Reasoning": "#c9a400" };
const most = Math.max(...subjectPages.map((s) => s.total));
const bars = subjectPages.map((s) => ({ name: s.name, href: `/mdcat/${s.slug}`, count: round(s.total), w: Math.max(14, Math.round((s.total / most) * 100)), c: colours[s.name] ?? "var(--x-ink)" }));

/* One real question from the bank (lib/public-data.json, Biology), shown as it appears in practice. */
const sample = {
  stem: "Which of these is a globular protein?",
  options: ["Keratin", "Collagen", "Fibrin", "Haemoglobin"],
  answer: 3,
  why: "Haemoglobin is compact and soluble, and carries oxygen.",
  not: "Keratin is a fibrous protein of hair and nails.",
};

const Arrow = () => (
  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6" /></svg>
);
const Check = () => (
  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12.5l4.5 4.5L19 7.5" /></svg>
);

/* The ridge behind the hero and the closing panel: three thin lines of hills, the markhor on the top one. */
function Ridge({ goat = true }: { goat?: boolean }) {
  return (
    <div className="hm-ridge" aria-hidden="true">
      <svg viewBox="0 0 1440 260" preserveAspectRatio="none">
        <path d="M0 210 L180 150 L300 185 L470 95 L590 150 L720 60 L850 140 L980 105 L1120 170 L1260 120 L1440 180" />
        <path d="M0 235 L150 195 L320 220 L520 160 L700 205 L880 170 L1060 215 L1240 175 L1440 215" />
        <path d="M0 258 L240 238 L480 250 L760 232 L1040 250 L1300 236 L1440 246" />
      </svg>
      {goat && <span className="hm-goat"><Markhor height={30} /></span>}
    </div>
  );
}

/* Who the site is, in the form search engines read: the organisation and the website. */
const who = {
  "@context": "https://schema.org",
  "@graph": [
    {
      "@type": "EducationalOrganization", "@id": `${site.url}/#org`, name: site.name, url: site.url, logo: abs("/icons/icon-512.png"), email: site.supportEmail, areaServed: "PK",
      description: `${site.name} is an online question bank for Pakistani medical entry tests, with ${bankSize} original MCQs for the MDCAT, NUMS MDCAT and AKU test, a full explanation on every question, timed mocks and past papers.`,
    },
    { "@type": "WebSite", "@id": `${site.url}/#site`, name: site.name, url: site.url, inLanguage: "en", publisher: { "@id": `${site.url}/#org` } },
  ],
};

export default function Home() {
  return (
    <div className="x3 hm" id="top">
      <PublicNav home="#top" />

      <header className="hm-hero">
        <div className="hm-dots" aria-hidden="true" />
        <div className="x3-wrap hm-herowrap">
          <p className="hm-pill"><i aria-hidden="true" />MDCAT · NUMS · AKU · FSc</p>
          <h1>Every MCQ.<br /><span>Every reason.</span></h1>
          <p className="hm-lede">{bankSize} original questions for medical college entry tests, each showing why the answer is right and why the rest aren&apos;t.</p>
          <div className="hm-ctas">
            <a className="x3-btn x3-blue x3-big" href={startHref("medical")}>Start free</a>
            <a className="x3-btn hm-ghost x3-big" href="#exams">See the tests</a>
          </div>
          <small className="hm-proof">100 questions free. No card needed.</small>
        </div>
        <Ridge />
      </header>

      <section className="hm-facts" aria-label="At a glance">
        <ul className="x3-wrap">
          <li><b>{bankSize}</b><span>original MCQs</span></li>
          <li><b>5</b><span>subjects</span></li>
          <li><b>{mcqs("mdcat")}</b><span>MCQ timed mocks</span></li>
          <li><b>2026</b><span>UHS past paper</span></li>
        </ul>
      </section>

      <main>
        <section id="how" className="hm-sec">
          <div className="x3-wrap">
            <h2 className="hm-h2">Built for the way<br /><span>the paper is marked.</span></h2>
            <div className="hm-bento">
              <article className="hm-tile hm-t-why">
                <div className="hm-tt"><h3>Every option, explained.</h3><p>Not just the answer. Why each wrong one is wrong.</p></div>
                <div className="hm-q" aria-hidden="true">
                  <span className="hm-qtag"><SubjectMark subject="Biology" size={14} />Biology · Biomolecules</span>
                  <p className="hm-qstem">{sample.stem}</p>
                  <ol>
                    {sample.options.map((o, i) => (
                      <li key={o} className={i === sample.answer ? "ok" : i === 0 ? "no" : ""}><em>{"ABCD"[i]}</em>{o}</li>
                    ))}
                  </ol>
                  <div className="hm-qwhy">
                    <p><b className="ok">D is right.</b> {sample.why}</p>
                    <p><b className="no">Not A.</b> {sample.not}</p>
                  </div>
                </div>
              </article>

              <article className="hm-tile hm-t-mock">
                <div className="hm-tt"><h3>The real paper, timed.</h3><p>Same count, same clock as the day.</p></div>
                <div className="hm-clock" aria-hidden="true">
                  <svg viewBox="0 0 120 120"><circle cx="60" cy="60" r="52" /><circle className="arc" cx="60" cy="60" r="52" pathLength={100} /></svg>
                  <span><b>{mcqs("mdcat")}</b><small>MCQs</small></span>
                </div>
                <ul className="hm-formats">
                  {(["mdcat", "nums", "aku"] as const).map((id) => (
                    <li key={id}><span>{mockFormats[id].label}</span><span>{mcqs(id)} MCQs</span><span>{hoursText(mockFormats[id].minutes)}</span></li>
                  ))}
                </ul>
              </article>

              <article className="hm-tile hm-t-miss">
                <div className="hm-tt"><h3>Mistakes come back.</h3><p>Every wrong answer waits until you get it right.</p></div>
                <div className="hm-stack" aria-hidden="true">
                  <span><i />Krebs cycle enzymes<em>Retry</em></span>
                  <span><i />Secondary alcohols<em>Retry</em></span>
                  <span className="done"><i />Heat of vaporisation<em>Cleared</em></span>
                </div>
              </article>

              <article className="hm-tile hm-t-syl">
                <div className="hm-tt"><h3>Filed by syllabus chapter.</h3><p>Questions mapped to the MDCAT, NUMS and AKU syllabi.</p></div>
                <ul className="hm-bars">
                  {bars.map((b) => (
                    <li key={b.name} style={{ ["--c" as string]: b.c, ["--w" as string]: `${b.w}%` }}>
                      <a href={b.href}>
                        <span className="hm-bname"><span className="hm-bmark"><SubjectMark subject={b.name} size={14} /></span>{b.name}</span>
                        <span className="hm-btrack"><i /></span>
                        <span className="hm-bcount">{b.count}</span>
                      </a>
                    </li>
                  ))}
                </ul>
                <a className="hm-link" href="/mdcat/syllabus">See the full syllabus<Arrow /></a>
              </article>
            </div>
          </div>
        </section>

        <section id="exams" className="hm-sec hm-sec-tint">
          <div className="x3-wrap hm-split">
            <div className="hm-side">
              <h2 className="hm-h2">One bank.<br /><span>Four tests.</span></h2>
              <p>Pick the test you&apos;re sitting. Its chapters, mocks and past papers follow.</p>
            </div>
            <ul className="hm-exams">
              {exams.map((e) => (
                <li key={e.id}>
                  <a href={e.href}>
                    <span className="hm-emark"><ExamMark id={e.id} size={22} /></span>
                    <span className="hm-ename"><b>{e.name}</b><small>{e.by}</small></span>
                    <span className="hm-epaper">{e.paper}</span>
                    <span className="hm-ecount">{e.count}<small>MCQs</small></span>
                    <span className="hm-ego"><Arrow /></span>
                  </a>
                </li>
              ))}
            </ul>
          </div>
        </section>

        <section id="pricing" className="hm-sec">
          <div className="x3-wrap">
            <h2 className="hm-h2 hm-center">Simple pricing.<br /><span>Start free.</span></h2>
            <div className="hm-plans">
              <div className="hm-plan">
                <h3>Free</h3>
                <div className="hm-price"><small>Rs.</small>0</div>
                <p>Try it first.</p>
                <a className="x3-btn hm-ghost" href={startHref("medical")}>Start free</a>
                <ul>
                  <li><Check />100 free questions</li>
                  <li><Check />One mini mock</li>
                  <li><Check />Every answer explained</li>
                </ul>
              </div>
              <div className="hm-plan">
                <h3>1 month</h3>
                <div className="hm-price"><small>Rs.</small>{rs(page.price.month)}</div>
                <p>A last push before the paper.</p>
                <a className="x3-btn x3-dark" href={startHref("medical", "/checkout?plan=monthly")}>Get 1 month</a>
                <ul>
                  <li><Check />Every bank and mock</li>
                  <li><Check />30 days of full access</li>
                  <li><Check />Renew for {prices.renewOff}% less</li>
                </ul>
              </div>
              <div className="hm-plan best">
                <span className="hm-tag">Best value</span>
                <h3>3 months</h3>
                <div className="hm-price"><small>Rs.</small>{rs(page.price.three)}</div>
                <p>Rs. {rs(Math.round(page.price.three / 3))} a month{save > 0 ? `, ${save}% less` : ""}.</p>
                <a className="x3-btn x3-blue" href={startHref("medical", "/checkout?plan=season")}>Get 3 months</a>
                <ul>
                  {page.perks.map((p) => <li key={p}><Check />{p}</li>)}
                </ul>
              </div>
            </div>
            <p className="hm-pay">{site.payments ? "Pay by card, bank transfer, Raast, JazzCash or Easypaisa. Nothing renews by itself." : "Payments open soon. The free questions are open now."}</p>
          </div>
        </section>

        <section id="faq" className="hm-sec hm-sec-tint">
          <div className="x3-wrap hm-split">
            <div className="hm-side">
              <h2 className="hm-h2">Questions,<br /><span>answered.</span></h2>
              <p>Something else? <a className="hm-inline" href="/contact">Write to us</a>.</p>
            </div>
            <div className="hm-faq">
              {faqs.map((f) => (
                <details key={f.q}>
                  <summary>{f.q}<i aria-hidden="true" /></summary>
                  <p>{f.a}</p>
                </details>
              ))}
            </div>
          </div>
        </section>

        <section className="hm-sec hm-end">
          <div className="x3-wrap">
            <div className="hm-panel">
              <Ridge goat={false} />
              <h2>Start with 100<br />free questions.</h2>
              <p>Every one explained. No card needed.</p>
              <a className="x3-btn x3-white x3-big" href={startHref("medical")}>Start free</a>
            </div>
          </div>
        </section>
      </main>

      <PublicFooter home="#top" />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(who)} />
      <Ahead />
      <AheadReading />
    </div>
  );
}
