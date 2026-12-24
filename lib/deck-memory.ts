/* What the free players (QuizDeck, PaperDeck, MiniMock) remember on the visitor's own device, so a reload or a closed
   tab loses nothing, last time's score shows on the start card, and answers given before signing up can be brought into
   the account (lib/carry.ts). Nothing here is sent anywhere by the public pages.

   One localStorage entry per player, "mp:<path>|<slot>":
     t  when it was last written (an entry older than 60 days is ignored)
     n  the player's title     l  last finished score {n, of}
     w  answers not yet in an account {question id: option}, with k, the id that set will have there
   and the player's own place in whatever fields it likes. */
export const DECK_PREFIX = "mp:";
export const DECK_DAYS = 60;

/* The same few lines as text for the players that are plain script. mem(slot).d is the entry; work() notes a checked
   answer; put() writes. Another tab may have brought the noted answers into the account meanwhile, so put() adds only
   its own new ones to whatever is stored now. */
export const MEMORY = `function mem(slot){var K="${DECK_PREFIX}"+location.pathname.replace(/\\/+$/,"")+"|"+slot,add={},d;
function read(){try{var x=JSON.parse(localStorage.getItem(K));return x&&x.t&&Date.now()-x.t<${DECK_DAYS}*864e5?x:{}}catch(e){return{}}}
function id(){try{return crypto.randomUUID()}catch(e){return"xxxxxxxx-xxxx-4xxx-8xxx-xxxxxxxxxxxx".replace(/x/g,function(){return(Math.random()*16|0).toString(16)})}}
d=read();return{d:d,work:function(q,k){add[q]=k},put:function(){var o=read(),w=o.w,q;for(q in add){w=w||{};w[q]=add[q]}add={};d.w=w;d.k=w?o.w&&o.k||id():undefined;d.t=Date.now();try{localStorage.setItem(K,JSON.stringify(d))}catch(e){}}}}
`;

/* The same memory for the players built in React (MiniMock) and for bringing answers into an account. */
export type DeckEntry = {
  t: number;
  /** the player's title */
  n?: string;
  /** last finished score */
  l?: { n: number; of: number };
  /** answers not in an account yet: question id -> option */
  w?: Record<string, number>;
  /** the id that set of answers gets in the account, so sending it twice adds it once */
  k?: string;
  /** a timed paper that was not finished: question ids, picks by position, position, seconds left */
  e?: { q: string[]; p: Record<number, number>; c: number; x: number };
};

export function parseDeck(raw: string | null): DeckEntry | null {
  try {
    const d = JSON.parse(raw ?? "null") as DeckEntry | null;
    return d && typeof d.t === "number" && Date.now() - d.t < DECK_DAYS * 864e5 ? d : null;
  } catch { return null; }
}
export const deckKey = (slot: string) => `${DECK_PREFIX}${location.pathname.replace(/\/+$/, "")}|${slot}`;
export function readDeck(slot: string): DeckEntry | null {
  try { return parseDeck(localStorage.getItem(deckKey(slot))); } catch { return null; }
}
/* Changes one player's entry; `work` adds answers to the ones waiting for an account. */
export function saveDeck(slot: string, change: Partial<Omit<DeckEntry, "t" | "w" | "k">>, work?: Record<string, number>) {
  const old = readDeck(slot);
  const w = work && Object.keys(work).length ? { ...old?.w, ...work } : old?.w;
  const next: DeckEntry = { ...old, ...change, t: Date.now(), w, k: w ? old?.k ?? newId() : undefined };
  try { localStorage.setItem(deckKey(slot), JSON.stringify(next)); } catch { /* a full or closed store: the mock still works */ }
}
const newId = () => crypto.randomUUID?.() ?? "xxxxxxxx-xxxx-4xxx-8xxx-xxxxxxxxxxxx".replace(/x/g, () => Math.floor(Math.random() * 16).toString(16));
