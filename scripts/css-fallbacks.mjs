/* Runs after `next build`: gives older Safari (iPads and iPhones before iOS/iPadOS 16.2) a colour it understands
   wherever the site uses color-mix().

   Those browsers throw away any declaration with color-mix() in it, so the sticky top bar turns see-through, tinted
   cards lose their tint and some borders fall back to black. Before each such declaration this adds a plain one with
   the colour that dominates the mix (or transparent for a faint tint). Older browsers keep the plain one; newer ones
   read the next line and get the exact mix, so nothing changes for them. Built CSS files and inline <style> blocks
   in the pages are both covered. */
import { readFileSync, readdirSync, statSync, unlinkSync, writeFileSync } from "node:fs";
import { createHash } from "node:crypto";
import { join } from "node:path";
import postcss from "postcss";

const OUT = "out";

function closeParen(s, open) {
  let depth = 0;
  for (let i = open; i < s.length; i++) {
    if (s[i] === "(") depth++;
    else if (s[i] === ")" && --depth === 0) return i;
  }
  return -1;
}
function splitTop(s) {
  const parts = []; let depth = 0, start = 0;
  for (let i = 0; i < s.length; i++) {
    if (s[i] === "(") depth++;
    else if (s[i] === ")") depth--;
    else if (s[i] === "," && depth === 0) { parts.push(s.slice(start, i).trim()); start = i + 1; }
  }
  parts.push(s.slice(start).trim());
  return parts;
}
const stop = (s) => { const m = s.match(/^(.*?)\s+(\d+(?:\.\d+)?)%$/); return m ? { color: m[1].trim(), pct: Number(m[2]) } : { color: s.trim(), pct: null }; };
/* color-mix(in srgb, A p%, B) → A when p is at least half, else B. */
function plainOf(value) {
  let i;
  while ((i = value.indexOf("color-mix(")) !== -1) {
    const open = i + "color-mix".length, close = closeParen(value, open);
    if (close === -1) return null;
    const args = splitTop(value.slice(open + 1, close));
    if (args.length !== 3) return null;
    const a = stop(args[1]), b = stop(args[2]);
    const pa = a.pct ?? (b.pct != null ? 100 - b.pct : 50);
    value = value.slice(0, i) + (pa >= 50 ? a.color : b.color) + value.slice(close + 1);
  }
  return value;
}
const fallbacks = {
  postcssPlugin: "color-mix-fallback",
  Declaration(decl) {
    if (!decl.value.includes("color-mix(") || decl.prop.startsWith("--")) return;
    // Tailwind's own reset already guards its uses with @supports.
    for (let p = decl.parent; p; p = p.parent) if (p.type === "atrule" && p.params.includes("color-mix")) return;
    const prev = decl.prev();
    if (prev && prev.type === "decl" && prev.prop === decl.prop && !prev.value.includes("color-mix(")) return;
    const plain = plainOf(decl.value);
    if (plain && plain !== decl.value) decl.cloneBefore({ value: plain });
  },
};
const fix = async (css) => (await postcss([fallbacks]).process(css, { from: undefined })).css;

let files = 0;
/* A changed file gets a new name: the old name is cached for a year (immutable) by Cloudflare and by browsers, so
   new content under it would never be seen. Every page, script and payload that names it is updated to match. */
const renamed = new Map();
const chunks = join(OUT, "_next", "static", "chunks");
for (const f of readdirSync(chunks).filter((f) => f.endsWith(".css"))) {
  const p = join(chunks, f), css = readFileSync(p, "utf8");
  if (!css.includes("color-mix(")) continue;
  const fixed = await fix(css);
  const name = `${f.slice(0, -4)}-${createHash("sha256").update(fixed).digest("hex").slice(0, 8)}.css`;
  writeFileSync(join(chunks, name), fixed); unlinkSync(p);
  renamed.set(f, name); files++;
}
const walkAll = (dir) => readdirSync(dir).flatMap((f) => { const p = join(dir, f); return statSync(p).isDirectory() ? walkAll(p) : [p]; });
const named = new RegExp(`/_next/static/chunks/(${[...renamed.keys()].map((k) => k.replace(/[.*+?^${}()|[\]\\-]/g, "\\$&")).join("|")})`, "g");
if (renamed.size) for (const p of walkAll(OUT).filter((p) => /\.(html|js|txt|json|rsc)$/.test(p))) {
  const text = readFileSync(p, "utf8");
  const next = text.replace(named, (_, f) => `/_next/static/chunks/${renamed.get(f)}`);
  if (next !== text) writeFileSync(p, next);
}
const walk = (dir) => readdirSync(dir).flatMap((f) => { const p = join(dir, f); return statSync(p).isDirectory() ? (f === "_next" ? [] : walk(p)) : [p]; });
for (const p of walk(OUT).filter((p) => p.endsWith(".html"))) {
  const html = readFileSync(p, "utf8");
  if (!html.includes("color-mix(")) continue;
  let out = "", last = 0;
  for (const m of html.matchAll(/(<style[^>]*>)([\s\S]*?)(<\/style>)/g)) {
    out += html.slice(last, m.index) + m[1] + (m[2].includes("color-mix(") ? await fix(m[2]) : m[2]) + m[3];
    last = m.index + m[0].length;
  }
  out += html.slice(last);
  if (out !== html) { writeFileSync(p, out); files++; }
}
console.log(`css fallbacks: color-mix fallbacks added in ${files} files`);
