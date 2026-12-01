/* Draws the pictures that show when a link to the site is shared (WhatsApp, Facebook, X, iMessage): one for the home
   page, one per test page, one per MDCAT subject (also used by its chapters) and one for the guides. Each is a
   1200 x 630 JPEG in public/og/, well under WhatsApp's 300 KB limit. lib/public-meta.ts points each page at its picture.

   Run after changing a picture's words or the brand marks, then commit the pictures:
     node scripts/og-images.mjs
   Needs Playwright's Chromium and the internet (for the site's font). The markhor is read straight from
   components/Logo.tsx, so it always matches the site. */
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
/* The pictures: the logo, then one big line that says what the link is, in the words a student would search for, with
   the subject or test in the accent colour, and a short quiet line under it. Keep it to that: the link's own title and
   description already show under the picture. */
const subjects = ["Biology", "Chemistry", "Physics", "English", "Logical Reasoning"];
const pictures = [
  { file: "home", title: "<span>MDCAT</span> MCQs", sub: "MDCAT · NUMS · AKU" },
  { file: "mdcat", title: "<span>MDCAT</span> MCQs", sub: "Practice by chapter · Full mocks" },
  { file: "nums", title: "<span>NUMS</span> MDCAT MCQs", sub: "Practice by chapter · Full mocks" },
  { file: "aku", title: "<span>AKU</span> Test MCQs", sub: "Practice by chapter · Full mocks" },
  { file: "guides", title: "MDCAT <span>Guides</span>", sub: "How to prepare" },
  ...subjects.map((s) => ({ file: s.toLowerCase().replace(/[^a-z0-9]+/g, "-"), title: `MDCAT <span>${s}</span>`, sub: "MCQs by chapter" })),
];

const page = (p) => `<!doctype html><html><head><meta charset="utf-8">
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@500;700;800&display=block" rel="stylesheet">
<style>
  * { margin: 0; box-sizing: border-box; }
  html, body { width: 1200px; height: 630px; }
  body { font-family: "Plus Jakarta Sans", sans-serif; background: #fafafa; color: #0f1115; position: relative; overflow: hidden;
    display: grid; justify-items: center; align-content: center; text-align: center; padding: 40px 80px 30px; }
  .brand { display: flex; align-items: center; gap: 14px; font-size: 38px; font-weight: 700; letter-spacing: -0.02em; }
  h1 { margin-top: 44px; font-size: 124px; white-space: nowrap; font-weight: 800; letter-spacing: -0.045em; line-height: 1; }
  h1 span { color: #11804a; }
  .sub { margin-top: 30px; font-size: 36px; font-weight: 500; color: #6b6f76; }
</style></head><body>
  <div class="brand"><svg height="58" width="42" viewBox="14 -2 71 98"><path fill="#2f55f0" d="${MARKHOR}"/></svg>Markhor Prep</div>
  <h1>${p.title}</h1>
  <p class="sub">${p.sub}</p>
</body></html>`;

mkdirSync(root + "public/og", { recursive: true });
const browser = await chromium.launch();
const tab = await browser.newPage({ viewport: { width: 1200, height: 630 }, deviceScaleFactor: 1 });
for (const p of pictures) {
  await tab.setContent(page(p), { waitUntil: "networkidle" });
  await tab.evaluate(async () => {
    await document.fonts.ready;
    /* One line, always: shrink a long title until it fits the picture's width. */
    const h = document.querySelector("h1");
    for (let size = 124; h.scrollWidth > 1040 && size > 60; size -= 2) h.style.fontSize = `${size}px`;
  });
  const out = `public/og/${p.file}.jpg`;
  await tab.screenshot({ path: root + out, type: "jpeg", quality: 88 });
  console.log(out, `${Math.round(statSync(root + out).size / 1024)} KB`);
}
await browser.close();
