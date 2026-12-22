import { describe, expect, it } from "vitest";
import { CELL, GRID, decode, encode, luminance, residual } from "../../lib/watermark";

/* A flat page with the code laid over it, each marked block shifted by `shift` in red, green and blue. */
function page(id: string, shift: [number, number, number]) {
  const w = 1200, h = 700, cells = encode(id), d = new Uint8ClampedArray(w * h * 4);
  for (let y = 0; y < h; y++) {
    for (let x = 0; x < w; x++) {
      const on = cells[(Math.floor(y / CELL) % GRID) * GRID + (Math.floor(x / CELL) % GRID)]!;
      const p = (y * w + x) * 4;
      [245, 248, 247].forEach((v, k) => { d[p + k] = v - on * shift[k]!; });
      d[p + 3] = 255;
    }
  }
  return decode(residual(luminance(d, w * h), w, h))?.id;
}

describe("the coded watermark", () => {
  it("reads the grey mark", () => expect(page("725E2247", [2, 2, 2])).toBe("725E2247"));
  it("reads the soft mark of the laptop player", () => expect(page("725E2247", [1, 0, 1])).toBe("725E2247"));
});
