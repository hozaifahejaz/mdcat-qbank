/* Draws the pictures that show when a link to the site is shared (WhatsApp, Facebook, X, iMessage): one for the home
   page, one per test page, one per MDCAT subject (also used by its chapters) and one for the guides. Each is a
   1200 x 630 JPEG in public/og/, well under WhatsApp's 300 KB limit. lib/public-meta.ts points each page at its picture.

   Run after changing a picture's words or the brand marks, then commit the pictures:
     node scripts/og-images.mjs
   Needs Playwright's Chromium and the internet (for the site's font). The markhor and the subject and test marks are
   read straight from components/Logo.tsx and components/Marks.tsx, so the pictures always match the site. */
import { readFileSync, mkdirSync, statSync } from "node:fs";
import { execSync } from "node:child_process";
import { createRequire } from "node:module";

/* Playwright from the project if it has it, else the copy installed for the whole machine. */
const need = createRequire(import.meta.url);
let chromium;
try { ({ chromium } = need("playwright")); } catch { ({ chromium } = need(`${execSync("npm root -g").toString().trim()}/playwright`)); }

const root = new URL("..", import.meta.url).pathname;
const read = (p) => readFileSync(root + p, "utf8");

const MARKHOR = read("components/Logo.tsx").match(/export const MARKHOR = "([^"]+)"/)[1];
const marksSrc = read("components/Marks.tsx");
const block = (name) => {
  const m = marksSrc.match(new RegExp(`const ${name}: Record<string, Part\\[\\]> = (\\{[\\s\\S]*?\\n\\});`));
  return Function(`return ${m[1]}`)();
};
const subjectParts = block("subjectParts");
const examParts = block("examParts");

const mark = (parts, size) =>
  `<svg width="${size}" height="${size}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round">${parts
    .map((p) => (p.fill === "soft" ? `<path d="${p.d}" fill="currentColor" stroke="none" opacity=".2"/>` : p.fill === "solid" ? `<path d="${p.d}" fill="currentColor" stroke="none"/>` : `<path d="${p.d}"/>`))
    .join("")}</svg>`;

/* The pictures. kicker sits above the headline, the second headline line is in the accent colour, foot is one quiet
   line of facts at the bottom. Keep words few: the link's title and description already show under the picture. */
const subject = (name, slug, chapters) => ({
  file: slug, icon: mark(subjectParts[name], 58), kicker: "MDCAT", line1: name, line2: "chapter by chapter",
  foot: `${chapters} chapters · Free MCQs on every one · Every answer explained`,
});
const syllabus = read("lib/banks.ts").match(/export const mdcatSyllabus = \{([\s\S]*?)\n\};/)[1];
const chapterCount = (name) => {
  const m = syllabus.match(new RegExp(`"?${name}"?: \\[([\\s\\S]*?)\\]`));
  return m ? (m[1].match(/"[^"]+"/g) ?? []).length : 0;
};
const pictures = [
  { file: "home", kicker: "Question bank for MDCAT, NUMS and AKU", line1: "I’m preparing for", line2: "medical college", foot: "Original MCQs · Every answer explained · Timed mocks · Past papers" },
  { file: "mdcat", icon: mark(examParts.mdcat, 58), kicker: "Set by PMDC", line1: "MDCAT", line2: "question bank", foot: "180 MCQs · 3 hours · Every answer explained" },
  { file: "nums", icon: mark(examParts.nums, 58), kicker: "Set by NUMS", line1: "NUMS MDCAT", line2: "question bank", foot: "150 MCQs · 2 h 45 min · Every answer explained" },
  { file: "aku", icon: mark(examParts.aku, 58), kicker: "Aga Khan University", line1: "AKU test", line2: "question bank", foot: "100 MCQs · 2 hours · Every answer explained" },
  { file: "guides", kicker: "Guides", line1: "Walk into the MDCAT", line2: "knowing the paper", foot: "How the test works · What to study · How to plan" },
  ...["Biology", "Chemistry", "Physics", "English", "Logical Reasoning"].map((s) =>
    subject(s, s.toLowerCase().replace(/[^a-z0-9]+/g, "-"), chapterCount(s))),
];

const page = (p) => `<!doctype html><html><head><meta charset="utf-8">
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@500;600;700;800&display=block" rel="stylesheet">
<style>
  * { margin: 0; box-sizing: border-box; }
  html, body { width: 1200px; height: 630px; }
  body { font-family: "Plus Jakarta Sans", sans-serif; background: #fafafa; color: #0f1115; position: relative; overflow: hidden;
    display: grid; justify-items: center; align-content: center; text-align: center; padding-bottom: 40px; }
  body::before { content: ""; position: absolute; left: 50%; top: 44%; width: 1100px; height: 520px; transform: translate(-50%, -50%);
    background: radial-gradient(closest-side, rgba(17,128,74,.10), transparent); }
  .brand { position: absolute; top: 44px; left: 0; right: 0; display: flex; justify-content: center; align-items: center; gap: 12px;
    font-size: 30px; font-weight: 700; letter-spacing: -0.02em; }
  .tile { position: relative; width: 96px; height: 96px; border-radius: 24px; display: grid; place-items: center;
    color: #11804a; background: #fff; border: 1.5px solid #e7e7ea; box-shadow: 0 10px 30px rgba(15,17,21,.06); margin-bottom: 22px; }
  .kicker { position: relative; font-size: 28px; font-weight: 500; color: #6b6f76; }
  h1 { position: relative; margin-top: 14px; font-size: ${p.icon ? 84 : 96}px; font-weight: 800; letter-spacing: -0.05em; line-height: 1.02; }
  h1 span { color: #11804a; }
  .foot { position: absolute; bottom: 52px; left: 0; right: 0; font-size: 24px; font-weight: 500; color: #6b6f76; }
  .waves { position: absolute; left: 0; bottom: 0; width: 1200px; height: 150px; }
  .waves path { fill: none; stroke-width: 2; }
</style></head><body>
  <svg class="waves" viewBox="0 0 1440 200" preserveAspectRatio="none">
    <path d="M0 120 C 200 80 340 40 520 60 S 820 150 1000 110 S 1280 30 1440 60" stroke="rgba(17,128,74,.20)"/>
    <path d="M0 150 C 220 120 360 90 540 105 S 840 180 1020 145 S 1290 80 1440 105" stroke="rgba(17,128,74,.13)"/>
    <path d="M0 185 C 240 165 380 140 560 150 S 860 200 1040 180 S 1300 130 1440 150" stroke="rgba(17,128,74,.08)"/>
  </svg>
  <div class="brand"><svg height="46" width="33" viewBox="14 -2 71 98"><path fill="#2f55f0" d="${MARKHOR}"/></svg>Markhor Prep</div>
  ${p.icon ? `<div class="tile">${p.icon}</div>` : ""}
  <p class="kicker">${p.kicker}</p>
  <h1>${p.line1}<br><span>${p.line2}</span></h1>
  <p class="foot">${p.foot}</p>
</body></html>`;

mkdirSync(root + "public/og", { recursive: true });
const browser = await chromium.launch();
const tab = await browser.newPage({ viewport: { width: 1200, height: 630 }, deviceScaleFactor: 1 });
for (const p of pictures) {
  await tab.setContent(page(p), { waitUntil: "networkidle" });
  await tab.evaluate(() => document.fonts.ready);
  const out = `public/og/${p.file}.jpg`;
  await tab.screenshot({ path: root + out, type: "jpeg", quality: 88 });
  console.log(out, `${Math.round(statSync(root + out).size / 1024)} KB`);
}
await browser.close();
