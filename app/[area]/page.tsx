import { notFound } from "next/navigation";
import Ahead, { AheadReading } from "@/components/Ahead";
import { PublicFooter, PublicNav } from "@/components/public/Frame";
import Experience from "@/components/experiment4/Experience";
import { ExamProvider } from "@/components/experiment4/ExamState";
import Pricing from "@/components/experiment8/Pricing";
import AppStory from "@/components/experiment8/AppStory";
import Orbit from "@/components/experiment8/Orbit";
import HeroIcons from "@/components/experiment8/HeroIcons";
import TryOne from "@/components/area/TryOne";
import { tracks } from "@/lib/catalogue";
import { areaBySlug, areaFaqs, areaMeta, areaSlugs } from "@/lib/area-pages";
import { faqData, ld, subjects as subjectPages } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import { site } from "@/lib/site";
import { startHref } from "@/lib/exams";
import "../landing-new.css";
import "../landing-hero.css";
import "../landing-story.css";
import "../landing-areas.css";
import "../landing-area-page.css";

/* One page per area (/pre-medical, /pre-engineering, /doctors, /law...): the home page's design pinned to that area,
   so everything on it is about that area alone. Its tests as admit tickets, one of its questions to try, its subjects,
   its prices and its own FAQ (plus the app walkthrough on pre-medical, whose screens it shows). An area that isn't open yet says "Coming soon" wherever the home page does. */

export const dynamicParams = false;
export const generateStaticParams = () => tracks.map((t) => ({ area: areaSlugs[t.id] }));

export async function generateMetadata({ params }: { params: Promise<{ area: string }> }) {
  const t = areaBySlug((await params).area);
  if (!t) return {};
  // With one area on the site its page would only repeat the home page, so it is kept out of search and the address
  // is sent to the home page (public/_redirects).
  if (tracks.length === 1) return { ...pageMeta({ ...areaMeta(t), path: `/${areaSlugs[t.id]}` }), robots: { index: false } };
  return pageMeta({ ...areaMeta(t), path: `/${areaSlugs[t.id]}` });
}

export default async function AreaPage({ params }: { params: Promise<{ area: string }> }) {
  const t = areaBySlug((await params).area);
  if (!t) notFound();
  const faqs = areaFaqs(t);

  return (
    <div className="x3 x4 x8 xa" id="top" style={{ ["--xa-c" as string]: t.colour }}>
      <ExamProvider fixed={t.id}>
      <PublicNav start={startHref(t.id)} />

      <div className="x8-herowrap">
        <HeroIcons />
        <Experience soon />
      </div>

      <main>
        <section id="try" className="x3-sec">
          <div className="x3-wrap">
            <div className="x3-head">
              <h2>Try one</h2>
            </div>
            <TryOne area={t} />
          </div>
        </section>

        <section id="subjects" className="x3-sec x3-grid">
          <div className="x3-wrap">
            <div className="x3-head">
              <h2>Every subject.<br />One bank.</h2>
            </div>
            <Orbit soon links={
              <p className="x3-links">
                {subjectPages.map((x) => <a key={x.slug} href={`/mdcat/${x.slug}`}>{x.name} MCQs</a>)}
                <a href="/mdcat/syllabus">Syllabus</a>
              </p>
            } />
          </div>
        </section>

        <Pricing payments={site.payments} soon />

        {/* The app walkthrough shows pre-medical screens, so it is only on the pre-medical page. */}
        {t.id === "medical" && <AppStory />}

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
      <PublicFooter home="/" area={t.id} />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
      <Ahead />
      <AheadReading />
    </div>
  );
}
