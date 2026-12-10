import { existsSync } from "node:fs";
import { join } from "node:path";

/* The picture a shared link shows (WhatsApp, Facebook, X), picked by the page's address. Colleges, college cities,
   MDCAT chapters (also used by their past-paper pages) and the solved papers have their own picture in public/og/p/,
   drawn by scripts/og-pages.mjs with the page's own name and one fact; the test pages, each MDCAT subject and the guides
   share one each (scripts/og-images.mjs); everything else shares the home page's. */
const subjectPictures = ["biology", "chemistry", "physics", "english", "logical-reasoning"];
export const pagePicture = (path: string) => path.replace(/^\/+/, "").replace(/\/past-papers$/, "").replace(/\//g, "--");
const own = (path: string) => {
  if (!/^\/(medical-colleges|mdcat)\//.test(path)) return null;
  const file = `/og/p/${pagePicture(path)}.jpg`;
  return existsSync(join(process.cwd(), "public", file)) ? file : null;
};
export function shareImage(path: string, alt: string) {
  const [first, second] = path.split("/").filter(Boolean);
  const name = first === "nums-mdcat" ? "nums" : first === "aku-test" ? "aku" : first === "guides" ? "guides"
    : first === "mdcat" ? (second && subjectPictures.includes(second) ? second : "mdcat") : "home";
  const image = { url: own(path) ?? `/og/${name}.jpg`, width: 1200, height: 630, alt, type: "image/jpeg" };
  return { images: [image], twitter: { card: "summary_large_image" as const, images: [image] } };
}
