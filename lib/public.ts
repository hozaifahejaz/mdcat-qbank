/* The public study pages: the facts and the sample questions they show. The questions come from lib/public-data.json,
   written by scripts/public-samples.mjs. Facts about the exams are kept here in one place with the date they were
   checked, so a change by PMDC or NUMS is one edit. */
import raw from "@/lib/public-data.json";
import { mdcatSyllabus } from "@/lib/banks";
import { paper, site } from "@/lib/site";

export type PublicQuestion = { id: string; topic: string; stem: string; figure?: string; options: string[]; answer: number; why: string; wrong: Record<string, string>; subject?: string };
export type PaperData = { body?: string; year: number; total: number; chapters: Record<string, { chapter: string; n: number }[]>; samples: PublicQuestion[] };
type ChapterData = { total: number; samples: PublicQuestion[] };
type Data = {
  made: string; bank: number; banks: Record<string, number>; totals: Record<string, number>;
  chapters: Record<string, Record<string, ChapterData>>;
  aku?: Record<string, Record<string, ChapterData>>;
  paper: PaperData;
  older: PaperData[];
  boards?: PaperData[];
};
export const data = raw as unknown as Data;

/* When the facts on these pages were last checked against the official notices. Shown on the pages and in the sitemap. */
export const checked = "2026-12-25";
export const checkedText = "25 December 2026";
/* When the MDCAT 2027 news (PMDC notices, test date, registration) was last checked. */
export const nextChecked = "25 December 2026";

export const slug = (s: string) => s.toLowerCase().replace(/&/g, "and").replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");

/* Other names students search a chapter by: the titles the older FSc books and academy notes use for the same
   content. Each one is a part of the chapter as the bank files it (see the topics of its questions), so the chapter
   pages can name it in their title and text without promising anything the page does not hold. */
const aka: Record<string, string[]> = {
  "Biology/Cell structure and function": ["cell biology", "prokaryotes"],
  "Biology/Biological molecules": ["biomolecules"],
  "Biology/Acellular life": ["viruses"],
  "Biology/Human physiology": ["digestion", "gaseous exchange", "transport", "support and movement"],
  "Biology/Homeostasis": ["excretion", "kidney", "thermoregulation"],
  "Biology/Coordination and control": ["nervous coordination", "chemical coordination"],
  "Biology/Inheritance": ["genetics"],
  "Chemistry/Fundamental concepts": ["stoichiometry", "mole concept"],
  "Chemistry/States of matter": ["gases, liquids and solids"],
  "Chemistry/Reaction kinetics": ["chemical kinetics"],
  "Chemistry/Thermochemistry": ["chemical energetics"],
  "Chemistry/Periodic table and periodicity": ["periodicity"],
  "Chemistry/Organic chemistry": ["hydrocarbons"],
  "Chemistry/Aldehydes, ketones and carboxylic acids": ["carbonyl compounds"],
  "Chemistry/Macromolecules": ["polymers"],
  "Physics/Force and motion": ["kinematics", "Newton's laws"],
  "Physics/Work and energy": ["work, energy and power"],
  "Physics/Circular motion": ["rotational motion"],
  "Physics/Waves": ["oscillations", "simple harmonic motion"],
  "Physics/Thermodynamics": ["heat and thermodynamics", "kinetic theory of gases"],
  "Physics/Modern and nuclear physics": ["nuclear physics", "modern physics"],
};

export const subjects = (Object.keys(mdcatSyllabus) as (keyof typeof mdcatSyllabus)[]).map((name) => ({
  name: name as string,
  slug: slug(name),
  count: paper.find((p) => p.subject === name)?.count ?? 0,
  total: data.totals[name] ?? 0,
  chapters: mdcatSyllabus[name].map((chapter) => ({
    name: chapter,
    aka: aka[`${name}/${chapter}`] ?? [],
    slug: slug(chapter),
    total: data.chapters[name]?.[chapter]?.total ?? 0,
    samples: data.chapters[name]?.[chapter]?.samples ?? [],
  })),
}));
export const subjectBySlug = (s: string) => subjects.find((x) => x.slug === s);
/* The page of a chapter by its names, or undefined when the current syllabus has no such chapter: older papers
   carry chapters that were dropped (Biodiversity, Ecology, Plant physiology...), and a link to them would be a 404. */
export const chapterPage = (subject: string, chapter: string) => {
  const s = subjects.find((x) => x.name === subject || x.slug === subject);
  const c = s?.chapters.find((x) => x.name === chapter || x.slug === slug(chapter));
  return s && c ? `/mdcat/${s.slug}/${c.slug}` : undefined;
};

/* The MDCAT as held in 2026: 180 MCQs in three hours with no negative marking (PMDC notice of June 2026). */
export const mdcat = {
  mcqs: paper.reduce((n, p) => n + p.count, 0),
  hours: 3,
  held2026: "20 September 2026",
  difficulty: [["Easy", 15], ["Moderate", 70], ["Hard", 15]] as const,
  weights: { mdcat: 50, hssc: 40, ssc: 10 },
  /* The least MDCAT score PMDC accepts: 55% for MBBS and 50% for BDS. PMDC's notice of April 2026 allowed a one-time cut
     of up to 3% (to 52% and 47%) only to fill vacant 2025-26 seats; it ended with that session (Dawn, 8 April 2026). */
  pass: { mbbs: 55, bds: 50 },
};

/* How the paper changed. 2022 and 2023 (same split): PMC's published pattern, news reports of June 2022 and June 2023.
   2025: UHS MDCAT 2025 Information Guide. 2026: `mdcat` above. 2024 is left out until it is checked. Subjects are in
   the order of lib/banks.ts mdcatSyllabus. Laid out with years as columns so it fits a phone. */
export const patternHistory = [
  { year: "2022 and 2023", total: 200, time: "3½ hours", split: [68, 54, 54, 18, 6] },
  { year: "2025", total: 180, time: "3 hours", split: [81, 45, 36, 9, 9] },
];

/* Who may sit the test and how long a result lasts. The least FSc (pre-medical) or equivalent marks for MBBS and BDS
   is 60%: PMDC said on 23 October 2026 that the 60% rule stands and has not been changed (APP, 23 October 2026), and
   its revised admission rules for 2026-27 repeat it (APP, 27 October 2026). A result stays valid for three years (PMDC
   statement, The News, 20 November 2025). PMDC requires the test for MBBS and BDS only. */
export const entry = { hssc: 60, validYears: 3 };

/* UHS closing merit for MBBS on open merit in Punjab's public colleges, first selection list of each year, as UHS
   announced it: 2026 list of 18 November 2026 (Pakistan Observer), 2025 list of 9 December 2025 (Dawn, 10 December
   2025). Later lists close slightly lower as seats move. null: the college was not on that list. */
export const merit = {
  listed: { now: "18 November 2026", before: "9 December 2025" },
  seats: 3796,
  /* The lowest open merit aggregate selected in each 2026-27 public MBBS list, with its date. The second list's figure is
     from Bloom Pakistan, 25 November 2026; UHS published no college-wise figure for the second, third or fourth list (the fourth, of 15 December, was
     revised on 17 December: publicmbbs.uhs.edu.pk/merit-lists, checked 25 December 2026). */
  lists: [
    { name: "First", date: "18 November 2026", lowest: 93.297 },
    { name: "Second", date: "24 November 2026", lowest: 93.2165 },
    { name: "Third", date: "3 December 2026", lowest: null },
    { name: "Fourth", date: "15 December 2026", lowest: null },
  ] as { name: string; date: string; lowest: number | null }[],
  /* Closing merit of the reserved MBBS seats in the 2026 first list (24 News and Zahid Notes, 18 and 19 November 2026). */
  reserved: [
    ["Overseas Pakistanis", 87.4717],
    ["Students with disabilities", 89.9609],
    ["Underdeveloped districts", 88.3778],
  ] as [string, number][],
  colleges: [
    ["King Edward Medical University", "Lahore", 95.3697, 94.9167],
    ["Allama Iqbal Medical College", "Lahore", 94.875, 94.4955],
    ["Services Institute of Medical Sciences", "Lahore", 94.3917, 94.2727],
    ["Nishtar Medical College", "Multan", 94.1889, 94.1955],
    ["Rawalpindi Medical College", "Rawalpindi", 94.0131, 93.997],
    ["Ameer-ud-Din Medical College", "Lahore", 93.8972, 94.0788],
    ["Punjab Medical College", "Faisalabad", 93.7121, 93.8652],
    ["Fatima Jinnah Medical College", "Lahore", 93.7106, 93.8697],
    ["Quaid-e-Azam Medical College", "Bahawalpur", 93.5636, 93.8111],
    ["Gujranwala Medical College", "Gujranwala", 93.5045, 93.7879],
    ["Sahiwal Medical College", "Sahiwal", 93.4773, 93.7636],
    ["Khawaja Muhammad Safdar Medical College", "Sialkot", 93.4717, 93.7364],
    ["Nawaz Sharif Medical College", "Gujrat", 93.4394, 93.7091],
    ["Sargodha Medical College", "Sargodha", 93.4227, 93.6899],
    ["D.G. Khan Medical College", "Dera Ghazi Khan", 93.3694, 93.6596],
    ["Sheikh Zayed Medical College", "Rahim Yar Khan", 93.3583, 93.6394],
    ["Narowal Medical College", "Narowal", 93.3561, 93.6273],
    ["Maryam Nawaz Sharif Medical College", "Mianwali", 93.3121, null],
    ["Rasul University medical college", "Mandi Bahauddin", 93.297, null],
  ] as [string, string, number, number | null][],
};

/* UHS closing merit for MBBS on open merit in Punjab's private colleges, first selection list of 18 November 2026 (final
   order of merit of 17 November), as worked out from the UHS list by Pakistan Era (20 November 2026) and reported by
   Pakistan Observer (19 November 2026); the two agree on every college. Seats: open merit + overseas seats on that list.
   Selected students paid Rs 600,000 to UHS to confirm, the rest of the fee to the college. */
export const meritPrivate = {
  listed: "18 November 2026",
  confirm: 600000,
  seats: 4317,
  overseas: 183,
  /* Later selection lists on UHS's private MBBS portal (privatembbs.uhs.edu.pk/merit-lists): the lowest open merit
     aggregate placed at each college, read college by college on 14 December 2026. Seats freed by students who leave
     for public colleges or do not pay are refilled from further down, so each list closes lower. Add the next list here
     the day UHS publishes it. */
  lists: [
    { name: "2nd", date: "24 November 2026", closing: {
      "Abu Umara Medical and Dental College": 73.3323,
      "Abwa Medical College": 69.8273,
      "Akhtar Saeed Medical and Dental College, Lahore": 81.2444,
      "Akhtar Saeed Medical and Dental College, Rawalpindi": 80.0434,
      "Al-Aleem Medical College": 88.5414,
      "Amna Inayat Medical College": 69.2222,
      "Avicenna Medical College": 73.2889,
      "Aziz Fatimah Medical and Dental College": 79.8083,
      "Azra Naheed Medical College": 72.9,
      "Bakhtawar Amin Medical and Dental College": 72.6972,
      "Central Parks Medical College": 75.7242,
      "Continental Medical College": 74.0694,
      "FMH College of Medicine and Dentistry": 85.1611,
      "Independent Medical College": 70.901,
      "Islam Medical College": 70.5455,
      "Lahore Medical and Dental College": 83.5361,
      "M. Islam Medical College": 69.1545,
      "Multan Medical and Dental College": 75.0535,
      "Niazi Medical and Dental College": 68.5465,
      "Pak Red Crescent Medical and Dental College": 70.7139,
      "Queens Medical College": 68.1,
      "Rahbar Medical and Dental College": 77.4778,
      "Rai Medical College": 68.3545,
      "Rashid Latif Medical College": 79.302,
      "RLKU Medical and Dental College": 73.9273,
      "RYK Medical and Dental College": 68.7528,
      "Sahara Medical College": 67.4167,
      "Shahida Islam Medical College": 68.475,
      "Shalamar Medical and Dental College": 88.2303,
      "Sharif Medical and Dental College": 85.7861,
      "Sialkot Medical College": 75.9028,
      "University College of Medicine and Dentistry": 78.6806,
      "University Medical and Dental College": 71.4657,
      "Watim Medical College": 75.6111,
    } },
    { name: "3rd", date: "3 December 2026", closing: {
      "Abu Umara Medical and Dental College": 69.7697,
      "Abwa Medical College": 59.6222,
      "Akhtar Saeed Medical and Dental College, Lahore": 80.3194,
      "Akhtar Saeed Medical and Dental College, Rawalpindi": 77.8525,
      "Al-Aleem Medical College": 88.3278,
      "Amna Inayat Medical College": 60.6778,
      "Avicenna Medical College": 70.1576,
      "Aziz Fatimah Medical and Dental College": 79.5727,
      "Azra Naheed Medical College": 68.5323,
      "Bakhtawar Amin Medical and Dental College": 70.0028,
      "Central Parks Medical College": 74.1528,
      "Continental Medical College": 70.9778,
      "FMH College of Medicine and Dentistry": 84.4899,
      "Independent Medical College": 65.5639,
      "Islam Medical College": 66.1694,
      "Lahore Medical and Dental College": 82.7232,
      "M. Islam Medical College": 62.875,
      "Multan Medical and Dental College": 72.9253,
      "Niazi Medical and Dental College": 60.3111,
      "Pak Red Crescent Medical and Dental College": 66.1889,
      "Queens Medical College": 58.4869,
      "Rahbar Medical and Dental College": 75.8528,
      "Rai Medical College": 58.8465,
      "Rashid Latif Medical College": 77.8657,
      "RLKU Medical and Dental College": 72.0889,
      "RYK Medical and Dental College": 61.5861,
      "Sahara Medical College": 61.0278,
      "Shahida Islam Medical College": 59.7667,
      "Shalamar Medical and Dental College": 87.8806,
      "Sharif Medical and Dental College": 85.299,
      "Sialkot Medical College": 75.7194,
      "University College of Medicine and Dentistry": 77.6833,
      "University Medical and Dental College": 67.0417,
      "Watim Medical College": 71.8182,
    } },
  ] as { name: string; date: string; closing: Record<string, number> }[],
  checkedLists: "25 December 2026",
  colleges: [
    ["Al-Aleem Medical College", "Lahore", 91.6051, 150],
    ["Shalamar Medical and Dental College", "Lahore", 91.4768, 150],
    ["Sharif Medical and Dental College", "Lahore", 90.0909, 150],
    ["FMH College of Medicine and Dentistry", "Lahore", 89.725, 150],
    ["Lahore Medical and Dental College", "Lahore", 88.6528, 150],
    ["Akhtar Saeed Medical and Dental College, Rawalpindi", "Rawalpindi", 87.1167, 100],
    ["Akhtar Saeed Medical and Dental College, Lahore", "Lahore", 87.0404, 150],
    ["Rashid Latif Medical College", "Lahore", 86.2028, 150],
    ["University College of Medicine and Dentistry", "Lahore", 83.9361, 150],
    ["Rahbar Medical and Dental College", "Lahore", 83.75, 150],
    ["Watim Medical College", "Rawalpindi", 83.5364, 100],
    ["Aziz Fatimah Medical and Dental College", "Faisalabad", 83.5, 150],
    ["Central Parks Medical College", "Lahore", 82.5091, 150],
    ["Abu Umara Medical and Dental College", "Lahore", 82.1639, 100],
    ["Multan Medical and Dental College", "Multan", 81.5101, 150],
    ["RLKU Medical and Dental College", "Lahore", 81.4972, 100],
    ["Avicenna Medical College", "Lahore", 81.4389, 150],
    ["Sialkot Medical College", "Sialkot", 81.425, 100],
    ["Continental Medical College", "Lahore", 81.1667, 100],
    ["Bakhtawar Amin Medical and Dental College", "Multan", 80.9091, 150],
    ["Azra Naheed Medical College", "Lahore", 80.2222, 150],
    ["Pak Red Crescent Medical and Dental College", "Lahore", 79.0778, 100],
    ["University Medical and Dental College", "Faisalabad", 78.8722, 150],
    ["Independent Medical College", "Faisalabad", 77.6167, 100],
    ["Islam Medical College", "Sialkot", 77.5861, 150],
    ["Abwa Medical College", "Faisalabad", 77.0253, 150],
    ["RYK Medical and Dental College", "Rahim Yar Khan", 76.9737, 100],
    ["Amna Inayat Medical College", "Sheikhupura", 76.3212, 100],
    ["M. Islam Medical College", "Gujranwala", 76.25, 150],
    ["Niazi Medical and Dental College", "Sargodha", 75.8833, 150],
    ["Queens Medical College", "Kasur", 75.8131, 100],
    ["Shahida Islam Medical College", "Lodhran", 75.7917, 150],
    ["Rai Medical College", "Sargodha", 75.6091, 100],
    ["Sahara Medical College", "Narowal", 75.1354, 150],
  ] as [string, string, number, number][],
};

/* KMU closing merit for MBBS and BDS on open merit in Khyber Pakhtunkhwa's public colleges. `now`: round 1 of the
   2026-27 session, KMU's "Round 1 Day 4 Closing Aggregate" notice of 19 November 2026 (as read by Education in Karachi,
   22 November 2026; KMU's round 2 interview bands of 1 to 3 December run from the same 95.3950 down). `before`: final
   round of 2025-26, kept only where two listings agree (null: not checked). Later rounds close lower as seats move. */
export const meritKmu = {
  session: "2025-26",
  now: { session: "2026-27", round: "round 1", date: "19 November 2026" },
  colleges: [
    ["Khyber Medical College", "Peshawar", 95.395, 94.77],
    ["Ayub Medical College", "Abbottabad", 94.9242, 94.19],
    ["Khyber Girls Medical College", "Peshawar", 94.7667, 93.89],
    ["Bacha Khan Medical College", "Mardan", 94.5717, 93.81],
    ["Saidu Medical College", "Swat", 94.4546, null],
    ["Gajju Khan Medical College", "Swabi", 94.4194, 93.56],
    ["Nowshera Medical College", "Nowshera", 94.3748, 93.62],
    ["Gomal Medical College", "Dera Ismail Khan", 94.2717, 93.42],
    ["Bannu Medical College", "Bannu", 94.2323, 93.4],
    ["KMU Institute of Medical Sciences", "Kohat", 94.0056, null],
  ] as [string, string, number, number | null][],
  bds: [
    ["Khyber College of Dentistry", "Peshawar", 93.9917],
    ["Ayub Dental Section", "Abbottabad", 94.0576],
    ["Bacha Khan Dental Section", "Mardan", 93.9758],
    ["Saidu College of Dentistry", "Swat", 93.9556],
    ["KMU Institute of Dental Sciences", "Kohat", 93.7546],
  ] as [string, string, number][],
};

/* The MDCAT score (out of 180) a student needs to reach an aggregate, given FSc and matric percentages, on PMDC's
   weights. Above 180 means the aggregate is out of reach with those marks. */
export const mdcatNeeded = (agg: number, fsc: number, matric: number) =>
  Math.max(0, Math.ceil(((agg - (fsc * mdcat.weights.hssc) / 100 - (matric * mdcat.weights.ssc) / 100) / (mdcat.weights.mdcat / 100)) * 180 / 100 - 1e-9));

/* Who held the MDCAT in each province on 20 September 2026 and how it went, for the province pages. Figures agree in
   two reports each: UHS (ProPakistani 25 September 2026, Dental News 25 September 2026); KMU appeared (ilmkidunya, Dental
   News); Sindh, held by SIBA Testing Services with results on 28 September (ARY News, Dental News); Balochistan, BUMHS
   (ProPakistani 26 September, Dental News). Islamabad, AJK and Gilgit-Baltistan sat SZABMU's test. */
export const provinces = [
  { slug: "punjab", name: "Punjab", short: "Punjab", body: "UHS", bodyFull: "University of Health Sciences, Lahore", uni: "uhs",
    held: "UHS held the 2026 test across Punjab on 20 September and announced the result on 24 September.",
    stats: [["47,475", "sat the test"], ["79.43%", "qualified for MBBS"], ["37,708", "reached 55%"]] as [string, string][],
    admits: "UHS admits to Punjab's public medical and dental colleges and runs a separate list for private colleges.",
    merit: "/mdcat/merit-list/uhs", place: "/medical-colleges/lahore", placeName: "Lahore", region: "Punjab" },
  { slug: "kpk", name: "Khyber Pakhtunkhwa", short: "KPK", body: "KMU", bodyFull: "Khyber Medical University, Peshawar", uni: "kmu",
    held: "KMU held the 2026 test across Khyber Pakhtunkhwa on 20 September.",
    stats: [["37,747", "sat the test"], ["38,845", "registered"], ["20 Sep", "test day 2026"]] as [string, string][],
    admits: "KMU admits to the province's public and private medical and dental colleges through its central admission system, in rounds of placement interviews.",
    merit: "/mdcat/merit-list/kmu", place: "/medical-colleges/peshawar", placeName: "Peshawar", region: "Khyber Pakhtunkhwa" },
  { slug: "sindh", name: "Sindh", short: "Sindh", body: "SIBA Testing Services", bodyFull: "SIBA Testing Services (Sukkur IBA University)", uni: "sindh",
    held: "SIBA Testing Services held the 2026 test across Sindh on 20 September and announced the final result on 28 September.",
    stats: [["20 Sep", "test day 2026"], ["28 Sep", "final result"], ["180", "MCQs in 3 hours"]] as [string, string][],
    admits: "Admission is by the province's medical universities (DUHS for Karachi, JSMU, LUMHS and others), which publish merit lists by candidate and allot colleges at counselling.",
    merit: null, place: "/medical-colleges/karachi", placeName: "Karachi", region: "Sindh" },
  { slug: "balochistan", name: "Balochistan", short: "Balochistan", body: "BUMHS", bodyFull: "Bolan University of Medical and Health Sciences, Quetta", uni: null,
    held: "BUMHS held the 2026 test on 20 September in Quetta and Islamabad and announced the result on 26 September.",
    stats: [["9,596", "in the result"], ["99 / 180", "to qualify for MBBS"], ["90 / 180", "for BDS"]] as [string, string][],
    admits: "BUMHS admits to Balochistan's public medical and dental colleges. Some seats in other provinces are reserved for Balochistan's students.",
    merit: null, place: "/medical-colleges/balochistan", placeName: "Balochistan", region: "Balochistan" },
];

/* What is known about MDCAT 2027 as of `checked`. PMDC has announced no date, registration or new syllabus yet. The
   federal health minister has said the test should move closer to the FSc exams from 2027; PMDC has not confirmed it.
   Change these lines the day PMDC issues a notice. */
export const next = {
  year: 2027,
  announced: false,
  status: "PMDC has not announced the MDCAT 2027 date, registration or syllabus yet.",
  talk: "The federal health minister has said MDCAT should be held closer to the FSc exams from 2027. PMDC has not confirmed this in a notice.",
};

/* Admitting universities by province. All follow PMDC's admission rules for 2026-27: MDCAT 50%, FSc 40%, matric 10%
   (KMU states the same weights). NUMS uses the same weights with its own test; its result card gives the total. */
export const universities = [
  { slug: "uhs", name: "UHS", full: "University of Health Sciences, Lahore", region: "Punjab", test: "MDCAT", total: 180,
    note: "UHS runs the MDCAT in Punjab and admits to Punjab's public medical and dental colleges on this aggregate." },
  { slug: "kmu", name: "KMU", full: "Khyber Medical University", region: "Khyber Pakhtunkhwa", test: "MDCAT", total: 180,
    note: "KMU admits to Khyber Pakhtunkhwa's medical and dental colleges. Its eligibility page gives SSC 10%, HSSC 40% and MDCAT 50%." },
  { slug: "sindh", name: "Sindh", full: "Sindh's public medical universities (DUHS and others)", region: "Sindh", test: "MDCAT", total: 180,
    note: "Sindh's medical universities admit on the MDCAT held in Sindh, with the same PMDC weights." },
  { slug: "nums", name: "NUMS", full: "National University of Medical Sciences, Rawalpindi", region: "Army and NUMS colleges", test: "NUMS MDCAT", total: 150,
    note: "NUMS admits to Army Medical College, the CMH colleges and its other affiliated colleges on its own test. Enter your NUMS score and the total printed on your result card." },
] as const;
export const universityBySlug = (s: string) => universities.find((u) => u.slug === s);

/* NUMS MDCAT as announced for 2026: a 150-MCQ subject paper and a separate 50-item psychological test. First set for
   23 August, it was moved and held on 13 September 2026 at 10 AM (NUMS admit cards of 7 September: ProPakistani and
   Bloom Pakistan, 7 September 2026). */
export const nums = {
  mcqs: 150,
  time: "2 hours 45 minutes",
  split: [["Biology", 55], ["Chemistry", 40], ["Physics", 40], ["English", 15]] as const,
  held2026: "13 September 2026",
};

export const round = (n: number) => `${(Math.floor(n / 100) * 100).toLocaleString("en-GB")}+`;
export const bankSize = round(data.bank);
/* The MDCAT bank alone, for pages about the MDCAT only (the whole bank also holds NUMS and AKU questions). */
export const mdcatSize = round((data.banks as Record<string, number>).mdcat ?? data.bank);
export const abs = (path: string) => `${site.url}${path}`;

/* The trail of links above a page, as the page shows it and as search engines read it. */
export type Crumb = { name: string; href: string };
export const crumbData = (trail: Crumb[]) => ({
  "@context": "https://schema.org",
  "@type": "BreadcrumbList",
  itemListElement: trail.map((c, i) => ({ "@type": "ListItem", position: i + 1, name: c.name, item: abs(c.href) })),
});
export const faqData = (faqs: { q: string; a: string }[]) => ({
  "@context": "https://schema.org",
  "@type": "FAQPage",
  mainEntity: faqs.map((f) => ({ "@type": "Question", name: f.q, acceptedAnswer: { "@type": "Answer", text: f.a } })),
});
/* JSON for a script tag: "<" is escaped so no text in it can close the tag. */
export const ld = (o: unknown) => ({ __html: JSON.stringify(o).replace(/</g, "\\u003c") });

/* Every past paper on the site, newest first. Each is free to solve in full on its own page. */
export const papers: PaperData[] = [data.paper, ...data.older];
export const paperPath = (year: number) => `/mdcat/past-paper-${year}`;

/* Papers of the other testing bodies (KMU, SZABMU, SIBA...), each rebuilt in our own words and free to solve. */
export const boards: PaperData[] = data.boards ?? [];
export const boardPath = (body: string, year: number) => `/mdcat/${body.toLowerCase()}-past-paper-${year}`;
export const bodyInfo: Record<string, { full: string; region: string }> = {
  KMU: { full: "Khyber Medical University", region: "Khyber Pakhtunkhwa" },
  SZABMU: { full: "Shaheed Zulfiqar Ali Bhutto Medical University", region: "Islamabad, AJK and Gilgit-Baltistan" },
  SIBA: { full: "SIBA Testing Services (Sukkur IBA University)", region: "Sindh" },
  BUMHS: { full: "Bolan University of Medical and Health Sciences, Quetta", region: "Balochistan" },
};
