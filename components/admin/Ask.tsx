"use client";

import { useEffect, useState } from "react";
import { Dialog } from "@/components/test/TestPlayer";

/* "Are you sure?" inside the admin panel, in the site's own dialog instead of the browser's pop-up. ask() answers true
   or false; AskHost (in the admin frame) is the one place it shows. */

type Asking = { text: string; yes: string; danger: boolean; done: (ok: boolean) => void };
let show: ((a: Asking | null) => void) | null = null;

export function ask(text: string, yes = "Yes", danger = false): Promise<boolean> {
  if (!show) return Promise.resolve(window.confirm(text));
  return new Promise((done) => show!({ text, yes, danger, done }));
}

export function AskHost() {
  const [a, setA] = useState<Asking | null>(null);
  useEffect(() => { show = setA; return () => { show = null; }; }, []);
  if (!a) return null;
  const answer = (ok: boolean) => { setA(null); a.done(ok); };
  return (
    <Dialog title="Are you sure?" onClose={() => answer(false)}>
      <p className="muted">{a.text}</p>
      <div className="dlg-actions">
        <button type="button" className="dpill light" onClick={() => answer(false)}>Cancel</button>
        <button type="button" className={`dpill ${a.danger ? "danger" : "dark"}`} autoFocus onClick={() => answer(true)}>{a.yes}</button>
      </div>
    </Dialog>
  );
}
