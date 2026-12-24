import { describe, expect, it } from "vitest";
import { effectivePlan } from "../users";

const now = Date.UTC(2026, 11, 25);
const student = { role: "student", test: null, plan: "free", plan_expires_at: null } as const;

describe("free trial", () => {
  it("opens while it runs, then falls back to free", () => {
    expect(effectivePlan({ ...student, trial_ends_at: now + 1000 }, now)).toBe("trial");
    expect(effectivePlan({ ...student, trial_ends_at: now - 1000 }, now)).toBe("free");
    expect(effectivePlan({ ...student, trial_ends_at: null }, now)).toBe("free");
    expect(effectivePlan({ ...student }, now)).toBe("free"); // read without the column
  });
  it("a paid plan wins over the trial, so buying during it is a first purchase, not a renewal", () => {
    expect(effectivePlan({ ...student, plan: "monthly", plan_expires_at: now + 1000, trial_ends_at: now + 1000 }, now)).toBe("monthly");
  });
});
