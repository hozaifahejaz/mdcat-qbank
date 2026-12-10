import { describe, expect, it } from "vitest";
import { banksFor, cleanExams, examById } from "../../lib/exams";
import { everyBank } from "../../lib/banks";
import { planPrices, premedPrices } from "../../lib/prices";
import { doctorHome, optionCount } from "../../lib/qc";
import { MOCKS, mockCount, mockFormat, mockFormats } from "../../lib/site";
import { chosen, testing } from "../users";

describe("doctors area", () => {
  it("gives a doctors' paper only as many mocks as its pool fills without repeats", () => {
    const pool: Record<string, number> = { Medicine: 480 };
    expect(mockCount(mockFormats.pmed, (s) => pool[s] ?? 0)).toBe(4);
    expect(mockCount(mockFormats.psurg, () => 0)).toBe(0);
    expect(mockCount(mockFormats.bsc, () => 5000)).toBe(MOCKS);
    expect(mockCount(mockFormats.mdcat, () => 0)).toBe(MOCKS);
  });

  it("keeps doctor exams away from students while the area is off", () => {
    expect(cleanExams("doctors", ["pget-med"])).toEqual([]);
    expect(chosen({ area: "doctors", exams: "pget-med" }).area).toBe("medical");
  });

  it("lets an admin test doctor exams", () => {
    const t = testing({ role: "admin", test: JSON.stringify({ plan: "paid", area: "doctors", exams: ["fcps-med", "pget-med"] }) });
    expect(t?.exams).toEqual(["fcps-med", "pget-med"]);
    expect(banksFor(t!.exams).map((b) => b.id).sort()).toEqual(["bsc", "fmed", "pmed"]);
    expect(testing({ role: "student", test: JSON.stringify({ plan: "paid", area: "doctors", exams: ["fcps-med"] }) })).toBeNull();
  });

  it("gives every doctor exam its own bank with Paper I behind it", () => {
    for (const id of ["fcps-med", "pget-med", "fcps-surg", "pget-surg", "fcps-gyn", "pget-gyn"]) {
      const e = examById(id)!;
      expect(e.banks).toContain("bsc");
      expect(everyBank.some((b) => b.id === e.bank)).toBe(true);
    }
  });

  it("prices doctors per exam and speciality", () => {
    expect(planPrices("medical", ["mdcat"])).toEqual(premedPrices);
    expect(planPrices("doctors", ["pget-1"])).toEqual({ season: 2499, monthly: 999 });
    expect(planPrices("doctors", ["pget-med"])).toEqual({ season: 4499, monthly: 1999 });
    expect(planPrices("doctors", ["pget-med", "fcps-med"])).toEqual({ season: 5499, monthly: 2499 });
    expect(planPrices("doctors", ["pget-med", "fcps-surg"])).toEqual({ season: 8998, monthly: 3998 });
    expect(planPrices("doctors", ["pget-1", "pget-med"])).toEqual({ season: 4499, monthly: 1999 });
  });

  it("lays out each doctor paper as 100 MCQs in 2 hours from its own bank's subjects", () => {
    for (const id of ["bsc", "pmed", "psurg", "pgyn", "fmed", "fsurg", "fgyn"] as const) {
      const f = mockFormats[id];
      expect(f.split.reduce((n, p) => n + p.count, 0)).toBe(100);
      expect(f.minutes).toBe(120);
      const bank = everyBank.find((b) => b.id === id)!;
      for (const p of f.split) expect(bank.subjects.map((s) => s.name)).toContain(p.subject);
    }
    expect(mockFormat("fmed").noBack).toBe(true);
    expect(mockFormat("bsc").noBack).toBeFalsy();
    expect(mockFormat("fsc1").id).toBe("mdcat");
  });

  it("gives doctor subjects five options and a home bank", () => {
    expect(optionCount("Anatomy")).toBe(5);
    expect(optionCount("Biology")).toBe(4);
    for (const bank of Object.values(doctorHome)) expect(everyBank.some((b) => b.id === bank)).toBe(true);
  });
});
