import { describe, expect, it } from "vitest";
import ids from "../../lib/public-ids.json";
import { readSets } from "../carry";

const id = "3f2b8c1e-1111-4222-8333-944455556666";
const now = Date.UTC(2026, 11, 25);
const [a, b] = ids as [string, string];

describe("readSets", () => {
  it("keeps answers to public questions only", () => {
    const [s] = readSets([{ id, title: "Cells", at: now - 1000, answers: { [a]: 2, [b]: 0, "NOT-PUBLIC": 1 } }], now);
    expect(s).toEqual({ id, title: "Cells", at: now - 1000, answers: [[a, 2], [b, 0]] });
  });
  it("drops options that can't exist, bad ids, repeats and empty sets", () => {
    expect(readSets([{ id, answers: { [a]: 7 } }, { id: "x", answers: { [a]: 1 } }, "no", null], now)).toEqual([]);
    expect(readSets([{ id, answers: { [a]: 1 } }, { id, answers: { [b]: 1 } }], now)).toHaveLength(1);
    expect(readSets("nope", now)).toEqual([]);
  });
  it("keeps the time inside the last 60 days", () => {
    const at = (t: unknown) => readSets([{ id, at: t, answers: { [a]: 1 } }], now)[0]!.at;
    expect(at(now + 5e9)).toBe(now);
    expect(at(0)).toBe(now - 60 * 864e5);
    expect(at("soon")).toBe(now);
  });
});
