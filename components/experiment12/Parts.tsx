import type { ReactNode } from "react";
import Logo, { Markhor } from "@/components/Logo";
import ThemeToggle from "@/components/ThemeToggle";
import Glyph from "./Glyph";
import { freeItems, paidItems } from "@/lib/billing";
import { prices } from "@/lib/site";

/* The pieces the three pages of experiment 12 share: the bar, the section heading with its pill, pricing, the FAQ
   and the closing band of floating tiles. */

export function Bar({ home, links, start }: { home: string; links: [string, string][]; start: string }) {
  return (
    <nav className="x3-nav">
      <div className="x3-wrap x3-navin">
        <Logo href={home} size={22} />
        <ul>{links.map(([href, label]) => <li key={href}><a href={href}>{label}</a></li>)}</ul>
        <div className="x3-navend">
          <ThemeToggle />
          <a className="x3-signin" href="/signin">Sign in</a>
          <a className="x3-btn x3-dark" href={start}>Start free</a>
        </div>
      </div>
    </nav>
  );
}

/* A section heading: a small pill, then a headline whose <em> words are blue. */
export function Head({ pill, children, sub }: { pill: string; children: ReactNode; sub?: string }) {
  return (
    <div className="x12-head">
      <span className="x12-pill">{pill}</span>
      <h2>{children}</h2>
      {sub && <p>{sub}</p>}
    </div>
  );
}

const rs = (s: string) => Number(s.replace(/,/g, ""));

export function Plans({ start, note }: { start: (then?: string) => string; note?: string }) {
  const three = rs(prices.three), month = rs(prices.monthly);
  const save = Math.round((1 - three / (month * 3)) * 100);
  return (
    <section id="pricing" className="x3-sec">
      <div className="x3-wrap">
        <Head pill="Pricing">Simple <em>pricing.</em></Head>
        <div className="x12-plans">
          <div className="x12-plan">
            <h3>Free</h3>
            <p>Try it first.</p>
            <div className="x12-price"><small>Rs.</small>0</div>
            <a className="x3-btn x3-blue" href={start()}>Start free</a>
            <ul>{freeItems.map((x) => <li key={x}><Glyph name="check" size={16} stroke={2.4} />{x}</li>)}</ul>
          </div>
          <div className="x12-plan best">
            <span className="x12-planmark" aria-hidden="true"><Markhor height={22} /></span>
            <h3>3 months</h3>
            <p>Time to cover the whole syllabus.</p>
            <div className="x12-price"><small>Rs.</small>{prices.three}</div>
            <span className="x12-per">Rs. {Math.round(three / 3).toLocaleString("en-GB")} a month, {save}% less than monthly</span>
            <a className="x3-btn x3-white" href={start("/checkout?plan=season")}>Get 3 months</a>
            <ul>{paidItems.map((x) => <li key={x}><Glyph name="check" size={16} stroke={2.4} />{x}</li>)}</ul>
          </div>
          <div className="x12-plan">
            <h3>1 month</h3>
            <p>For the final stretch.</p>
            <div className="x12-price"><small>Rs.</small>{prices.monthly}</div>
            <a className="x3-btn x3-blue" href={start("/checkout?plan=monthly")}>Get 1 month</a>
            <ul>{paidItems.map((x) => <li key={x}><Glyph name="check" size={16} stroke={2.4} />{x}</li>)}</ul>
          </div>
        </div>
        <p className="x12-plannote">Renewing costs {prices.renewOff}% less. Nothing is charged automatically.{note ? ` ${note}` : ""}</p>
      </div>
    </section>
  );
}

export function Faq({ faqs }: { faqs: { q: string; a: string }[] }) {
  return (
    <section id="faq" className="x3-sec">
      <div className="x3-wrap x12-faqwrap">
        <Head pill="FAQ">Questions, <em>answered.</em></Head>
        <div className="x12-faq">
          {faqs.map((f, i) => (
            <details key={f.q} open={i === 0}>
              <summary>{f.q}<i aria-hidden="true" /></summary>
              <p>{f.a}</p>
            </details>
          ))}
        </div>
      </div>
    </section>
  );
}

/* The closing band: a big line on the left, the button, and study things floating about like tiles on a desk. */
export function Closing({ line, mute, start, label = "Start free", tiles }: { line: string; mute: string; start: string; label?: string; tiles: string[] }) {
  return (
    <section className="x12-close">
      <div className="x3-wrap">
        <div className="x12-closecopy">
          <h2>{line}<span>{mute}</span></h2>
          <a className="x3-btn x3-blue x3-big" href={start}>{label}</a>
        </div>
        <div className="x12-tiles" aria-hidden="true">
          {tiles.map((t, i) => (
            <span key={`${t}${i}`} className={`x12-tilef t${i}`}>
              {t === "markhor" ? <Markhor height={26} /> : /^\d+$/.test(t) ? <b>{t}</b> : <Glyph name={t} size={26} />}
            </span>
          ))}
        </div>
      </div>
    </section>
  );
}
