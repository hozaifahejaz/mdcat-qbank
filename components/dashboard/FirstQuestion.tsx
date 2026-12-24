"use client";

import { useState } from "react";
import { ExamMark } from "@/components/Marks";
import type { Dashboard } from "@/lib/dashboard-data";
import { outdated } from "@/lib/cache";
import { examsSaved, saveExams, savePrefs } from "@/lib/prefs";
import { usersExams } from "@/components/exams/ExamLabel";

const choices = [
  { id: "mdcat", name: "MDCAT" },
  { id: "nums", name: "NUMS" },
  { id: "aku", name: "AKU Test" },
] as const;

/* The one thing a new account is asked: which test it is for, so Home and Practice open on that one. Answered or
   skipped, it never shows again (user_prefs.welcomed_at). Accounts start on every pre-medical test, so nothing is
   shut while it waits, and picking one only decides what comes first. */
export default function FirstQuestion({ data, onDone }: { data: Dashboard; onDone: () => void }) {
  const [gone, setGone] = useState(false);
  const [busy, setBusy] = useState("");
  const mine = usersExams();
  const open = choices.filter((c) => mine.some((e) => e.id === c.id));
  if (gone || data.welcomed !== false || data.recent.length > 1 || open.length < 2) return null;

  async function pick(id: string | null) {
    if (busy) return;
    setBusy(id ?? "skip");
    try {
      if (id) {
        // Every exam the account already has stays; the pick goes first and is the one the app opens on.
        const { user } = await saveExams({ area: "medical", exams: [id, ...mine.map((e) => e.id).filter((x) => x !== id)], main: id });
        examsSaved(user, id);
      } else await savePrefs({ welcomed: true });
      outdated();
      onDone();
    } catch { /* Not saved: it is asked again next time, which is no harm. */ }
    setGone(true);
  }

  return (
    <section className="first-q" aria-labelledby="first-h">
      <h2 id="first-h">Which test are you preparing for?</h2>
      <div className="first-row">
        {open.map((c) => <button key={c.id} type="button" disabled={!!busy} onClick={() => pick(c.id)}><ExamMark id={c.id} fallback={c.id} size={22} />{c.name}</button>)}
      </div>
      <button type="button" className="link quiet" disabled={!!busy} onClick={() => pick(null)}>All of them</button>
    </section>
  );
}
