import Logo from "@/components/Logo";
import ThemeToggle from "@/components/ThemeToggle";
import { site } from "@/lib/site";
import { B, price } from "./data";
import I from "./I";

/* Experiment 10: the pieces every public page shares. The same bar, the same footer, the same closing band, so a
   visitor always knows where they are. */
const LINKS = [
  { id: "exams", label: "Exams", href: `${B}/mdcat` },
  { id: "pricing", label: "Pricing", href: `${B}/pricing` },
  { id: "guides", label: "Guides", href: `${B}/guides` },
  { id: "about", label: "About", href: `${B}/about` },
];

export function Bar({ at }: { at?: string }) {
  return (
    <header className="bar10">
      <div className="w10 bar10-in">
        <Logo href={B} size={24} />
        <nav aria-label="Main" className="bar10-mid">
          {LINKS.map((l) => <a key={l.id} href={l.href} aria-current={l.id === at ? "page" : undefined}>{l.label}</a>)}
        </nav>
        <div className="bar10-end">
          <ThemeToggle />
          <a className="bar10-sign" href={`${B}/signin`}>Sign in</a>
          <a className="b10 b10-ink" href={`${B}/signin`}>Start free</a>
        </div>
      </div>
      <nav aria-label="Main" className="bar10-phone w10">
        {LINKS.map((l) => <a key={l.id} href={l.href} aria-current={l.id === at ? "page" : undefined}>{l.label}</a>)}
      </nav>
    </header>
  );
}

export function Foot() {
  return (
    <footer className="foot10">
      <div className="w10 foot10-grid">
        <div className="foot10-brand">
          <Logo href={B} size={20} />
          <p>Practice for Pakistan&apos;s medical entrance exams.</p>
        </div>
        <div>
          <b>Exams</b>
          <a href={`${B}/mdcat`}>PMDC MDCAT</a>
          <a href={`${B}/nums`}>NUMS MDCAT</a>
          <a href={`${B}/aku`}>AKU test</a>
          <a href={`${B}/doctors`}>For doctors</a>
        </div>
        <div>
          <b>Help</b>
          <a href={`${B}/pricing`}>Pricing</a>
          <a href={`${B}/guides`}>Guides</a>
          <a href={`${B}/contact`}>Contact</a>
        </div>
        <div>
          <b>Company</b>
          <a href={`${B}/about`}>About</a>
          <a href="/terms">Terms</a>
          <a href="/privacy">Privacy</a>
        </div>
      </div>
      <div className="w10 foot10-end"><small>© {new Date().getFullYear()} {site.name}</small></div>
    </footer>
  );
}

export function End({ title = "Your first 100 questions are free." }: { title?: string }) {
  return (
    <section className="s10">
      <div className="w10">
        <div className="end10">
          <h2>{title}</h2>
          <a className="b10 b10-white b10-big" href={`${B}/signin`}>Start free<I n="arrow" size={18} w={2.2} /></a>
        </div>
      </div>
    </section>
  );
}

export function Faq({ items, title = "Questions" }: { items: { q: string; a: string }[]; title?: string }) {
  return (
    <section className="s10">
      <div className="w10 faq10-wrap">
        <h2 className="h10">{title}</h2>
        <div className="faq10">
          {items.map((f) => (
            <details key={f.q}>
              <summary>{f.q}<I n="plus" size={18} /></summary>
              <p>{f.a}</p>
            </details>
          ))}
        </div>
      </div>
    </section>
  );
}

export function Prices() {
  return (
    <div className="pr10">
      <div className="pr10-card">
        <h3>Free</h3>
        <p className="pr10-price">Rs. 0</p>
        <ul><li>100 questions</li><li>One mini mock</li><li>Every answer explained</li></ul>
        <a className="b10 b10-soft" href={`${B}/signin`}>Start free</a>
      </div>
      <div className="pr10-card">
        <h3>1 month</h3>
        <p className="pr10-price">Rs. {price.monthly}</p>
        <ul><li>The whole bank</li><li>Full mocks and past papers</li><li>Your mistakes, saved</li></ul>
        <a className="b10 b10-soft" href={`${B}/signin`}>Choose</a>
      </div>
      <div className="pr10-card best">
        <h3>3 months <em>Best value</em></h3>
        <p className="pr10-price">Rs. {price.three}</p>
        <ul><li>Everything in 1 month</li><li>Up to the exam season</li><li>Rs. 666 a month</li></ul>
        <a className="b10 b10-blue" href={`${B}/signin`}>Choose</a>
      </div>
    </div>
  );
}

/* The top of an inner page: a small label, the title and one line. */
export function Head({ kick, title, lead, children }: { kick?: string; title: string; lead?: string; children?: React.ReactNode }) {
  return (
    <section className="ph10">
      <div className="w10">
        {kick && <p className="ph10-kick">{kick}</p>}
        <h1>{title}</h1>
        {lead && <p className="ph10-lead">{lead}</p>}
        {children}
      </div>
    </section>
  );
}
