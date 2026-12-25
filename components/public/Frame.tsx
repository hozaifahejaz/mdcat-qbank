/* The bar and footer every public page shares. Kept apart from Shell.tsx so pages that run in the browser
   (pricing) can use them without carrying the study pages' data. */
import { Fragment } from "react";
import Logo from "@/components/Logo";
import ThemeToggle from "@/components/ThemeToggle";
import { site } from "@/lib/site";
import { tracks, type TrackId } from "@/lib/catalogue";
import { areaHref } from "@/lib/area-slugs";

/* The footer every public page shares: the links here are how search engines and students find the study pages. */
/* area: on an area page (/pre-medical, /law...) the footer speaks only for that area, so the list of every area goes
   and the "Prepare" links (all pre-medical) show only on the pre-medical page. */
export function PublicFooter({ home = "/", area }: { home?: string; area?: TrackId }) {
  const medical = !area || area === "medical";
  return (
    <footer className="x3-foot">
      <div className="x3-wrap" data-nosnippet>
        <div className={area ? (medical ? "x3-footin wide" : "x3-footin") : tracks.length > 1 ? "x3-footin wider" : "x3-footin wide"}>
          <div>
            <Logo href={home} size={22} />
            <p>Start practicing<br />today.</p>
          </div>
          {!area && tracks.length > 1 && (
            <ul>
              <li><b>Exams</b></li>
              {tracks.map((t) => <li key={t.id}><a href={areaHref(t.id)}>{t.name}</a></li>)}
            </ul>
          )}
          {medical && <ul>
            <li><b>Prepare</b></li>
            <li><a href="/mdcat">MDCAT MCQs</a></li>
            <li><a href="/nums-mdcat">NUMS MDCAT</a></li>
            <li><a href="/aku-test">AKU test</a></li>
            <li><a href="/mdcat/syllabus">Syllabus</a></li>
            <li><a href="/mdcat/paper-pattern">Paper pattern</a></li>
            <li><a href="/mdcat/merit-list">Merit lists</a></li>
            <li><a href="/mdcat/past-papers">Past papers</a></li>
            <li><a href="/mdcat/mock-test">Free mock test</a></li>
            <li><a href="/mdcat/full-mock-test">Full-length mock</a></li>
            <li><a href="/mdcat/most-repeated-mcqs">Most repeated MCQs</a></li>
            <li><a href="/mdcat/2027">MDCAT 2027</a></li>
            <li><a href="/fsc-pre-medical">FSc pre-medical</a></li>
          </ul>}
          <ul>
            <li><b>Tools and guides</b></li>
            <li><a href="/mdcat/aggregate-calculator">Aggregate calculator</a></li>
            <li><a href="/mdcat/marks-needed">Marks needed</a></li>
            <li><a href="/mdcat/percentage-calculator">Percentage calculator</a></li>
            <li><a href="/ibcc-equivalence-calculator">IBCC equivalence</a></li>
            <li><a href="/medical-colleges">Medical colleges</a></li>
            <li><a href="/guides/top-medical-colleges-in-pakistan">Top colleges by merit</a></li>
            <li><a href="/mdcat/stats">MDCAT in numbers</a></li>
            <li><a href="/guides/how-to-register-for-mdcat">MDCAT registration</a></li>
            <li><a href="/guides/mbbs-fee-in-pakistan">MBBS fee</a></li>
            <li><a href="/guides">Guides</a></li>
          </ul>
          <ul>
            <li><b>{site.name}</b></li>
            <li><a href="/pricing">Pricing</a></li>
            <li><a href="/about">About</a></li>
            <li><a href="/contact">Contact</a></li>
            <li><a href="/signin">Sign in</a></li>
            <li><a href="/privacy">Privacy</a></li>
            <li><a href="/terms">Terms</a></li>
            <li><a href="/refunds">Refunds</a></li>
          </ul>
        </div>
        {medical && (
          <p className="x3-more">
            <b>Past papers</b>{" "}
            {[2026, 2025, 2024, 2023, 2022, 2019, 2018, 2017, 2016, 2015, 2014, 2013, 2012, 2011, 2010, 2009, 2008].map((y) => <Fragment key={y}><a href={`/mdcat/past-paper-${y}`}>{y}</a>{" "}</Fragment>)}
            <br />
            <b>Calculators</b>{" "}
            <a href="/mdcat/aggregate-calculator/uhs">UHS</a>{" "}<a href="/mdcat/aggregate-calculator/kmu">KMU</a>{" "}<a href="/mdcat/aggregate-calculator/nums">NUMS</a>{" "}<a href="/mdcat/aggregate-calculator/sindh">Sindh</a>{" "}<a href="/fsc-percentage-calculator">FSc percentage</a>
            <br />
            <b>Merit lists</b>{" "}
            <a href="/mdcat/merit-list/uhs">UHS</a>{" "}<a href="/mdcat/merit-list/uhs-private">UHS private</a>{" "}<a href="/mdcat/merit-list/kmu">KMU</a>{" "}<a href="/mdcat/merit-list/sindh">Sindh</a>
          </p>
        )}
        <p className="x3-fine">{medical ? "Not affiliated with PMDC, NUMS, AKU, FBISE or any university. Logos belong to their owners." : area === "doctors" ? "Not affiliated with UHS, CPSP or any university." : "Not affiliated with any exam body or university."} © {new Date().getFullYear()} {site.name}</p>
      </div>
    </footer>
  );
}

/* more: shown in the bar only where there is room for all of them (1160px and up); below that they are in the menu. */
const navLinks: { href: string; label: string; more?: boolean }[] = [
  { href: "/mdcat", label: "MDCAT" },
  { href: "/nums-mdcat", label: "NUMS" },
  { href: "/aku-test", label: "AKU" },
  { href: "/mdcat/past-papers", label: "Past papers", more: true },
  { href: "/mdcat/mock-test", label: "Mock test", more: true },
  { href: "/mdcat/aggregate-calculator", label: "Calculator", more: true },
  { href: "/medical-colleges", label: "Colleges", more: true },
  { href: "/guides", label: "Guides" },
  { href: "/pricing", label: "Pricing" },
];

/* The one bar at the top of every public page, the home page included. A visitor this browser knows is signed in
   (the data-in mark on <html>, set before the first paint) gets "Open the app" in place of Sign in and Start free.
   On phones the page links and Sign in sit in a small menu. `inside` forces the signed-in bar. */
export function PublicNav({ inside = false, start = "/signup", home = "/" }: { inside?: boolean; start?: string; home?: string }) {
  return (
    <nav className="x3-nav">
      <div className="x3-wrap x3-navin" data-nosnippet>
        <Logo href={home} size={22} />
        <ul>
          {navLinks.map((l) => <li key={l.href} className={l.more ? "nav-more" : undefined}><a href={l.href}>{l.label}</a></li>)}
        </ul>
        <div className="x3-navend">
          <a className="x3-find" href="/search" aria-label="Search" title="Search">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" aria-hidden="true"><circle cx="11" cy="11" r="6.5" /><path d="m20 20-4.2-4.2" /></svg>
          </a>
          <ThemeToggle />
          {inside ? <a className="x3-btn x3-dark" href="/dashboard"><span>Open<span className="nav-long"> the</span> app</span></a> : <>
            <a className="x3-signin nav-out" href="/signin">Sign in</a>
            <a className="x3-btn x3-dark nav-out" href={start}>Start free</a>
            <a className="x3-btn x3-dark nav-in" href="/dashboard"><span>Open<span className="nav-long"> the</span> app</span></a>
          </>}
          <details className="x3-menu">
            <summary aria-label="Menu">
              <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" aria-hidden="true"><path d="M4 7h16M4 12h16M4 17h16" /></svg>
            </summary>
            <div>
              {navLinks.map((l) => <a key={l.href} href={l.href}>{l.label}</a>)}
              <a className="x3-find-m" href="/search">Search</a>
              <hr />
              {inside ? <a href="/dashboard">Open the app</a> : <>
                <a className="nav-out" href="/signin">Sign in</a>
                <a className="nav-in" href="/dashboard">Open the app</a>
              </>}
            </div>
          </details>
          <script dangerouslySetInnerHTML={{ __html: MENU_KEYS }} />
        </div>
      </div>
    </nav>
  );
}

/* The phone menu in the bar is a <details>, which opens and closes without any script. These few lines add what a
   menu is expected to do besides: Escape closes it and puts focus back on its button, and a tap anywhere outside
   closes it. It is a small drop-down, not a full-screen sheet, so the page behind is left free to scroll. On a
   keyboard, "/" outside a text box opens search, as on most sites with one. Plain inline script, because most study
   pages carry no framework script (scripts/build-light.mjs); it binds once however many bars a page renders. */
const MENU_KEYS = `(function(){if(window.__menuKeys)return;window.__menuKeys=1;
function open(){return [].slice.call(document.querySelectorAll("details.x3-menu[open]"))}
document.addEventListener("keydown",function(e){var t=e.target;
if(e.key==="/"&&!e.ctrlKey&&!e.metaKey&&!e.altKey){if(t&&(t.isContentEditable||/^(INPUT|TEXTAREA|SELECT)$/.test(t.tagName)))return;e.preventDefault();var box=document.querySelector(".srch input");if(box)box.focus();else location.href="/search";return}
if(e.key!=="Escape")return;open().forEach(function(m){m.open=false;var s=m.querySelector("summary");if(s)s.focus()})});
document.addEventListener("pointerdown",function(e){open().forEach(function(m){if(!m.contains(e.target))m.open=false})})})()`;
