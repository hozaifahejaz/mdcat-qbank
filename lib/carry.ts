/* Brings the answers this device noted on the free public pages (lib/deck-memory.ts) into the account that is signed
   in now, once, and tells the open screen to read its numbers again. Quiet: with nothing noted it does nothing, and
   if it fails the answers stay noted for the next visit. */
import { api } from "@/lib/api";
import { outdated } from "@/lib/cache";
import { DECK_PREFIX, type DeckEntry, parseDeck } from "@/lib/deck-memory";

export const CARRIED = "answers-carried";
let done = false;

function noted() {
  const out: { key: string; d: DeckEntry }[] = [];
  try {
    for (let i = 0; i < localStorage.length; i++) {
      const key = localStorage.key(i);
      if (!key?.startsWith(DECK_PREFIX)) continue;
      const d = parseDeck(localStorage.getItem(key));
      if (d?.k && d.w && Object.keys(d.w).length) out.push({ key, d });
    }
  } catch { /* no storage, nothing noted */ }
  return out.slice(0, 10);
}

export async function carryAnswers() {
  if (done) return;
  done = true;
  const sets = noted();
  if (!sets.length) return;
  try {
    const { added } = await api<{ added: number }>("/api/study/carry", { body: { sets: sets.map(({ d }) => ({ id: d.k, title: d.n, at: d.t, answers: d.w })) } });
    for (const { key, d: sent } of sets) {
      // Anything answered in another tab since stays noted, as a new set.
      const now = parseDeck(localStorage.getItem(key));
      if (!now) continue;
      const left = Object.entries(now.w ?? {}).filter(([q, o]) => sent.w![q] !== o);
      const next: DeckEntry = { ...now, w: left.length ? Object.fromEntries(left) : undefined, k: left.length ? crypto.randomUUID() : undefined };
      localStorage.setItem(key, JSON.stringify(next));
    }
    if (added) { outdated(); window.dispatchEvent(new Event(CARRIED)); }
  } catch { done = false; }
}
