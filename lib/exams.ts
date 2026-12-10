import { type Bank, type BankId, banks } from "./banks";
import { hiddenExams, isOnSite } from "./on-site";

/* Every area the site covers and the exams inside each, in one place. An account remembers its area and the exams
   it is preparing for (users.area and users.exams, migrations/0064); the My exams page and the
   server all read this list.

   An exam opens its own bank and the textbook banks under it, so picking MDCAT gives the MDCAT bank and both FSc
   parts. Two exams that share a textbook bank share it: the questions exist once (lib/banks.ts). */
export type AreaId = "medical" | "engineering" | "doctors" | "law" | "jobs";
export type Area = { id: AreaId; name: string; blurb: string; open: boolean };

export const areas: Area[] = [
  { id: "medical", name: "Medical college entry", blurb: "MDCAT, NUMS, AKU", open: true },
  { id: "engineering", name: "Engineering entry", blurb: "ECAT, NET, GIKI, PIEAS", open: false },
  { id: "doctors", name: "Doctors", blurb: "FCPS Part 1, PGET", open: false },
  { id: "law", name: "Law", blurb: "LAT, LAW-GAT", open: false },
  { id: "jobs", name: "Government jobs", blurb: "CSS MPT, PPSC, FPSC", open: false },
];

/* The areas the public site shows (lib/on-site.ts): My exams lists only these. An area left off
   keeps its exams and banks here, so staff still see them. */
export const shownAreas = areas.filter((a) => isOnSite(a.id));

/* bank: the bank the app opens on for this exam. banks: everything the exam opens.
   group: exams shown together under one choice (the two FSc parts under "FSc only").
   speciality: for doctors, the speciality the exam is for; My exams shows FCPS and PGET side by side under it. */
export type Exam = { id: string; area: AreaId; name: string; short: string; blurb: string; bank: BankId; banks: BankId[]; group?: string; speciality?: string };

const everyExam: Exam[] = [
  { id: "mdcat", area: "medical", name: "MDCAT", short: "MDCAT", blurb: "Medical and dental colleges", bank: "mdcat", banks: ["mdcat", "fsc1", "fsc2"] },
  { id: "nums", area: "medical", name: "NUMS", short: "NUMS", blurb: "Army medical colleges", bank: "nums", banks: ["nums", "fsc1", "fsc2"] },
  { id: "amc", area: "medical", name: "Army Medical College", short: "AMC", blurb: "NUMS test and Army intelligence tests", bank: "nums", banks: ["nums", "amc", "fsc1", "fsc2"] },
  // ETEA runs the MDCAT in Khyber Pakhtunkhwa from 2027 on the PMDC syllabus, so it opens the MDCAT bank.
  { id: "etea", area: "medical", name: "ETEA MDCAT", short: "ETEA", blurb: "Khyber Pakhtunkhwa, from 2027", bank: "mdcat", banks: ["mdcat", "fsc1", "fsc2"] },
  { id: "aku", area: "medical", name: "AKU Test", short: "AKU", blurb: "Aga Khan University", bank: "aku", banks: ["aku", "fsc1", "fsc2"] },
  { id: "fsc1", area: "medical", name: "FSc Part 1", short: "FSc 1", blurb: "First-year textbooks", bank: "fsc1", banks: ["fsc1"], group: "fsc" },
  { id: "fsc2", area: "medical", name: "FSc Part 2", short: "FSc 2", blurb: "Second-year textbooks", bank: "fsc2", banks: ["fsc2"], group: "fsc" },
  // Engineering opens to students when the area does (areas above); until then only staff see its banks. GIKI and
  // PIEAS are mocks on the ECAT bank, not exams of their own.
  { id: "ecat", area: "engineering", name: "ECAT", short: "ECAT", blurb: "UET engineering entry test", bank: "ecat", banks: ["ecat", "eng1", "eng2"] },
  { id: "net", area: "engineering", name: "NUST NET", short: "NET", blurb: "NUST entry test", bank: "net", banks: ["net", "eng1", "eng2"] },
  { id: "eng1", area: "engineering", name: "FSc Pre-Engineering Part 1", short: "Pre-Eng 1", blurb: "First-year textbooks", bank: "eng1", banks: ["eng1"], group: "fsc" },
  { id: "eng2", area: "engineering", name: "FSc Pre-Engineering Part 2", short: "Pre-Eng 2", blurb: "Second-year textbooks", bank: "eng2", banks: ["eng2"], group: "fsc" },
  // Law opens to students when the area does (areas above); until then only staff see the LAT bank.
  { id: "lat", area: "law", name: "LAT", short: "LAT", blurb: "HEC Law Admission Test, for LLB", bank: "lat", banks: ["lat"] },
  // Doctors: one exam per speciality (FCPS Part 1 differs per speciality, PGET Paper II too). A PGET speciality opens
  // Paper I (basic sciences) with it, because the PGET is both papers. PGET Paper I alone is for doctors who have not
  // picked a speciality yet. FCPS Part 1 has its own bank per speciality (basic sciences applied to it) and the
  // Paper I bank behind it for revision.
  { id: "pget-1", area: "doctors", name: "PGET Paper I", short: "Paper I", blurb: "Basic medical sciences, every speciality", bank: "bsc", banks: ["bsc"] },
  { id: "fcps-med", area: "doctors", name: "FCPS Part 1 Medicine", short: "FCPS Med", blurb: "CPSP, Medicine and allied", bank: "fmed", banks: ["fmed", "bsc"], speciality: "Medicine" },
  { id: "pget-med", area: "doctors", name: "PGET Medicine", short: "PGET Med", blurb: "UHS, Paper I and Paper II", bank: "pmed", banks: ["pmed", "bsc"], speciality: "Medicine" },
  { id: "fcps-surg", area: "doctors", name: "FCPS Part 1 Surgery", short: "FCPS Surg", blurb: "CPSP, Surgery and allied", bank: "fsurg", banks: ["fsurg", "bsc"], speciality: "Surgery" },
  { id: "pget-surg", area: "doctors", name: "PGET Surgery", short: "PGET Surg", blurb: "UHS, Paper I and Paper II", bank: "psurg", banks: ["psurg", "bsc"], speciality: "Surgery" },
  { id: "fcps-gyn", area: "doctors", name: "FCPS Part 1 Gynaecology", short: "FCPS Gynae", blurb: "CPSP, Obstetrics and Gynaecology", bank: "fgyn", banks: ["fgyn", "bsc"], speciality: "Gynaecology" },
  { id: "pget-gyn", area: "doctors", name: "PGET Gynaecology", short: "PGET Gynae", blurb: "UHS, Paper I and Paper II", bank: "pgyn", banks: ["pgyn", "bsc"], speciality: "Gynaecology" },
];

/* The exams the site offers: areas switched on in lib/on-site.ts, minus the exams it leaves off. */
export const exams: Exam[] = everyExam.filter((e) => isOnSite(e.area) && !hiddenExams.has(e.id));
/* Every exam staff can test as a student (admin "Test as a student"), including areas the site keeps off. */
export const staffExams: Exam[] = everyExam.filter((e) => !hiddenExams.has(e.id));

/* What a student who isn't sure yet starts with: the test most students in the area sit. */
export const startingExam: Record<AreaId, string | undefined> = { medical: "mdcat", engineering: "ecat", doctors: "pget-1", law: "lat", jobs: undefined };

/* What every account had before exams were chosen, and what an account reads as if its choice can't be read. */
export const LEGACY = { area: "medical" as AreaId, exams: ["mdcat", "nums", "aku"] };

export const areaById = (id: string | null | undefined) => areas.find((a) => a.id === id);
/* Any exam by id, on the site or not: an account only ever holds exams cleanExams let through, and an admin testing
   as a student may hold an exam of an area that is still off. */
export const examById = (id: string | null | undefined) => staffExams.find((e) => e.id === id);
/* The exams of an area. `staff`: also while the area is off the site (admin "Test as a student"). */
/* The area a bank belongs to (the first exam that opens it). */
export const bankArea = (id: string): AreaId | undefined => staffExams.find((e) => e.banks.includes(id as BankId))?.area;
export const examsIn = (area: AreaId, staff = false) => (staff ? staffExams : exams).filter((e) => e.area === area);

/* A saved or sent list of exams, cleaned: known exams of the one area, no repeats, in the list's own order. Students
   can only hold exams of areas on the site; `staff` lets an admin test an area that is still off. */
export function cleanExams(area: string | null | undefined, list: unknown, staff = false): string[] {
  const a = areaById(area);
  if (!a) return [];
  const raw = Array.isArray(list) ? list : typeof list === "string" ? list.split(",") : [];
  const picked = new Set(raw.filter((x): x is string => typeof x === "string"));
  return examsIn(a.id, staff).filter((e) => picked.has(e.id)).map((e) => e.id);
}

/* The banks a set of exams opens, in the order the app lists banks (lib/banks.ts). */
export function banksFor(examIds: string[]): Bank[] {
  const open = new Set(examIds.flatMap((id) => examById(id)?.banks ?? []));
  return banks.filter((b) => open.has(b.id));
}

/* The bank to use when a student asks for one: the one asked for if their exams open it, else the bank of their
   first exam. Never a bank outside their exams. Undefined only when they have no bank at all. */
export function bankAmong(allowed: Bank[], asked: string | null | undefined, fallback?: string | null): Bank | undefined {
  return allowed.find((b) => b.id === asked) ?? allowed.find((b) => b.id === fallback) ?? allowed.find((b) => b.id === "mdcat") ?? firstExamBank(allowed) ?? allowed[0];
}
/* An exam's own bank comes before a textbook bank. */
const firstExamBank = (allowed: Bank[]) => allowed.find((b) => staffExams.some((e) => e.bank === b.id && !e.group));

/* The exams among a student's that the dashboard label can show, each with the bank it opens on. */
export const myExams = (examIds: string[]) => examIds.map(examById).filter((e): e is Exam => !!e);

/* The address a "Start free" link uses. A new account starts on all of pre-medical, so the area and exam a visitor
   was looking at are not needed; only `then`, where to go after sign-up (e.g. the checkout), rides in `next`, which
   survives email confirmation and Google sign-in. */
export function signupHref(pick: { area?: string; exam?: string; then?: string } = {}): string {
  return pick.then ? `/signup?next=${encodeURIComponent(pick.then)}` : "/signup";
}

/* The same for a landing section that follows the area picked in the hero. */
export const startHref = (_area: string, then?: string) => signupHref({ then });
