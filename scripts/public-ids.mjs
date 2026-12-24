/* lib/public-ids.json: the id of every question whose answer is already shown on a free public page. Answers a visitor
   gives there can be brought into their account (server/carry.ts), and only for these. Written on every build, so a
   question added to the public pages counts from its first day. */
import { readFileSync, writeFileSync } from "node:fs";

const ids = new Set();
const walk = (x) => {
  if (Array.isArray(x)) return x.forEach(walk);
  if (!x || typeof x !== "object") return;
  if (typeof x.id === "string" && Array.isArray(x.options) && typeof x.answer === "number") ids.add(x.id);
  else Object.values(x).forEach(walk);
};
walk(JSON.parse(readFileSync("lib/public-data.json", "utf8")));
if (ids.size < 1000) throw new Error(`public-ids: only ${ids.size} questions found, which cannot be right`);
writeFileSync("lib/public-ids.json", JSON.stringify([...ids].sort()) + "\n");
console.log(`public-ids.json: ${ids.size} questions`);
