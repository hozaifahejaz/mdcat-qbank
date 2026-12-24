/* Small display helpers shared by the signed-in screens. Times are shown in Pakistan time whatever the device says. */
import type { TestResult } from "@/lib/dashboard-data";
import type { StudentUser } from "@/lib/user";

export const tz = "Asia/Karachi";

/* Urdu in a question (the LAT Urdu section, Urdu words quoted in an explanation). Text whose first letter is Urdu reads
   right to left; any Urdu gets the taller line the Nastaliq script needs (globals.css, [data-ur]). English text is
   left as it is. */
const URDU = /[\u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF]/;
const LETTER = /[A-Za-z\u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF]/;
export function script(s: string | null | undefined): { dir?: "rtl"; lang?: "ur"; "data-ur"?: "" } {
  if (!s || !URDU.test(s)) return {};
  const first = s.match(LETTER)?.[0];
  return first && URDU.test(first) ? { dir: "rtl", lang: "ur", "data-ur": "" } : { "data-ur": "" };
}
export const day = (iso: string) => new Date(iso).toLocaleDateString("en-GB", { day: "numeric", month: "short", timeZone: tz });
/* "1 Jan 2026": a short date that keeps its year. */
export const dayYear = (iso: string) => new Date(iso).toLocaleDateString("en-GB", { day: "numeric", month: "short", year: "numeric", timeZone: tz });
/* "11 Dec, 9:40 pm": a day and the time of day, so several tests on one day can be told apart. */
export const dayTime = (iso: string) => `${day(iso)}, ${new Date(iso).toLocaleTimeString("en-GB", { hour: "numeric", minute: "2-digit", hour12: true, timeZone: tz }).replace(/\s?([ap])\.?m\.?$/i, " $1m").toLowerCase()}`;
export const fullDay = (iso: string) => new Date(iso).toLocaleDateString("en-GB", { day: "numeric", month: "long", year: "numeric", timeZone: tz });
export const pct = (n: number, d: number) => (d ? Math.round((n / d) * 100) : 0);

/* Accuracy band, always shown with its words so it never rests on colour alone. */
export function band(p: number) {
  return p >= 75 ? { cls: "good", word: "Strong" } : p >= 60 ? { cls: "warn", word: "Getting there" } : { cls: "bad", word: "Needs work" };
}

/* A score is only judged once there are enough answers behind it; three right out of five says little. */
export const ENOUGH = 10;
export const judged = (answered: number) => answered >= ENOUGH;

/* 4210 seconds → "1:10:10"; under an hour → "12:05". */
export function clock(sec: number) {
  const s = Math.max(0, Math.round(sec));
  const h = Math.floor(s / 3600), m = Math.floor((s % 3600) / 60), r = s % 60;
  const mm = String(m).padStart(h ? 2 : 1, "0"), ss = String(r).padStart(2, "0");
  return h ? `${h}:${mm}:${ss}` : `${mm}:${ss}`;
}

export const kindNames: Record<TestResult["kind"], string> = {
  mock: "Mock",
  "mini-mock": "Mini mock",
  timed: "Timed test",
  practice: "Practice",
  "past-paper": "Past paper",
};

export const planNames: Record<StudentUser["plan"], string> = {
  free: "Free plan",
  trial: "Free trial",
  season: "3-month plan",
  bundle: "Full access",
  monthly: "1-month plan",
};

export const letters = ["A", "B", "C", "D", "E"];

/* "2 h 41 min", "18 min": time left or taken, for reading rather than counting down. */
export const span = (seconds: number) => {
  const m = Math.max(1, Math.round(seconds / 60));
  return m < 60 ? `${m} min` : `${Math.floor(m / 60)} h${m % 60 ? ` ${m % 60} min` : ""}`;
};
/* A finished test's minutes; empty when no time was kept for it. */
export const mins = (n: number) => (n > 0 ? `${n} min` : "");
