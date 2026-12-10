/* One page per MBBS college on PMDC's list (lib/college-directory.ts), served at /medical-colleges/<slug> by the same
   route as the city pages (app/medical-colleges/[place]). Where a college has a published closing merit it comes in
   from lib/public.ts: Punjab's public colleges from UHS (`merit`), Punjab's private colleges from the UHS private list
   (`meritPrivate`) and Khyber Pakhtunkhwa's public colleges from KMU (`meritKmu`). A new list there updates every page. */
import { places, privateColleges } from "@/lib/colleges";
import { admitter, directory, type DirCollege, type Province } from "@/lib/college-directory";
import { mdcatNeeded, merit, meritKmu, meritPrivate, slug } from "@/lib/public";

export type Merit = {
  now: number; before: number | null; rank: number; of: number; list: "UHS" | "UHS private" | "KMU";
  nowLabel: string; beforeLabel: string; meritPath: string;
  bds?: { name: string; merit: number };
};
export type CollegePage = {
  slug: string; name: string; city: string; province: Province; kind: "public" | "private";
  body?: string; seats?: number; own: string[]; aff: string[]; web?: string; note?: string;
  merit?: Merit;
  place?: { slug: string; name: string };
  provincePath: string;
};

const placeFor = (city: string) => places.find((p) => p.cities.includes(city));

/* Merit tables name a few colleges differently from PMDC's list. */
const alias: Record<string, string> = { "akhtar-saeed-medical-and-dental-college-lahore": "akhtar-saeed-medical-and-dental-college" };
const key = (name: string) => { const s = slug(name); return alias[s] ?? s; };

const merits = new Map<string, Merit>();
merit.colleges.forEach(([name, , now, before], i) => merits.set(key(name), {
  now, before, rank: i + 1, of: merit.colleges.length, list: "UHS",
  nowLabel: `UHS first list, ${merit.listed.now}`, beforeLabel: `UHS first list, ${merit.listed.before}`, meritPath: "/mdcat/merit-list/uhs",
}));
/* KMU's dental sections sit inside the medical colleges of the same town; Khyber College of Dentistry is its own college. */
const kmuDental = (city: string, name: string) => meritKmu.bds.find(([d, c]) => c === city && !d.startsWith("Khyber College") && (city !== "Peshawar" || name.startsWith("Khyber Medical")));
[...meritKmu.colleges].sort((a, b) => b[2] - a[2]).forEach(([name, city, now, before], i) => {
  const d = kmuDental(city, name);
  merits.set(key(name), {
    now, before, rank: i + 1, of: meritKmu.colleges.length, list: "KMU",
    nowLabel: `KMU ${meritKmu.now.round}, ${meritKmu.now.date}`, beforeLabel: `KMU final round, ${meritKmu.session}`, meritPath: "/mdcat/merit-list/kmu",
    ...(d ? { bds: { name: d[0], merit: d[2] } } : {}),
  });
});
meritPrivate.colleges.forEach(([name, , now], i) => merits.set(key(name), {
  now, before: null, rank: i + 1, of: meritPrivate.colleges.length, list: "UHS private",
  nowLabel: `UHS private first list, ${meritPrivate.listed}`, beforeLabel: "", meritPath: "/mdcat/merit-list/uhs-private",
}));

const privateSeats = new Map<string, number>();
for (const g of privateColleges) for (const [name, seats] of g.list) privateSeats.set(key(name.replace(/, [^,]+$/, "")), seats);
meritPrivate.colleges.forEach(([name, , , seats]) => privateSeats.set(key(name), seats));

const provincePath: Record<Province, string> = {
  "Punjab": "/medical-colleges/punjab", "Sindh": "/medical-colleges/sindh", "Khyber Pakhtunkhwa": "/medical-colleges/kpk",
  "Balochistan": "/medical-colleges/balochistan", "Islamabad": "/medical-colleges/islamabad", "Azad Kashmir": "/medical-colleges/azad-kashmir",
};

const toPage = (c: DirCollege): CollegePage => {
  const k = key(c.name);
  const p = placeFor(c.city);
  const body = admitter(c);
  return {
    slug: k, name: c.name, city: c.city, province: c.province, kind: c.sector,
    ...(body ? { body } : {}),
    ...(c.sector === "private" && privateSeats.has(k) ? { seats: privateSeats.get(k) } : {}),
    own: c.own, aff: c.aff ?? [], ...(c.web ? { web: c.web } : {}), ...(c.note ? { note: c.note } : {}),
    ...(merits.has(k) ? { merit: merits.get(k) } : {}),
    ...(p ? { place: { slug: p.slug, name: p.name } } : {}),
    provincePath: provincePath[c.province],
  };
};

export const collegePages: CollegePage[] = directory.map(toPage);
/* Merit rows that found no college page: should stay empty (checked at build by scripts/build-seo.mjs readers). */
export const unmatchedMerit = [...merits.keys()].filter((k) => !collegePages.some((c) => c.slug === k));

export const collegePage = (s: string) => collegePages.find((c) => c.slug === s);
export const collegePath = (c: CollegePage) => `/medical-colleges/${c.slug}`;
/* The page for a college name as other lists spell it ("Fatima Jinnah Medical College for Women"), if there is one. */
export const collegeHref = (name: string) => {
  const k = key(name);
  const c = collegePages.find((x) => x.slug === k) ?? collegePages.find((x) => name.startsWith(`${x.name} `) || name.startsWith(`${x.name},`));
  return c ? collegePath(c) : undefined;
};

/* MDCAT marks out of 180 that reach a college's closing merit at a few FSc and matric percentages. */
export const marksTable = (agg: number, rows = [98, 96, 94, 92, 90]) => rows.map((p) => ({ p, need: mdcatNeeded(agg, p, p) }));
