import type { Metadata } from "next";
import Ahead, { AheadReading } from "@/components/Ahead";
import { PublicFooter } from "@/components/public/Frame";
import Plans from "@/components/landing/Plans";
import { startHref } from "@/lib/exams";
import { PublicNav } from "@/components/public/Frame";
import DeletedNote from "@/components/public/DeletedNote";
import { abs, bankSize, data, faqData, ld, round } from "@/lib/public";
import { hoursText, mockFormats, MOCKS, site } from "@/lib/site";
import { medicalFaqs } from "@/lib/area-pages";
import "./landing-new.css";
import "./landing-hero.css";
import "./landing-areas.css";
import "./home.css";

/* The landing page: experiment 8's "I'm preparing for ___" hero (no cards under it), then the tests as one list, pricing
   in one joined block with the ways to pay under it, one section for the coming apps, and the FAQ. Styles for the
   list, pricing and apps are in home.css under .hm (2026-12-01). */
export const metadata: Metadata = {
  title: { absolute: `${site.name}: MDCAT MCQs, Past Papers and Mocks` },
  description: "MDCAT preparation: chapter-wise MCQs with full explanations, solved past papers 2008 to 2026, timed mocks and merit calculators. NUMS and AKU too.",
  alternates: { canonical: "/" },
  robots: { "max-image-preview": "large", "max-snippet": -1 },
};

const faqs = medicalFaqs();

const mcqs = (id: keyof typeof mockFormats) => mockFormats[id].split.reduce((n, s) => n + s.count, 0);

/* The tests, one row each: the body's logo, who sets it, the paper, and how many questions its bank holds.
   Logos are 160px WebP in public/logos (MDCAT shows PMDC, FSc shows the Federal Board). */
const exams = [
  { id: "mdcat", logo: "pmdc", name: "MDCAT", by: "Set by PMDC", paper: `${mcqs("mdcat")} MCQs · ${hoursText(mockFormats.mdcat.minutes)}`, count: round(data.banks.mdcat ?? 0), href: "/mdcat" },
  { id: "nums", logo: "nums", name: "NUMS MDCAT", by: "Set by NUMS", paper: `${mcqs("nums")} MCQs · ${hoursText(mockFormats.nums.minutes)}`, count: round(data.banks.nums ?? 0), href: "/nums-mdcat" },
  { id: "aku", logo: "aku", name: "AKU test", by: "Aga Khan University", paper: `${mcqs("aku")} MCQs · ${hoursText(mockFormats.aku.minutes)}`, count: round(data.banks.aku ?? 0), href: "/aku-test" },
  { id: "fsc1", logo: "fbise", name: "FSc Pre-Medical", by: "Part 1 and Part 2", paper: "Chapter by chapter", count: round((data.banks.fsc1 ?? 0) + (data.banks.fsc2 ?? 0)), href: "/mdcat/syllabus" },
];

/* Free study pages, one tap from the home page: what students come back for most. */
const free = [
  { href: "/mdcat/past-papers", b: "Past papers", s: "Solved, 2008 to 2026" },
  { href: "/mdcat/mock-test", b: "Free mock test", s: "Timed, like the real paper" },
  { href: "/mdcat/biology", b: "Chapter MCQs", s: "Every chapter, with answers" },
  { href: "/mdcat/aggregate-calculator", b: "Aggregate calculator", s: "Your merit in a minute" },
  { href: "/mdcat/merit-list", b: "Merit lists", s: "Closing merit by college" },
  { href: "/mdcat/syllabus", b: "Syllabus", s: "Every chapter, by weight" },
];

const Arrow = () => (
  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6" /></svg>
);
const Android = () => (
  <svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M17.6 9.48l1.84-3.18a.38.38 0 0 0-.66-.38l-1.86 3.23A11.4 11.4 0 0 0 12 8.2c-1.77 0-3.43.38-4.92 1L5.22 5.92a.38.38 0 0 0-.66.38L6.4 9.48A10.8 10.8 0 0 0 1 18h22a10.8 10.8 0 0 0-5.4-8.52ZM7 15.25A1.25 1.25 0 1 1 7 12.75a1.25 1.25 0 0 1 0 2.5Zm10 0a1.25 1.25 0 1 1 0-2.5 1.25 1.25 0 0 1 0 2.5Z" /></svg>
);
const Apple = () => (
  <svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M16.37 12.6c-.02-2.3 1.88-3.4 1.96-3.46-1.07-1.56-2.73-1.78-3.32-1.8-1.41-.14-2.76.83-3.48.83-.72 0-1.82-.81-3-.79-1.54.02-2.96.9-3.76 2.27-1.6 2.78-.41 6.9 1.15 9.15.76 1.1 1.67 2.34 2.86 2.3 1.15-.05 1.58-.74 2.97-.74 1.38 0 1.77.74 2.98.72 1.23-.02 2.01-1.12 2.76-2.23.87-1.28 1.23-2.52 1.25-2.58-.03-.01-2.4-.92-2.42-3.65ZM14.1 5.84c.63-.77 1.06-1.83.94-2.89-.91.04-2.01.61-2.66 1.37-.58.67-1.1 1.76-.96 2.8 1.01.08 2.05-.52 2.68-1.28Z" /></svg>
);

/* Who the site is, in the form search engines read: the organisation and the website. */
const who = {
  "@context": "https://schema.org",
  "@graph": [
    {
      "@type": "EducationalOrganization", "@id": `${site.url}/#org`, name: site.name, alternateName: "MarkhorPrep", url: `${site.url}/`, logo: abs("/icons/icon-512.png"), email: site.supportEmail, areaServed: "PK",
      description: `${site.name} is an online question bank for Pakistani medical entry tests, with ${bankSize} original MCQs for the MDCAT, NUMS MDCAT and AKU test, a full explanation on every question, timed mocks and past papers.`,
    },
    { "@type": "WebSite", "@id": `${site.url}/#site`, name: site.name, alternateName: ["MarkhorPrep", "Markhor Prep MDCAT", "markhorprep.com"], url: `${site.url}/`, inLanguage: "en", publisher: { "@id": `${site.url}/#org` } },
  ],
};

export default function Home() {
  return (
    <div className="x3 x4 x8 hm" id="top">
      <PublicNav home="#top" />
      <DeletedNote />

      <header className="hm-hero">
        <div className="x3-wrap hm-herowrap">
          <p className="hm-kicker">Question bank for MDCAT, NUMS and AKU</p>
          <h1>I&apos;m preparing for{" "}<br /><span>MDCAT</span></h1>
          <p className="hm-lede">Original MCQs with a full explanation on every one, and timed mocks built like the real paper.</p>
          <div className="hm-ctas">
            <a className="x3-btn x3-blue x3-big" href={startHref("medical")}>Start free</a>
            <a className="x3-btn hm-ghost x3-big" href="#exams">See the tests</a>
          </div>
          <small className="hm-proof"><span data-nosnippet>100 questions free. No card needed.</span></small>
          <ul className="hm-stats">
            <li><b>{bankSize}</b> <span>MCQs</span></li>
            <li><b>6</b> <span>subjects</span></li>
            <li><b>{MOCKS * 3}</b> <span>full mocks</span></li>
            <li><b>Past papers</b> <span>included</span></li>
          </ul>
        </div>
        <svg className="hm-waves" viewBox="0 0 1440 200" preserveAspectRatio="none" aria-hidden="true">
          <path d="M0 120 C 200 80 340 40 520 60 S 820 150 1000 110 S 1280 30 1440 60" />
          <path d="M0 150 C 220 120 360 90 540 105 S 840 180 1020 145 S 1290 80 1440 105" />
          <path d="M0 185 C 240 165 380 140 560 150 S 860 200 1040 180 S 1300 130 1440 150" />
        </svg>
      </header>

      <main>
        <section id="exams" className="x3-sec">
          <div className="x3-wrap">
            <div className="x3-head">
              <h2>One bank.<br /><span className="mute">Four tests.</span></h2>
            </div>
            <ul className="hm-exams">
              {exams.map((e) => (
                <li key={e.id}>
                  <a href={e.href}>
                    <span className="hm-emark"><img src={`/logos/${e.logo}.webp`} alt="" width={40} height={40} loading="lazy" decoding="async" /></span>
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

        <section id="free" className="x3-sec">
          <div className="x3-wrap">
            <div className="x3-head">
              <h2>Free to use.<br /><span className="mute">No sign-up needed.</span></h2>
            </div>
            <ul className="hm-free">
              {free.map((f) => <li key={f.href}><a href={f.href}><b>{f.b}</b> <span>{f.s}</span></a></li>)}
            </ul>
          </div>
        </section>

        <section id="pricing" className="x3-sec">
          <div className="x3-wrap">
            <div className="x3-head">
              <h2>Pricing</h2>
            </div>
            <Plans href={{ free: startHref("medical"), month: startHref("medical", "/checkout?plan=monthly"), three: startHref("medical", "/checkout?plan=season") }} />
          </div>
        </section>

        <section id="apps" className="x3-sec">
          <div className="x3-wrap">
            <div className="x3-head">
              <h2>Practice anywhere.<br /><span className="mute">Apps on the way.</span></h2>
            </div>
            <div className="hm-apps">
              <div className="hm-app"><span className="hm-appmark"><Android /></span><span><b>Android</b><small>Coming soon</small></span></div>
              <div className="hm-app"><span className="hm-appmark"><Apple /></span><span><b>iPhone and iPad</b><small>Coming soon</small></span></div>
            </div>
            <p className="hm-pay">Until then, the site works in any phone browser.</p>
          </div>
        </section>

        <section id="faq" className="x3-sec">
          <div className="x3-wrap x3-faqwrap">
            <div className="x3-head">
              <h2>Questions,<br /><span className="mute">answered.</span></h2>
            </div>
            <div className="x3-faq">
              {faqs.map((f, i) => (
                <details key={f.q} className="x3-card" open={i === 0}>
                  <summary>{f.q}<i aria-hidden="true" /></summary>
                  <p>{f.a}</p>
                </details>
              ))}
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
