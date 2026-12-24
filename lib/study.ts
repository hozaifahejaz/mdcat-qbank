/* The browser side of the study API (server/study.ts): starting and sitting tests, results, mistakes, bookmarks and
   reports. Everything is saved on the server, so a test started on the phone can be finished on the laptop. */
import { api } from "@/lib/api";
import { cached, fresh, keepFresh, seen, warm } from "@/lib/cache";
import type { Asked, Question } from "@/lib/bank";
import type { TestResult } from "@/lib/dashboard-data";

export type Mode = "tutor" | "timed" | "mock";
export type Kind = TestResult["kind"] | "mini-mock";

export type Catalog = {
  paid: boolean;
  bank: string;
  /* answered and correct: this student's latest answer to each question of the chapter. */
  chapters: { subject: string; chapter: string; total: number; open: number; answered: number; correct: number }[];
  papers: { year: number; count: number }[];
  /* Provincial papers. Missing on a copy kept from before they were listed. */
  sets?: { body: string; year: number; count: number }[];
  mocks: number;
  mockReady: boolean;
  miniReady: boolean;
  miniUsed: boolean;
  miniOpen: string | null;
};

/* Where a question stands for the student. A practice set can draw from any mix of them. */
export const filters = ["unused", "incorrect", "marked", "omitted", "correct"] as const;
export type Filter = (typeof filters)[number];
export type Pool = Record<Filter, number> & { total: number; markedIn: Record<Exclude<Filter, "marked">, number> };
/* How many questions a mix of filters matches. None picked means every question. */
export function poolMatch(p: Pool, picked: Filter[]) {
  if (!picked.length) return p.total;
  const states = (["unused", "incorrect", "omitted", "correct"] as const);
  return states.reduce((n, s) => n + (picked.includes(s) ? p[s] : picked.includes("marked") ? p.markedIn[s] : 0), 0);
}
/* How everyone answered a question: picks per option. Null until enough students have answered it. */
export type Stats = { n: number; picks: number[] };

export type StartOptions = {
  kind: Kind; bank?: string; subject?: string; subjects?: string[]; chapters?: string[]; topic?: string; count?: number; from?: "all" | "unseen" | "wrong";
  /* Practice sets: which questions to draw from, and the two switches (explanations as you go, and a clock). */
  filters?: Filter[]; tutor?: boolean; timed?: boolean;
  ids?: string[]; mock?: number; paper?: number; body?: string; title?: string;
  /* A one-question "Try it again" from My mistakes: no limit, and kept out of Results. */
  retry?: boolean;
};

export type Item = { idx: number; q: Asked; answer: number | null; flagged: boolean; checked: boolean; bookmarked: boolean; seconds: number | null; reveal: Question | null; stats: Stats | null };
/* noBack: an FCPS Part 1 mock, where Next can't be undone and a skipped question comes back once (lib/site.ts). */
export type OpenAttempt = { id: string; kind: Kind; mode: Mode; title: string; startedAt: number; deadlineAt: number | null; now: number; items: Item[]; noBack?: boolean; negFirst?: number; position?: { behind?: number[]; returned?: number[] } | null };

export type Scored = { idx?: number; q: Question; chosen: number | null; flagged: boolean; bookmarked: boolean; seconds: number | null; stats: Stats | null };
export type Review = { attempt: TestResult & { mode: Mode; seconds: number; negFirst?: number }; withdrawn: number; unanswered?: number; items: Scored[] };
export type Mistake = { q: Question; chosen: number; date: string; tries: number };

/* Questions available for a chapter (or a subject, several subjects, or the whole bank) to this student. */
const pick = (c: Catalog | null, subject?: string | string[], chapters?: string[]) =>
  (c?.chapters ?? []).filter((x) => (!subject || (Array.isArray(subject) ? !subject.length || subject.includes(x.subject) : x.subject === subject)) && (!chapters?.length || chapters.includes(x.chapter)));
export const openCount = (c: Catalog | null, subject?: string | string[], chapters?: string[]) => pick(c, subject, chapters).reduce((n, x) => n + x.open, 0);
export const totalCount = (c: Catalog | null, subject?: string | string[], chapters?: string[]) => pick(c, subject, chapters).reduce((n, x) => n + x.total, 0);
export const doneCount = (c: Catalog | null, subject?: string | string[], chapters?: string[]) =>
  pick(c, subject, chapters).reduce((t, x) => ({ answered: t.answered + x.answered, correct: t.correct + x.correct }), { answered: 0, correct: 0 });

/* One catalog per bank (lib/banks.ts); no bank is MDCAT. */
const catalogs = new Map<string, Promise<Catalog>>();
export const getCatalog = (bank = "mdcat") => {
  let p = catalogs.get(bank);
  if (!p) {
    p = api<Catalog>(`/api/study/catalog?bank=${encodeURIComponent(bank)}`).catch((e) => { catalogs.delete(bank); throw e; });
    catalogs.set(bank, p);
  }
  return p;
};

/* The catalog as last seen, at once, then the fresh one. For screens that draw from it as soon as they open. */
const asked = new Map<string, number>();
export const watchCatalog = (bank: string, show: (c: Catalog) => void) =>
  fresh(`catalog:${bank}`, () => {
    // Several parts of a page ask together and share one request; a later page asks again.
    if (Date.now() - (asked.get(bank) ?? 0) > 5000) { catalogs.delete(bank); asked.set(bank, Date.now()); }
    return getCatalog(bank);
  }, show, true).catch(() => {});

/* Fetch a bank's catalog ahead of its page (lib/warm.ts). */
export const warmCatalog = (bank: string) => warm(`catalog:${bank}`, () => {
  catalogs.delete(bank); asked.set(bank, Date.now());
  return getCatalog(bank);
}, true);

/* Starting a test answers with the test itself, ready to sit. */
export const startTest = (o: StartOptions) => api<{ id: string; count: number; short: boolean; attempt: OpenAttempt }>("/api/study/start", { body: o });
const fetchAttempt = (id: string) => api<OpenAttempt | { finished: true; id: string }>(`/api/study/attempt?id=${encodeURIComponent(id)}`);
/* A copy fetched a moment ago, when its link was pointed at, is used as it is; anything saved since asks again. */
export const getOpenAttempt = (id: string) => cached(`attempt:${id}`, () => fetchAttempt(id));
export const warmAttempt = (id: string) => warm(`attempt:${id}`, () => fetchAttempt(id));
export const saveAnswer = (id: string, idx: number, answer: number | null, flagged: boolean, seconds?: number, flagOnly = false) =>
  api("/api/study/answer", { body: { id, idx, answer, flagged, seconds, ...(flagOnly ? { flagOnly: true } : {}) } });
export const savePosition = (id: string, p: { behind: number[]; returned: number[]; closed: number[] }) => api("/api/study/position", { body: { id, ...p } });
export const checkAnswer = (id: string, idx: number, answer: number, seconds?: number) => api<{ answer: number; reveal: Question; stats: Stats | null }>("/api/study/check", { body: { id, idx, answer, seconds } });
/* Tutor sets: the result of the question on screen, fetched while it is being read, so Submit can show it at once
   (peekAnswer) and only has to lock the answer in behind it (lockAnswer). Kept in memory only. */
export const peekAnswer = (id: string, idx: number) => api<{ reveal: Question; stats: Stats | null }>(`/api/study/peek?id=${encodeURIComponent(id)}&idx=${idx}`);
export const lockAnswer = (id: string, idx: number, answer: number, seconds?: number) => api<{ answer: number }>("/api/study/check", { body: { id, idx, answer, seconds, quiet: true } });
/* How many of a selection are unused, incorrect, marked, omitted and correct for this student. */
export const getPool = (o: Pick<StartOptions, "bank" | "subject" | "subjects" | "chapters" | "topic">) => {
  const p = new URLSearchParams();
  if (o.bank) p.set("bank", o.bank);
  if (o.subject) p.set("subject", o.subject);
  if (o.subjects?.length) p.set("subjects", o.subjects.join("|"));
  if (o.chapters?.length) p.set("chapters", o.chapters.join("|"));
  if (o.topic) p.set("topic", o.topic);
  return cached(`pool:${p}`, () => api<Pool>(`/api/study/pool?${p}`));
};
/* Submitting answers with the results themselves, which are kept for the results page to open with. */
/* The same counts for every chapter of a bank at once: the practice screen adds up whatever is ticked, with no
   request per tick. */
export type ChapterPool = Pool & { subject: string; chapter: string };
const fetchPools = (bank: string) => api<{ bank: string; chapters: ChapterPool[] }>(`/api/study/pool?by=chapter&bank=${encodeURIComponent(bank)}`).then((r) => r.chapters);
export const watchPools = (bank: string, show: (p: ChapterPool[]) => void) => fresh(`pools:${bank}`, () => fetchPools(bank), show, true).catch(() => {});
export const warmPools = (bank: string) => warm(`pools:${bank}`, () => fetchPools(bank), true);
export function sumPools(list: ChapterPool[], subjects: string[], chapters: string[]): Pool {
  const out: Pool = { total: 0, unused: 0, incorrect: 0, marked: 0, omitted: 0, correct: 0, markedIn: { unused: 0, incorrect: 0, omitted: 0, correct: 0 } };
  for (const c of list) {
    if ((subjects.length && !subjects.includes(c.subject)) || (chapters.length && !chapters.includes(c.chapter))) continue;
    for (const k of ["total", "unused", "incorrect", "marked", "omitted", "correct"] as const) out[k] += c[k];
    for (const k of ["unused", "incorrect", "omitted", "correct"] as const) out.markedIn[k] += c.markedIn[k];
  }
  return out;
}
export const finishTest = (id: string) => api<{ id: string; empty?: boolean; review?: Review }>("/api/study/finish", { body: { id } })
  .then((r) => { if (r.review) keepFresh(`review:${r.id}`, r.review); return r; });
export const getReview = (id: string) => api<Review>(`/api/study/review?id=${encodeURIComponent(id)}`);
/* A submitted test doesn't change, so its results show at once from the copy in memory (they carry answers and
   explanations, so that is the only place they are kept) while a fresh copy is read behind it. */
export const watchReview = (id: string, show: (r: Review) => void) => fresh(`review:${id}`, () => getReview(id), show);
export const warmReview = (id: string) => { if (seen(`review:${id}`) === undefined) warm(`review:${id}`, () => getReview(id)); };
export const getHistory = () => api<{ tests: TestResult[] }>("/api/study/history").then((r) => r.tests);
export const watchHistory = (show: (t: TestResult[]) => void) => fresh("history", getHistory, show, true);
/* Sets and tests started and not ended yet (Results, "In progress"). */
export type OpenTest = { id: string; kind: TestResult["kind"]; mode: string; title: string; date: string; total: number; done: number; /* seconds left on the clock; null without one */ left?: number | null };
export const getOpenTests = () => api<{ open: OpenTest[] }>("/api/study/open").then((r) => r.open);
export const warmHistory = () => warm("history", getHistory, true);
/* These two carry answers and explanations, so they are remembered only while the tab stays open on the site. */
export const warmMistakes = () => { warm("mistakes", getMistakes); warm("bookmarks", getBookmarks); };
export const watchMistakes = (show: (m: Mistake[]) => void) => fresh("mistakes", getMistakes, show);
export const watchBookmarks = (show: (q: Question[]) => void) => fresh("bookmarks", getBookmarks, show);
export const getMistakes = () => api<{ mistakes: Mistake[] }>("/api/study/mistakes").then((r) => r.mistakes);
export const getBookmarks = () => api<{ bookmarks: Question[] }>("/api/study/bookmarks").then((r) => r.bookmarks);
export const setBookmark = (questionId: string, on: boolean) => api("/api/study/bookmark", { body: { questionId, on } });
export const reportQuestion = (questionId: string, reason: string, details: string) => api("/api/study/report", { body: { questionId, reason, details } });

/* Where a test link goes: /test with what to ask, which the test screen turns into a saved test. */
export function testHref(o: StartOptions): string {
  const p = new URLSearchParams({ kind: o.kind });
  if (o.bank && o.bank !== "mdcat") p.set("bank", o.bank);
  if (o.subject) p.set("subject", o.subject);
  if (o.subjects?.length) p.set("subjects", o.subjects.join("|"));
  if (o.chapters?.length) p.set("chapters", o.chapters.join("|"));
  if (o.topic) p.set("topic", o.topic);
  if (o.count) p.set("count", String(o.count));
  if (o.from && o.from !== "all") p.set("from", o.from);
  if (o.filters?.length) p.set("filters", o.filters.join("|"));
  if (o.tutor !== undefined) p.set("tutor", o.tutor ? "1" : "0");
  if (o.timed !== undefined) p.set("timed", o.timed ? "1" : "0");
  if (o.ids?.length) p.set("ids", o.ids.join(","));
  if (o.mock) p.set("mock", String(o.mock));
  if (o.paper) p.set("paper", String(o.paper));
  if (o.body) p.set("body", o.body);
  if (o.title) p.set("title", o.title);
  if (o.retry) p.set("retry", "1");
  return `/test?${p}`;
}

export function readTestHref(search: string): StartOptions {
  const p = new URLSearchParams(search);
  const kinds: Kind[] = ["practice", "timed", "mock", "mini-mock", "past-paper"];
  const legacy = p.get("mode") === "timed" ? "timed" : p.get("mode") === "mock" ? (p.get("paper") ? "past-paper" : "mock") : "practice";
  const kind = kinds.find((k) => k === p.get("kind")) ?? legacy;
  const list = (k: string, sep: string) => p.get(k)?.split(sep).filter(Boolean);
  return {
    kind,
    bank: p.get("bank") ?? undefined,
    subject: p.get("subject") ?? undefined,
    subjects: list("subjects", "|"),
    chapters: list("chapters", "|"),
    topic: p.get("topic") ?? undefined,
    count: Number(p.get("count")) || undefined,
    from: (p.get("from") as StartOptions["from"]) ?? undefined,
    filters: list("filters", "|")?.filter((f): f is Filter => (filters as readonly string[]).includes(f)),
    tutor: p.has("tutor") ? p.get("tutor") === "1" : undefined,
    timed: p.has("timed") ? p.get("timed") === "1" : undefined,
    ids: list("ids", ","),
    mock: Number(p.get("mock")) || undefined,
    paper: Number(p.get("paper")) || undefined,
    body: p.get("body") ?? undefined,
    title: p.get("title") ?? undefined,
    retry: p.get("retry") === "1" || undefined,
  };
}
