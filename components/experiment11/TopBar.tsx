"use client";

import { useEffect, useRef, useState } from "react";
import Logo from "@/components/Logo";
import ThemeToggle from "@/components/ThemeToggle";
import TrackMark from "@/components/experiment4/TrackMark";
import type { TrackId } from "@/lib/catalogue";

/* Experiment 11's top bar: the logo, an "Exams" menu and a few plain links on the left, help, sign in and start free on
   the right. "Exams" opens one wide panel with every area the site shows as a column of its exams. On phones the bar
   keeps only the logo, help, sign in and a menu button that opens the same columns as a sheet. Nothing fades in. */

export type BarExam = { id: string; name: string; body: string; live: boolean; href: string };
export type BarArea = { id: TrackId; name: string; who: string; colour: string; href: string; open: boolean; exams: BarExam[] };

export default function TopBar({ areas }: { areas: BarArea[] }) {
  const [menu, setMenu] = useState(false);
  const [sheet, setSheet] = useState(false);
  const bar = useRef<HTMLElement>(null);

  useEffect(() => {
    const key = (e: KeyboardEvent) => { if (e.key === "Escape") { setMenu(false); setSheet(false); } };
    const down = (e: PointerEvent) => { if (bar.current && !bar.current.contains(e.target as Node)) setMenu(false); };
    document.addEventListener("keydown", key);
    document.addEventListener("pointerdown", down);
    return () => { document.removeEventListener("keydown", key); document.removeEventListener("pointerdown", down); };
  }, []);

  useEffect(() => {
    document.documentElement.classList.toggle("x11-locked", sheet);
    return () => document.documentElement.classList.remove("x11-locked");
  }, [sheet]);

  return (
    <header ref={bar} className="x11-top">
      <div className="x3-wrap x11-barin">
        <Logo href="#top" size={22} />
        <nav className="x11-links" aria-label="Main">
          <button type="button" className="x11-exams" aria-expanded={menu} aria-controls="x11-panel" onClick={() => setMenu(!menu)}>
            Exams<Chev />
          </button>
          <a href="/pricing">Pricing</a>
          <a href="/guides">Guides</a>
          <a href="/about">About</a>
        </nav>
        <div className="x11-end">
          <a className="x11-icon" href="/contact" aria-label="Help"><Help /></a>
          <ThemeToggle />
          <a className="x11-icon x11-signin" href="/signin" aria-label="Sign in"><Person /><span>Sign in</span></a>
          <a className="x3-btn x3-blue x11-start" href="/signup">Start free</a>
          <button type="button" className="x11-burger" aria-expanded={sheet} aria-controls="x11-sheet" aria-label={sheet ? "Close menu" : "Open menu"} onClick={() => setSheet(!sheet)}>
            <span /><span />
          </button>
        </div>
      </div>

      {menu && (
        <div id="x11-panel" className="x11-panel">
          <div className="x3-wrap x11-panelin">
            {areas.map((a) => <Column key={a.id} area={a} />)}
            <a className="x11-panelcta" href="/signup">
              <small>Not sure yet?</small>
              <b>100 questions free</b>
              <span>No card needed.</span>
              <em>Start free<Arrow /></em>
            </a>
          </div>
        </div>
      )}
      {menu && <div className="x11-scrim" aria-hidden="true" onClick={() => setMenu(false)} />}

      {sheet && (
        <div id="x11-sheet" className="x11-sheet">
          {areas.map((a) => <Column key={a.id} area={a} />)}
          <nav className="x11-sheetlinks">
            <a href="/pricing">Pricing</a>
            <a href="/guides">Guides</a>
            <a href="/about">About</a>
            <a href="/contact">Help</a>
          </nav>
          <a className="x3-btn x3-blue x3-big" href="/signup">Start free</a>
        </div>
      )}
    </header>
  );
}

function Column({ area }: { area: BarArea }) {
  return (
    <div className="x11-col" style={{ ["--c" as string]: area.colour }}>
      <a className="x11-colhead" href={area.href}>
        <i><TrackMark id={area.id} size={20} /></i>
        <span><b>{area.name}</b><small>{area.who}</small></span>
      </a>
      <ul>
        {area.exams.map((e) => (
          <li key={e.id}>
            <a href={e.href} className={e.live ? "" : "soon"}>{e.name}{!e.live && <em>Soon</em>}</a>
          </li>
        ))}
      </ul>
      <a className="x11-colall" href={area.href}>Everything for {area.name}<Arrow /></a>
    </div>
  );
}

const Chev = () => <svg className="x11-chev" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="m6 9 6 6 6-6" /></svg>;
const Arrow = () => <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6" /></svg>;
const Help = () => <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="9" /><path d="M9.6 9.3a2.5 2.5 0 0 1 4.8.9c0 1.7-2.4 2.1-2.4 3.6M12 17h.01" /></svg>;
const Person = () => <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><circle cx="12" cy="8.5" r="3.8" /><path d="M4.5 20c1.2-3.6 4-5.5 7.5-5.5s6.3 1.9 7.5 5.5" /></svg>;
