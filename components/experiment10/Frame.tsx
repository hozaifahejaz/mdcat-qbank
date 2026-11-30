"use client";

import { useEffect, useRef, useState } from "react";
import Logo from "@/components/Logo";
import ThemeToggle from "@/components/ThemeToggle";
import { B, student } from "./data";
import I from "./I";

/* The app's frame: three places only. On a computer they sit in the middle of the top bar; on a phone they move to a
   tab bar at the bottom. Everything about the account lives behind the round initials. */
const PLACES = [
  { id: "home", label: "Home", icon: "home", href: `${B}/home` },
  { id: "practice", label: "Practice", icon: "practice", href: `${B}/practice` },
  { id: "progress", label: "Progress", icon: "progress", href: `${B}/progress` },
];

export default function Frame({ at, children }: { at: "home" | "practice" | "progress"; children: React.ReactNode }) {
  const [open, setOpen] = useState(false);
  const box = useRef<HTMLDivElement>(null);
  useEffect(() => {
    if (!open) return;
    const off = (e: MouseEvent) => { if (!box.current?.contains(e.target as Node)) setOpen(false); };
    const esc = (e: KeyboardEvent) => { if (e.key === "Escape") setOpen(false); };
    document.addEventListener("mousedown", off);
    document.addEventListener("keydown", esc);
    return () => { document.removeEventListener("mousedown", off); document.removeEventListener("keydown", esc); };
  }, [open]);

  return (
    <div className="a10">
      <header className="a10-bar">
        <div className="a10-barin">
          <Logo href={`${B}/home`} size={22} />
          <nav className="a10-places" aria-label="App">
            {PLACES.map((p) => (
              <a key={p.id} href={p.href} aria-current={p.id === at ? "page" : undefined}>{p.label}</a>
            ))}
          </nav>
          <div className="a10-end" ref={box}>
            <ThemeToggle />
            <button type="button" className="a10-me" aria-expanded={open} aria-haspopup="menu" onClick={() => setOpen(!open)} aria-label="Your account">AK</button>
            {open && (
              <div className="a10-menu" role="menu">
                <div className="a10-who"><b>{student.name}</b><small>Free plan · {student.exam}</small></div>
                <a role="menuitem" href={`${B}/start`}><I n="target" size={18} />My exams</a>
                <a role="menuitem" href={`${B}/plans`}><I n="card" size={18} />Plan and billing</a>
                <a role="menuitem" href="#"><I n="user" size={18} />Account</a>
                <a role="menuitem" href="/contact"><I n="help" size={18} />Help</a>
                <hr />
                <a role="menuitem" href={B}><I n="out" size={18} />Sign out</a>
              </div>
            )}
          </div>
        </div>
      </header>
      <main className="a10-main">{children}</main>
      <nav className="a10-tabs" aria-label="App">
        {PLACES.map((p) => (
          <a key={p.id} href={p.href} aria-current={p.id === at ? "page" : undefined}><I n={p.icon} size={22} />{p.label}</a>
        ))}
      </nav>
    </div>
  );
}
