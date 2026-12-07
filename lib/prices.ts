/* What the two plans cost an account, by what it is preparing for. Pre-medical uses lib/site.ts prices. Doctors pay
   per exam (Huzaifa 2026-11-24: residency is sold per speciality), with the prices of the residency plan
   (Markhor Prep residency exams plan, 7 Dec 2026):
   - PGET Paper I alone (basic sciences): Rs 999 a month, Rs 2,499 for 3 months.
   - One speciality exam (FCPS Part 1 or PGET, each with Paper I behind it): Rs 1,999 a month, Rs 4,499 for 3 months.
   - The other exam of the same speciality (FCPS and PGET Medicine, say): Rs 500 a month, Rs 1,000 for 3 months more.
   - A second speciality costs its own price again.
   No imports beyond lib/exams.ts and lib/site.ts, so the server and the pages share it. */
import { examById } from "./exams";
import { prices } from "./site";

export type PlanPrices = { season: number; monthly: number };
const rs = (s: string) => Number(s.replace(/,/g, ""));

export const premedPrices: PlanPrices = { season: rs(prices.three), monthly: rs(prices.monthly) };
export const doctorPrices = {
  paper1: { season: 2499, monthly: 999 },
  speciality: { season: 4499, monthly: 1999 },
  addOn: { season: 1000, monthly: 500 },
} as const;

/* The full price of each plan for an account's area and exams (before any renewal discount). */
export function planPrices(area: string | null | undefined, exams: string[]): PlanPrices {
  if (area !== "doctors") return premedPrices;
  const mine = exams.map(examById).filter((e) => e?.area === "doctors");
  const bySpeciality = new Map<string, number>();
  for (const e of mine) if (e!.speciality) bySpeciality.set(e!.speciality, (bySpeciality.get(e!.speciality) ?? 0) + 1);
  if (!bySpeciality.size) return { ...doctorPrices.paper1 };
  const total = { season: 0, monthly: 0 };
  for (const n of bySpeciality.values()) {
    total.season += doctorPrices.speciality.season + (n - 1) * doctorPrices.addOn.season;
    total.monthly += doctorPrices.speciality.monthly + (n - 1) * doctorPrices.addOn.monthly;
  }
  return total;
}
