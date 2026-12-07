/* Writes lib/paper-chapters.json: the chapter of every past paper question that the public pages show (UHS papers and
   other bodies' papers in lib/public-data.json), so the chapter-wise past paper pages can gather them.

   The chapters come from the migrations, the same files that put the questions in the database: the last statement
   that sets a question's chapter wins. Each paper's per-chapter counts in public-data.json come from the live database,
   so they are the check: if the two ever disagree the build says so and the chapter pages leave out what they can't
   place, rather than show a question under the wrong chapter. Runs before every build (package.json). */
import { readFileSync, readdirSync, writeFileSync } from "node:fs";

const data = JSON.parse(readFileSync("lib/public-data.json", "utf8"));
const papers = [data.paper, ...data.older, ...(data.boards ?? [])];
const wanted = new Set(papers.flatMap((p) => p.samples.map((q) => q.id)));
const unq = (s) => s.replace(/''/g, "'");

const chapter = {};
for (const f of readdirSync("migrations").filter((x) => x.endsWith(".sql")).sort()) {
  const sql = readFileSync(`migrations/${f}`, "utf8");
  // Inserted rows: ('ID', 'Subject', 'Chapter', ...
  for (const m of sql.matchAll(/\(\s*'([A-Z]+-\d+)',\s*'(?:Biology|Chemistry|Physics|English|Logical Reasoning|Mathematics)',\s*'((?:[^']|'')+)',/g)) {
    if (wanted.has(m[1])) chapter[m[1]] = unq(m[2]);
  }
  // Moves: UPDATE questions SET chapter = '...' WHERE id = 'ID' / WHERE id IN ('ID', ...)
  for (const m of sql.matchAll(/UPDATE questions SET chapter = '((?:[^']|'')+)'\s+WHERE id (?:= '([A-Z]+-\d+)'|IN \(([^)]*)\))/g)) {
    const ids = m[2] ? [m[2]] : [...m[3].matchAll(/'([A-Z]+-\d+)'/g)].map((x) => x[1]);
    for (const id of ids) if (wanted.has(id)) chapter[id] = unq(m[1]);
  }
}

let off = 0;
for (const p of papers) {
  const n = {};
  for (const q of p.samples) n[`${q.subject}/${chapter[q.id]}`] = (n[`${q.subject}/${chapter[q.id]}`] ?? 0) + 1;
  for (const [subject, list] of Object.entries(p.chapters)) for (const c of list) {
    if ((n[`${subject}/${c.chapter}`] ?? 0) !== c.n) {
      off++;
      console.warn(`paper-chapters: ${p.body ?? "UHS"} ${p.year} ${subject}/${c.chapter}: database ${c.n}, migrations ${n[`${subject}/${c.chapter}`] ?? 0}`);
    }
  }
}
// A paper whose counts disagree is left out whole, so no page shows a question under a chapter the database doesn't.
const trusted = new Set();
for (const p of papers) {
  const n = {};
  for (const q of p.samples) n[`${q.subject}/${chapter[q.id]}`] = (n[`${q.subject}/${chapter[q.id]}`] ?? 0) + 1;
  if (Object.entries(p.chapters).every(([s, list]) => list.every((c) => (n[`${s}/${c.chapter}`] ?? 0) === c.n))) for (const q of p.samples) trusted.add(q.id);
}
const out = Object.fromEntries(Object.entries(chapter).filter(([id]) => trusted.has(id)).sort());
writeFileSync("lib/paper-chapters.json", JSON.stringify(out) + "\n");
console.log(`paper-chapters.json: ${Object.keys(out).length} of ${wanted.size} questions placed${off ? `, ${off} counts disagree` : ""}`);
