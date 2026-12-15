/* Writes lib/public-data.json: the questions shown on the public study pages (/mdcat/...), and the counts beside them.

   Run it after the bank changes:  npx wrangler d1 migrations apply mdcat-qbank-eu --local && node scripts/public-samples.mjs
   It reads the local copy of the database that wrangler keeps, so what it writes is what the migrations hold. The
   file is committed, which keeps the site build free of any database.

   What goes public: for each MDCAT chapter, its free-set questions (up to five), topped up to fifteen with easy or
   moderate questions that need no figure, one per topic first, then on three chapters a few figure questions
   (FIGURES). For the AKU test, three questions from each Mathematics chapter and each science's reasoning chapter (the `aku` block). For the 2026 paper, every question (the whole paper is free to solve on its page) and
   the count of questions per chapter. For each topic page (lib/topic-match.json), up to fifteen more questions on that
   topic that no chapter page shows, and how many past paper questions were on it. Everything else stays behind sign-in.

   ONLY=boards node scripts/public-samples.mjs  does the same for the `boards` block (other bodies' papers).
   ONLY=older node scripts/public-samples.mjs  adds UHS papers missing from the `older` block, keeping the rest.
   ONLY=topics node scripts/public-samples.mjs  rewrites just the `topics` block and leaves the rest of the file as it is,
   so a local database that differs a little from the live one cannot change the other pages. */
import { DatabaseSync } from "node:sqlite";
import { readdirSync, readFileSync, statSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const dir = join(".wrangler", "state", "v3", "d1", "miniflare-D1DatabaseObject");
const file = readdirSync(dir).filter((f) => f.endsWith(".sqlite") && f !== "metadata.sqlite")
  .map((f) => join(dir, f)).sort((a, b) => statSync(b).size - statSync(a).size)[0];
if (!file) throw new Error("public-samples: no local database. Run the migrations with --local first.");
const db = new DatabaseSync(file, { readOnly: true });
const all = (sql, ...args) => db.prepare(sql).all(...args);

const shape = (r) => ({ id: r.id, topic: r.topic, stem: r.stem, options: JSON.parse(r.options), answer: r.answer, why: r.why, wrong: JSON.parse(r.wrong || "{}") });
const cols = "s.id, s.topic, s.stem, s.options, s.answer, s.why, s.wrong";
const inMdcat = "s.paper IS NULL AND s.open_reports < 3 AND s.id NOT IN (SELECT id FROM questions WHERE mdcat = 0)";

// Other boards' papers (paper_sets) count in the chapter totals but are shown on their own paper page, not as chapter samples.
const notSet = "s.id NOT IN (SELECT question_id FROM paper_sets)";
const PER = 15;
const plain = "(s.figure IS NULL OR s.figure = '') AND s.difficulty IN ('easy', 'moderate') AND length(s.why) > 150";
/* Up to n rows, one per topic not yet shown first, then in id order. */
function spread(rows, n, shown = []) {
  const topics = new Set(shown), pick = [];
  for (const r of rows) { if (pick.length >= n) break; if (!topics.has(r.topic)) { topics.add(r.topic); pick.push(r); } }
  for (const r of rows) { if (pick.length >= n) break; if (!pick.includes(r)) pick.push(r); }
  return pick;
}

/* A few figure questions, added after the other samples on the chapters where the paper prints diagrams, so the
   public pages show what the bank's drawings look like. Picked by hand for clear figures. */
const FIGURES = {
  "Logical Reasoning/Patterns and sequences": ["LR-1017", "LR-1025", "LR-1035"],
  "Chemistry/Organic chemistry": ["CHE-2017", "CHE-2029", "CHE-2031"],
  "Physics/Force and motion": ["PHY-2001", "PHY-2007"],
};
const figured = (subject, chapter) => (FIGURES[`${subject}/${chapter}`] ?? [])
  .map((id) => all(`SELECT ${cols}, s.figure FROM served s WHERE s.id = ?`, id)[0]).filter(Boolean)
  .map((r) => ({ ...shape(r), figure: r.figure }));

const chapters = {};
for (const c of all(`SELECT s.subject, s.chapter, count(*) AS total FROM served s WHERE ${inMdcat} GROUP BY 1, 2 ORDER BY 1, 2`)) {
  const free = all(`SELECT ${cols} FROM served s WHERE ${inMdcat} AND s.subject = ? AND s.chapter = ? AND s.free = 1 AND ${notSet} ORDER BY s.id LIMIT 5`, c.subject, c.chapter);
  const rest = all(
    `SELECT ${cols} FROM served s WHERE ${inMdcat} AND s.subject = ? AND s.chapter = ? AND s.free = 0 AND ${plain} AND ${notSet} ORDER BY s.id`,
    c.subject, c.chapter);
  const more = spread(rest, PER - free.length, free.map((q) => q.topic));
  (chapters[c.subject] ??= {})[c.chapter] = { total: c.total, samples: [...[...free, ...more].map(shape), ...figured(c.subject, c.chapter)] };
}

/* One past paper: how many questions each chapter gave, and every question (the whole paper is public and free to
   solve), in the order of the paper: subject by subject, then by question id. */
function paperOf(year) {
  const p = { year, total: 0, chapters: {}, samples: [] };
  for (const c of all("SELECT s.subject, s.chapter, count(*) AS n FROM served s WHERE s.paper = ? GROUP BY 1, 2 ORDER BY 1, n DESC, 2", year)) {
    (p.chapters[c.subject] ??= []).push({ chapter: c.chapter, n: c.n });
    p.total += c.n;
  }
  for (const subject of ["Biology", "Chemistry", "Physics", "English", "Logical Reasoning"]) {
    for (const r of all(`SELECT ${cols}, s.figure FROM served s WHERE s.paper = ? AND s.subject = ? ORDER BY s.id`, year, subject)) {
      p.samples.push({ subject, ...shape(r), ...(r.figure ? { figure: r.figure } : {}) });
    }
  }
  return p;
}
// `paper` is the latest paper, which the chapter and subject pages count from; `older` holds the papers before it.
const paper = paperOf(2026);
const older = [paperOf(2025), paperOf(2024), paperOf(2023), paperOf(2022), paperOf(2019), paperOf(2018), paperOf(2017), paperOf(2016), paperOf(2015), paperOf(2014), paperOf(2013), paperOf(2012), paperOf(2011), paperOf(2010), paperOf(2009), paperOf(2008)];

/* Papers of the other testing bodies (KMU, SZABMU, SIBA...), listed in paper_sets by body, year and question number,
   shaped like paperOf and in the paper's own order. */
function setOf(body, year) {
  const p = { body, year, total: 0, chapters: {}, samples: [] };
  const rows = all(`SELECT ${cols}, s.subject, s.chapter, s.figure FROM paper_sets ps JOIN served s ON s.id = ps.question_id WHERE ps.body = ? AND ps.year = ? ORDER BY ps.n`, body, year);
  const per = {};
  for (const r of rows) { per[r.subject] ??= {}; per[r.subject][r.chapter] = (per[r.subject][r.chapter] ?? 0) + 1; }
  for (const subject of ["Biology", "Chemistry", "Physics", "English", "Logical Reasoning"]) {
    if (!per[subject]) continue;
    p.chapters[subject] = Object.entries(per[subject]).map(([chapter, n]) => ({ chapter, n })).sort((a, b) => b.n - a.n || a.chapter.localeCompare(b.chapter));
    for (const r of rows.filter((x) => x.subject === subject)) p.samples.push({ subject, ...shape(r), ...(r.figure ? { figure: r.figure } : {}) });
  }
  p.total = rows.length;
  return p;
}
const boards = [setOf("KMU", 2025), setOf("KMU", 2024), setOf("SZABMU", 2025), setOf("SZABMU", 2026), setOf("SIBA", 2025), setOf("BUMHS", 2026), setOf("BUMHS", 2025)];

const aku = {};
for (const g of all("SELECT b.subject, b.chapter, count(*) AS n FROM bank_served b WHERE b.bank = 'aku' AND (b.subject = 'Mathematics' OR b.chapter = 'Science reasoning') GROUP BY 1, 2")) {
  const rows = all(`SELECT ${cols} FROM bank_questions b JOIN served s ON s.id = b.question_id WHERE b.bank = 'aku' AND b.subject = ? AND b.chapter = ? AND s.open_reports < 3 AND ${plain} ORDER BY s.id`, g.subject, g.chapter);
  (aku[g.subject] ??= {})[g.chapter] = { total: g.n, samples: spread(rows, 3).map(shape) };
}

/* Topic pages: a topic is a set of the bank's topic labels inside one chapter, picked by a pattern. Questions already shown
   on a chapter page are left out, so a topic page never repeats one. Past papers file the same content under slightly
   different labels, which the same pattern catches. */
const only = process.env.ONLY;
const out = join("lib", "public-data.json");
const before = only ? JSON.parse(readFileSync(out, "utf8")) : null;
const TOPIC_PER = 15;
const shownOnChapters = new Set(Object.values((before ?? { chapters }).chapters).flatMap((s) => Object.values(s)).flatMap((c) => c.samples.map((q) => q.id)));
const topics = {};
const inSets = new Set(all("SELECT question_id AS id FROM paper_sets").map((r) => r.id));
for (const t of JSON.parse(readFileSync(join("lib", "topic-match.json"), "utf8"))) {
  const yes = new RegExp(t.match, "i"), no = t.not ? new RegExp(t.not, "i") : null;
  const fits = (topic) => !!topic && yes.test(topic) && !(no && no.test(topic));
  const bankRows = all(`SELECT ${cols}, s.free, s.figure FROM served s WHERE ${inMdcat} AND s.subject = ? AND s.chapter = ? ORDER BY s.id`, t.subject, t.chapter).filter((r) => fits(r.topic));
  // Leave out near-repeats: a question whose stem opens the same way, or whose right answer is the same, as one before it.
  const seen = new Set();
  // Board papers' questions (paper_sets) are shown on their own paper pages, so they are never topic samples either.
  const fresh = bankRows.filter((r) => !inSets.has(r.id) && !shownOnChapters.has(r.id) && !r.free && !r.figure && length(r.why) > 150).filter((r) => {
    const keys = [`s:${r.stem.toLowerCase().slice(0, 30)}`, `a:${JSON.parse(r.options)[r.answer].toLowerCase()}`];
    if (keys.some((k) => seen.has(k))) return false;
    keys.forEach((k) => seen.add(k));
    return true;
  });
  const pick = spread(fresh, TOPIC_PER);
  const inPapers = all("SELECT s.paper, s.topic FROM served s WHERE s.paper IS NOT NULL AND s.subject = ? AND s.chapter = ?", t.subject, t.chapter).filter((r) => fits(r.topic));
  topics[t.slug] = {
    total: bankRows.length,
    inPapers: inPapers.length,
    years: [...new Set(inPapers.map((r) => r.paper))].sort((a, b) => b - a),
    samples: pick.map(shape),
  };
}
function length(s) { return (s ?? "").length; }

const totals = Object.fromEntries(all(`SELECT s.subject, count(*) AS n FROM served s WHERE ${inMdcat} GROUP BY 1`).map((r) => [r.subject, r.n]));
const bank = all("SELECT count(*) AS n FROM served")[0].n;
const banks = Object.fromEntries(all("SELECT bank, count(*) AS n FROM bank_served GROUP BY 1").map((r) => [r.bank, r.n]));
if (only === "boards") {
  writeFileSync(out, JSON.stringify({ ...before, boards }, null, 1) + "\n");
  console.log(`public-data.json: boards only, ${boards.map((b) => `${b.body} ${b.year} (${b.samples.length})`).join(", ")}`);
  process.exit(0);
}
if (only === "older") {
  // Adds papers that the file doesn't have yet; papers already in it stay exactly as they are.
  const kept = older.map((p) => before.older.find((b) => b.year === p.year) ?? p);
  writeFileSync(out, JSON.stringify({ ...before, older: kept }, null, 1) + "\n");
  console.log(`public-data.json: older papers only, ${kept.map((p) => `${p.year} (${p.samples.length})`).join(", ")}`);
  process.exit(0);
}
if (only === "topics") {
  writeFileSync(out, JSON.stringify({ ...before, topics }, null, 1) + "\n");
  console.log(`public-data.json: topics only, ${Object.values(topics).reduce((n, t) => n + t.samples.length, 0)} questions on ${Object.keys(topics).length} topic pages`);
  process.exit(0);
}
const data = { made: new Date().toISOString().slice(0, 10), bank, banks, totals, chapters, aku, paper, older, boards, topics };
writeFileSync(out, JSON.stringify(data, null, 1) + "\n");
const shown = Object.values(chapters).flatMap((s) => Object.values(s)).reduce((n, c) => n + c.samples.length, 0);
console.log(`public-data.json: ${shown} chapter questions and ${paper.samples.length + older.reduce((n, p) => n + p.samples.length, 0)} paper questions out of ${bank}`);
