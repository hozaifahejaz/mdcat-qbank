/* The picture a shared link shows (WhatsApp, Facebook, X), picked by the page's address: the test pages, each MDCAT
   subject and its chapters, and the guides have their own; everything else shares the home page's. The pictures are
   drawn by scripts/og-images.mjs. */
const subjectPictures = ["biology", "chemistry", "physics", "english", "logical-reasoning"];
export function shareImage(path: string, alt: string) {
  const [first, second] = path.split("/").filter(Boolean);
  const name = first === "nums-mdcat" ? "nums" : first === "aku-test" ? "aku" : first === "guides" ? "guides"
    : first === "mdcat" ? (second && subjectPictures.includes(second) ? second : "mdcat") : "home";
  const image = { url: `/og/${name}.jpg`, width: 1200, height: 630, alt, type: "image/jpeg" };
  return { images: [image], twitter: { card: "summary_large_image" as const, images: [image] } };
}
