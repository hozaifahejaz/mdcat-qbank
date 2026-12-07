/* One page per government medical college that has a published closing merit: Punjab's public colleges on the UHS
   lists (lib/public.ts `merit`) and Khyber Pakhtunkhwa's on KMU's (`meritKmu`). Everything on a page comes from those
   two lists and lib/colleges.ts, so a new list there updates every page. Served at /medical-colleges/<slug> by the
   same route as the city pages (app/medical-colleges/[place]). */
import { places } from "@/lib/colleges";
import { mdcatNeeded, merit, meritKmu, slug } from "@/lib/public";

export type CollegePage = {
  slug: string; name: string; city: string; region: "Punjab" | "Khyber Pakhtunkhwa"; body: "UHS" | "KMU";
  now: number; before: number | null; rank: number; of: number;
  nowLabel: string; beforeLabel: string; meritPath: string; province: string;
  bds?: { name: string; merit: number };
  place?: { slug: string; name: string };
};

const placeFor = (city: string) => places.find((p) => p.cities.includes(city));

const uhs: CollegePage[] = merit.colleges.map(([name, city, now, before], i) => ({
  slug: slug(name), name: name.replace(/ medical college$/, " Medical College"), city, region: "Punjab", body: "UHS",
  now, before, rank: i + 1, of: merit.colleges.length,
  nowLabel: `UHS first list, ${merit.listed.now}`, beforeLabel: `UHS first list, ${merit.listed.before}`,
  meritPath: "/mdcat/merit-list/uhs", province: "/mdcat/punjab",
}));

/* KMU's dental sections sit inside the medical colleges of the same town; Khyber College of Dentistry is its own college. */
const kmuDental = (city: string, name: string) => meritKmu.bds.find(([d, c]) => c === city && !d.startsWith("Khyber College") && (city !== "Peshawar" || name.startsWith("Khyber Medical")));

const kmu: CollegePage[] = [...meritKmu.colleges].sort((a, b) => b[2] - a[2]).map(([name, city, now, before], i) => {
  const d = kmuDental(city, name);
  return {
    slug: slug(name), name, city, region: "Khyber Pakhtunkhwa", body: "KMU",
    now, before, rank: i + 1, of: meritKmu.colleges.length,
    nowLabel: `KMU ${meritKmu.now.round}, ${meritKmu.now.date}`, beforeLabel: `KMU final round, ${meritKmu.session}`,
    meritPath: "/mdcat/merit-list/kmu", province: "/mdcat/kpk",
    ...(d ? { bds: { name: d[0], merit: d[2] } } : {}),
  };
});

export const collegePages: CollegePage[] = [...uhs, ...kmu].map((c) => {
  const p = placeFor(c.city);
  return p ? { ...c, place: { slug: p.slug, name: p.name } } : c;
});

export const collegePage = (s: string) => collegePages.find((c) => c.slug === s);
export const collegePath = (c: CollegePage) => `/medical-colleges/${c.slug}`;
/* The page for a college name as other lists spell it ("Fatima Jinnah Medical College for Women"), if there is one. */
export const collegeHref = (name: string) => {
  const c = collegePages.find((x) => name === x.name || name.startsWith(x.name) || x.name.startsWith(name));
  return c ? collegePath(c) : undefined;
};

/* MDCAT marks out of 180 that reach a college's closing merit at a few FSc and matric percentages. */
export const marksTable = (agg: number) => [98, 96, 94, 92, 90].map((p) => ({ p, need: mdcatNeeded(agg, p, p) }));
