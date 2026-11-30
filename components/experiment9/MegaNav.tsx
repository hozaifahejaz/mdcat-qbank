"use client";

import { useCallback, useEffect, useRef, useState } from "react";
import Logo from "@/components/Logo";
import ThemeToggle from "@/components/ThemeToggle";
import { ExamMark } from "@/components/Marks";
import TrackMark from "@/components/experiment4/TrackMark";
import type { TrackId } from "@/lib/catalogue";

/* Experiment 9: a top bar that lists the exams by area. Each area in the bar opens one wide panel under it: every area
   down the left, the chosen area's exams in the middle and a card for the area's own page on the right. On phones the
   bar folds into a menu button that opens the same list as a sheet, area by area. Nothing fades: the panel is there
   at once and only slides a few pixels into place. */

export type MenuExam = { id: string; name: string; body: string; live: boolean; href: string; mark?: string };
export type MenuArea = { id: TrackId; name: string; short: string; who: string; colour: string; href: string; start: string; open: boolean; stat: string; exams: MenuExam[] };

/* The areas named in the bar itself; the rest sit behind "More" (the panel's left side still lists all of them). With
   no more areas than that, there is no "More". */
const IN_BAR = 5;
const OPEN_DELAY = 70;
const CLOSE_DELAY = 160;

export default function MegaNav({ areas }: { areas: MenuArea[] }) {
  const [open, setOpen] = useState<TrackId | null>(null);
  const [sheet, setSheet] = useState(false);
  const timer = useRef<ReturnType<typeof setTimeout> | null>(null);
  const bar = useRef<HTMLElement>(null);

  const later = useCallback((f: () => void, ms: number) => {
    if (timer.current) clearTimeout(timer.current);
    timer.current = setTimeout(f, ms);
  }, []);
  const hold = () => { if (timer.current) clearTimeout(timer.current); };

  // Esc and a click anywhere outside the bar close whatever is open.
  useEffect(() => {
    const key = (e: KeyboardEvent) => { if (e.key === "Escape") { setOpen(null); setSheet(false); } };
    const down = (e: PointerEvent) => { if (bar.current && !bar.current.contains(e.target as Node)) setOpen(null); };
    document.addEventListener("keydown", key);
    document.addEventListener("pointerdown", down);
    return () => { document.removeEventListener("keydown", key); document.removeEventListener("pointerdown", down); };
  }, []);

  // The page behind the phone sheet stays where it is.
  useEffect(() => {
    document.documentElement.classList.toggle("x9-locked", sheet);
    return () => document.documentElement.classList.remove("x9-locked");
  }, [sheet]);

  const shown = areas.find((a) => a.id === open);
  const more = areas.slice(IN_BAR);
  const inMore = !!shown && more.some((a) => a.id === shown.id);

  /* Pointing at an area opens it after a moment (so sweeping across the bar doesn't flash panels); once a panel is
     open, moving along the bar switches at once. A tap or click opens or closes it straight away. */
  const point = (id: TrackId) => (e: React.PointerEvent) => {
    if (e.pointerType !== "mouse") return;
    if (open) { hold(); setOpen(id); } else later(() => setOpen(id), OPEN_DELAY);
  };
  const tap = (id: TrackId) => () => { hold(); setOpen(open === id ? null : id); };

  return (
    <header ref={bar} className="x9-top" onPointerLeave={(e) => { if (e.pointerType === "mouse") later(() => setOpen(null), CLOSE_DELAY); }} onPointerEnter={hold}>
      <div className="x9-strip">
        <div className="x3-wrap x9-stripin">
          <span>100 questions free. No card needed.</span>
          <nav aria-label="Help">
            <a href="/pricing">Pricing</a>
            <a href="/guides">Guides</a>
            <a href="/contact">Help</a>
            <a href="/about">About</a>
          </nav>
        </div>
      </div>

      <div className="x9-bar">
        <div className="x3-wrap x9-barin">
          <Logo href="#top" size={22} />
          <ul className="x9-areas" aria-label="Exams by area">
            {areas.slice(0, IN_BAR).map((a) => (
              <li key={a.id}>
                <button type="button" className="x9-trig" aria-expanded={open === a.id} aria-controls="x9-panel" onPointerEnter={point(a.id)} onClick={tap(a.id)} style={{ ["--c" as string]: a.colour }}>
                  {a.short}<Chev />
                </button>
              </li>
            ))}
            {more.length > 0 && <li>
              <button type="button" className="x9-trig" aria-expanded={inMore} aria-controls="x9-panel" onPointerEnter={point(more[0].id)} onClick={tap(more[0].id)} style={{ ["--c" as string]: (inMore ? shown! : more[0]).colour }}>
                More<Chev />
              </button>
            </li>}
          </ul>
          <div className="x9-end">
            <ThemeToggle />
            <a className="x3-signin" href="/signin">Sign in</a>
            <a className="x3-btn x3-dark x9-start" href="/signup">Start free</a>
            <button type="button" className="x9-burger" aria-expanded={sheet} aria-controls="x9-sheet" aria-label={sheet ? "Close menu" : "Open menu"} onClick={() => setSheet(!sheet)}>
              <span /><span />
            </button>
          </div>
        </div>
      </div>

      {shown && <Panel key="panel" areas={areas} area={shown} pick={(id) => { hold(); setOpen(id); }} />}
      {shown && <div className="x9-scrim" aria-hidden="true" onPointerEnter={() => later(() => setOpen(null), CLOSE_DELAY)} />}
      {sheet && <Sheet areas={areas} />}
    </header>
  );
}

function Panel({ areas, area, pick }: { areas: MenuArea[]; area: MenuArea; pick: (id: TrackId) => void }) {
  return (
    <div id="x9-panel" className="x9-panel" style={{ ["--c" as string]: area.colour }}>
      <div className="x3-wrap x9-panelin">
        <ul className="x9-rail" aria-label="Areas">
          {areas.map((a) => (
            <li key={a.id}>
              <button type="button" className={a.id === area.id ? "on" : ""} aria-current={a.id === area.id} onPointerEnter={(e) => { if (e.pointerType === "mouse") pick(a.id); }} onClick={() => pick(a.id)} style={{ ["--c" as string]: a.colour }}>
                <i><TrackMark id={a.id} size={18} /></i>
                {a.name}
                {!a.open && <small>Soon</small>}
              </button>
            </li>
          ))}
        </ul>

        <div className="x9-exams">
          <p className="x9-label">{area.name} exams</p>
          <ul>
            {area.exams.map((e) => (
              <li key={e.id}>
                <a href={e.href} className={e.live ? "x9-exam" : "x9-exam soon"}>
                  <i>{e.mark ? <ExamMark id={e.mark} size={20} /> : <TrackMark id={area.id} size={20} />}</i>
                  <span><b>{e.name}</b><small>{e.body}</small></span>
                  {!e.live && <em>Soon</em>}
                </a>
              </li>
            ))}
          </ul>
        </div>

        <a className="x9-feature" href={area.href}>
          <span className="x9-fmark"><TrackMark id={area.id} size={30} /></span>
          <b>{area.name}</b>
          <small>{area.who}</small>
          <strong>{area.stat}</strong>
          <em>{area.exams.filter((e) => e.live).length ? `${area.exams.filter((e) => e.live).length} of ${area.exams.length} exams open` : `${area.exams.length} exams on the way`}</em>
          <span className="x9-go">Everything for {area.short}<Arrow /></span>
        </a>
      </div>
    </div>
  );
}

/* The phone menu: every area as a row; tapping one shows its exams under it. */
function Sheet({ areas }: { areas: MenuArea[] }) {
  const [row, setRow] = useState<TrackId | null>(areas[0].id);
  return (
    <div id="x9-sheet" className="x9-sheet">
      <ul className="x9-acc">
        {areas.map((a) => (
          <li key={a.id} style={{ ["--c" as string]: a.colour }}>
            <button type="button" aria-expanded={row === a.id} onClick={() => setRow(row === a.id ? null : a.id)}>
              <i><TrackMark id={a.id} size={18} /></i>
              <span>{a.name}{!a.open && <small>Soon</small>}</span>
              <Chev />
            </button>
            {row === a.id && (
              <div className="x9-accin">
                {a.exams.map((e) => (
                  <a key={e.id} href={e.href} className={e.live ? "" : "soon"}>{e.name}{!e.live && <em>Soon</em>}</a>
                ))}
                <a className="x9-accall" href={a.href}>Everything for {a.name}<Arrow /></a>
              </div>
            )}
          </li>
        ))}
      </ul>
      <div className="x9-sheetfoot">
        <nav>
          <a href="/pricing">Pricing</a>
          <a href="/guides">Guides</a>
          <a href="/contact">Help</a>
          <a href="/signin">Sign in</a>
        </nav>
        <a className="x3-btn x3-blue x3-big" href="/signup">Start free</a>
      </div>
    </div>
  );
}

const Chev = () => <svg className="x9-chev" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="m6 9 6 6 6-6" /></svg>;
const Arrow = () => <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6" /></svg>;
