/* Draws a link picture for each college, college city, MDCAT chapter and solved past paper: the page's own name in one
   big line and one fact under it, so a link shared in a WhatsApp group says which college or chapter it is. They are
   1200 x 630 JPEGs in public/og/p/ named by address (lib/share-image.ts picks them up; a page with none keeps its
   section's picture). The words come from the built pages, so run it after a build, then build again and commit:
     npm run build && node scripts/og-pages.mjs && npm run build
   Needs Playwright's Chromium and the internet (for the site's font). */
import { readFileSync, readdirSync, existsSync, mkdirSync, statSync } from "node:fs";
import { execSync } from "node:child_process";
import { createRequire } from "node:module";

const need = createRequire(import.meta.url);
let chromium;
try { ({ chromium } = need("playwright")); } catch { ({ chromium } = need(`${execSync("npm root -g").toString().trim()}/playwright`)); }

const root = new URL("..", import.meta.url).pathname;
const out = root + "out";
const MARKHOR = readFileSync(root + "components/Logo.tsx", "utf8").match(/export const MARKHOR = "([^"]+)"/)[1];
const text = (h) => h.replace(/<!-- -->/g, "").replace(/<[^>]+>/g, "").replace(/&#x27;/g, "'").replace(/&amp;/g, "&").replace(/\s+/g, " ").trim();
const esc = (s) => s.replace(/&/g, "&amp;").replace(/</g, "&lt;");
const pageOf = (path) => readFileSync(`${out}${path}.html`, "utf8");
const h1Of = (html) => {
  const m = html.match(/<h1>([\s\S]*?)<\/h1>/);
  const [big, small = ""] = m[1].split(/<br\/?>/);
  return { big: text(big), small: text(small) };
};
const descOf = (html) => text(html.match(/<meta name="description" content="([^"]*)"/)?.[1] ?? "");

const pictures = [];
/* Colleges and college cities: the college or city in the big line, its sector, seats or merit under it. */
for (const f of readdirSync(`${out}/medical-colleges`).filter((x) => x.endsWith(".html"))) {
  const path = `/medical-colleges/${f.slice(0, -5)}`;
  if (["/medical-colleges/government", "/medical-colleges/private"].includes(path)) continue;
  const html = pageOf(path);
  const { big } = h1Of(html);
  const d = descOf(html);
  const merit = d.match(/closed at ([\d.]+%)/);
  const seats = d.match(/with (\d+) MBBS seats/);
  const city = text(html.match(/<p class="lede">[\s\S]*?<b>([\s\S]*?)<\/b>/)?.[1] ?? "");
  const kind = /is a private|private medical college|A <!-- -->private/.test(html.slice(0, html.indexOf("</header>"))) ? "Private" : "Government";
  if (big.startsWith("Medical colleges in")) {
    const n = d.match(/All (\d+) MBBS colleges in .+?: (\d+) government and (\d+) private/);
    pictures.push({ path, title: `Medical colleges in <span>${esc(big.replace("Medical colleges in ", ""))}</span>`, sub: n ? `${n[1]} colleges · ${n[2]} government · ${n[3]} private` : "Government and private" });
  } else {
    pictures.push({ path, title: `<span>${esc(big)}</span>`, sub: [city, kind, merit ? `${merit[1]} closing merit 2026` : seats ? `${seats[1]} MBBS seats` : ""].filter(Boolean).join(" · "), wrap: true });
  }
}
/* MDCAT chapters: the chapter, then its subject and how often it came in the solved papers. */
for (const subject of readdirSync(`${out}/mdcat`).filter((x) => ["biology", "chemistry", "physics", "english", "logical-reasoning"].includes(x))) {
  for (const f of readdirSync(`${out}/mdcat/${subject}`).filter((x) => x.endsWith(".html") && x !== "past-papers.html")) {
    const path = `/mdcat/${subject}/${f.slice(0, -5)}`;
    const html = pageOf(path);
    const { big, small } = h1Of(html);
    const asked = descOf(html).match(/^(\d+) .+? came in (\d+) UHS/);
    pictures.push({ path, title: `<span>${esc(big.replace(/ MCQs$/, ""))}</span> MCQs`, sub: [small.replace(/^for /, ""), asked ? `${asked[1]} past paper questions` : ""].filter(Boolean).join(" · ") });
  }
}
/* Solved papers: the paper, then how many questions. */
for (const f of readdirSync(`${out}/mdcat`).filter((x) => /past-paper-\d{4}\.html$/.test(x))) {
  const path = `/mdcat/${f.slice(0, -5)}`;
  const { big } = h1Of(pageOf(path));
  const n = descOf(pageOf(path)).match(/All (\d+) MCQs/);
  pictures.push({ path, title: `<span>${esc(big.replace(/ past paper$/, ""))}</span> paper`, sub: n ? `All ${n[1]} MCQs solved, with answers` : "Solved, with answers" });
}

const page = (p) => `<!doctype html><html><head><meta charset="utf-8">
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@500;700;800&display=block" rel="stylesheet">
<style>
  * { margin: 0; box-sizing: border-box; }
  html, body { width: 1200px; height: 630px; }
  body { font-family: "Plus Jakarta Sans", sans-serif; background: #fafafa; color: #0f1115; position: relative; overflow: hidden;
    display: grid; justify-items: center; align-content: center; text-align: center; padding: 40px 70px 30px; }
  .brand { display: flex; align-items: center; gap: 14px; font-size: 38px; font-weight: 700; letter-spacing: -0.02em; }
  h1 { margin-top: 44px; font-size: 104px; white-space: nowrap; font-weight: 800; letter-spacing: -0.04em; line-height: 1.04; text-wrap: balance; }
  h1.wrap { white-space: normal; }
  h1 span { color: #11804a; }
  .sub { margin-top: 30px; font-size: 36px; font-weight: 500; color: #6b6f76; }
</style></head><body>
  <div class="brand"><svg height="58" width="42" viewBox="14 -2 71 98"><path fill="#2f55f0" d="${MARKHOR}"/></svg>Markhor Prep</div>
  <h1${p.wrap ? ' class="wrap"' : ""}>${p.title}</h1>
  <p class="sub">${esc(p.sub)}</p>
</body></html>`;

const dir = root + "public/og/p/";
mkdirSync(dir, { recursive: true });
const browser = await chromium.launch();
const tab = await browser.newPage({ viewport: { width: 1200, height: 630 }, deviceScaleFactor: 1 });
let bytes = 0;
for (const p of pictures) {
  await tab.setContent(page(p), { waitUntil: "networkidle" });
  await tab.evaluate(async () => {
    await document.fonts.ready;
    /* One line where it fits, two at most for a long college name: shrink the title until it does. */
    const h = document.querySelector("h1");
    const lines = h.classList.contains("wrap") ? 2 : 1;
    for (let size = 104; (h.scrollWidth > 1060 || h.offsetHeight > size * 1.04 * lines + 4) && size > 48; size -= 2) h.style.fontSize = `${size}px`;
  });
  const file = `${dir}${p.path.slice(1).replace(/\//g, "--")}.jpg`;
  await tab.screenshot({ path: file, type: "jpeg", quality: 80 });
  bytes += statSync(file).size;
}
await browser.close();
console.log(`${pictures.length} pictures in public/og/p/, ${Math.round(bytes / 1024)} KB`);
