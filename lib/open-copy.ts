import type { OpenAttempt } from "@/lib/study";

/* This tab's copy of an open test, so a reload while offline can still show it (components/screens/TestScreen.tsx).
   Session storage only: it goes when the tab is closed. The player keeps it in step as answers are picked. */
const key = (id: string) => `open:${id}`;
type Kept = { a: OpenAttempt; at: number };

export function keepOpen(a: OpenAttempt) {
  try { sessionStorage.setItem(key(a.id), JSON.stringify({ a, at: Date.now() } satisfies Kept)); } catch {}
}

export function keptOpen(id: string): OpenAttempt | null {
  try {
    const k = JSON.parse(sessionStorage.getItem(key(id)) ?? "null") as Kept | null;
    // The server's clock moved on by as much as ours since the copy was kept, so a timed test's clock stays right.
    return k ? { ...k.a, now: k.a.now + (Date.now() - k.at) } : null;
  } catch { return null; }
}

/* The player's answers, flags and shown results, written into the kept copy (only if there is one). */
export function updateOpen(id: string, items: (item: OpenAttempt["items"][number], k: number) => OpenAttempt["items"][number]) {
  try {
    const k = JSON.parse(sessionStorage.getItem(key(id)) ?? "null") as Kept | null;
    if (!k) return;
    const now = Date.now();
    sessionStorage.setItem(key(id), JSON.stringify({ a: { ...k.a, now: k.a.now + (now - k.at), items: k.a.items.map(items) }, at: now } satisfies Kept));
  } catch {}
}
