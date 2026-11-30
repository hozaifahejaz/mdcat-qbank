import type { Metadata } from "next";
import Logo from "@/components/Logo";
import Ahead, { AheadReading } from "@/components/Ahead";
import ThemeToggle from "@/components/ThemeToggle";
import { PublicFooter } from "@/components/public/Frame";
import Experience from "@/components/experiment4/Experience";
import { ExamProvider } from "@/components/experiment4/ExamState";
import Pricing from "@/components/experiment8/Pricing";
import AppStory from "@/components/experiment8/AppStory";
import Orbit from "@/components/experiment8/Orbit";
import HeroIcons from "@/components/experiment8/HeroIcons";
import ExamCards from "@/components/landing/ExamCards";
import { abs, bankSize, data, faqData, ld, round, subjects as subjectPages } from "@/lib/public";
import { areaHref } from "@/lib/area-slugs";
import { site } from "@/lib/site";
import { medicalFaqs } from "@/lib/area-pages";
import "./landing-new.css";
import "./landing-hero.css";
import "./landing-story.css";
import "./landing-areas.css";
import "./landing-exams.css";

/* The landing page (from experiment 8): the "I'm preparing for ___" hero with the exam cards under it, the
   subjects orbit, pricing and the app walkthrough, each following the area picked in the hero, then the FAQ. Anything
   not open yet (tests, and every area but pre-medical) says "Coming soon". */
export const metadata: Metadata = { alternates: { canonical: "/" } };

const faqs = medicalFaqs();

/* The exam cards under the hero: who sets each test and how many questions its bank holds. */
const exams = [
  { id: "mdcat", mark: "mdcat", name: "MDCAT", by: "Set by PMDC", count: round(data.banks.mdcat ?? 0), href: "/mdcat", colour: "#11804a" },
  { id: "nums", mark: "nums", name: "NUMS MDCAT", by: "Set by NUMS", count: round(data.banks.nums ?? 0), href: "/nums-mdcat", colour: "#2445ff" },
  { id: "aku", mark: "aku", name: "AKU test", by: "Aga Khan University", count: round(data.banks.aku ?? 0), href: "/aku-test", colour: "#b06a00" },
  { id: "fsc", mark: "fsc1", name: "FSc Pre-Medical", by: "Part 1 and Part 2", count: round((data.banks.fsc1 ?? 0) + (data.banks.fsc2 ?? 0)), href: areaHref("medical"), colour: "#8a63ff" },
];

/* The five subjects in the orbit: each links to its MCQ page and shows how many questions it has. */
const counts = subjectPages.map((x) => ({ name: x.name, href: `/mdcat/${x.slug}`, count: round(x.total) }));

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
    <div className="x3 x4 x8" id="top">
      <ExamProvider>
      <nav className="x3-nav">
        <div className="x3-wrap x3-navin">
          <Logo href="#top" size={22} />
          <ul>
            <li><a href="#subjects">Subjects</a></li>
            <li><a href="#pricing">Pricing</a></li>
            <li><a href="#app">App</a></li>
            <li><a href="#faq">FAQ</a></li>
          </ul>
          <div className="x3-navend">
            <ThemeToggle />
            <a className="x3-signin" href="/signin">Sign in</a>
            <a className="x3-btn x3-dark" href="/signup">Start free</a>
          </div>
        </div>
      </nav>

      <div className="x8-herowrap">
        <HeroIcons />
        <Experience soon cards={<ExamCards exams={exams} />} />
      </div>

      <main>
        <section id="subjects" className="x3-sec x3-grid">
          <div className="x3-wrap">
            <div className="x3-head">
              <h2>Every subject.<br />One bank.</h2>
            </div>
            <Orbit soon counts={counts} links={
              <p className="x8-syllabus">
                <a className="x4-more" href="/mdcat/syllabus">See the full syllabus<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6" /></svg></a>
              </p>
            } />
          </div>
        </section>

        <Pricing payments={site.payments} soon />

        <AppStory />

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

      </ExamProvider>
      <PublicFooter home="#top" />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(who)} />
      <Ahead />
      <AheadReading />
    </div>
  );
}
