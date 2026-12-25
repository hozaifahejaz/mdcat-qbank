/* Site-wide names and numbers. The brand lives here and nowhere else. Prices follow the plan's pricing table. */
export const site = {
  name: "Markhor Prep",
  /* The live address. www.markhorprep.com and mdcat-qbank.pages.dev redirect here. */
  url: "https://markhorprep.com",
  supportEmail: "support@markhorprep.com",
  /* WhatsApp support in international form without the +, e.g. "923001234567". Empty hides the WhatsApp links. */
  whatsapp: "",
  /* The bank is open: anyone can make a free account and practice the free set. */
  open: true,
  /* False until a payment provider is connected. The public pages then say payments open soon, and checkout shows
     how paying will work without taking any money. */
  payments: true,
  /* What the landing page says before /api/stats answers (and if it can't): the bank's size rounded down to a
     hundred, and the past-paper years. Keep roughly in step with the bank so the line doesn't change as it loads. */
  bank: { questions: 10500, papers: [2026, 2025, 2024, 2023, 2022, 2019, 2018, 2017, 2016, 2015, 2014, 2013, 2012, 2011, 2010, 2009, 2008] },
  /* The sign-in methods switched on in the live site (docs/auth-setup.md). Sign-in pages draw from this at once
     and correct themselves when the server answers, so keep it in step when a method is switched on or off. */
  signIn: { email: true, emailVerification: true, passwordReset: true, phone: false, google: true, apple: false, turnstileSiteKey: "" },
  season: "2027",
  examMonth: "August 2027",
  /* Expected date for the dashboard countdown. PMDC announces the real one; 2026 was set for 16 August and held on 20 September. Update when it does. */
  examDate: "2027-08-15",
};

/* The free offer, in the same words everywhere: a new account's free week of full access (server/users.ts,
   startTrial), then the free set of questions, which every test's bank holds at least this many of. */
export const freeOffer = {
  days: 7,
  questions: 100,
  line: "7 days of full access free, then 100 questions free. No card needed.",
  short: "7 days free, then 100 questions",
};

/* The two paid plans, as the landing page shows them for pre-medical (lib/track-pages.ts keeps the same numbers).
   Buying again while a paid plan is running, or any time after one has ended, is a renewal and costs renewOff percent
   less (server/pay.ts, priceFor). The free week is not a paid plan. */
export const prices = {
  three: "1,999",
  monthly: "799",
  renewOff: 25,
};

/* The MDCAT paper: 180 MCQs in 3 hours. "tone" is the pastel chip, "solid" the bar colour in the paper split. */
export const paper = [
  { subject: "Biology", count: 81, tone: "var(--mint)", solid: "var(--good)" },
  { subject: "Chemistry", count: 45, tone: "var(--sky)", solid: "var(--blue)" },
  { subject: "Physics", count: 36, tone: "var(--peach)", solid: "var(--warn)" },
  { subject: "English", count: 9, tone: "var(--lilac)", solid: "#8a63ff" },
  { subject: "Logical Reasoning", count: 9, tone: "var(--lemon)", solid: "#c9a400" },
];

/* The full mocks a student can sit, by the paper they copy: how many questions from each subject and how long.
   NUMS is its 150-MCQ subject paper (NUMS notice for 2026): 2 hours 45 minutes, no Logical Reasoning.
   negFirst is how many of the first questions take marks off for a wrong answer. */
/* An FCPS Part 1 paper: basic sciences applied to the speciality (see mockFormats below). */
function fcpsSplit(applied: string, label: string) {
  return [
    { subject: "Anatomy", count: 20, tone: "var(--peach)", solid: "#d9822b" },
    { subject: "Physiology", count: 20, tone: "var(--sky)", solid: "var(--blue)" },
    { subject: "Pathology", count: 20, tone: "var(--lilac)", solid: "#8a63ff" },
    { subject: "Pharmacology", count: 15, tone: "var(--mint)", solid: "var(--good)" },
    { subject: "Biochemistry", count: 10, tone: "var(--sky)", solid: "#0f9fb5" },
    { subject: "Microbiology", count: 5, tone: "var(--mint)", solid: "#1f9d6b" },
    // The bank calls the speciality part "Applied medicine"; its questions are filed under "Medicine", which is the
    // name the test and its results show, so the paper's split shows that name too.
    { subject: applied, label, count: 10, tone: "var(--lemon)", solid: "#b08d00" },
  ];
}
export const mockFormats = {
  mdcat: { id: "mdcat", name: "Full mock", label: "MDCAT", minutes: 180, negFirst: 0, split: paper },
  nums: {
    id: "nums", name: "NUMS mock", label: "NUMS", minutes: 165, negFirst: 0,
    split: [
      { ...paper[0]!, count: 55 },
      { ...paper[1]!, count: 40 },
      { ...paper[2]!, count: 40 },
      { ...paper[3]!, count: 15 },
    ],
  },
  /* AKU (admission information 2026-27): 100 MCQs in 2 hours. The first 40 are Science Achievement, where a wrong
     answer costs 0.25; the other 60 are Science and Mathematics Reasoning with no penalty (AKU sample test paper 2026:
     "100 questions in two Sections", any order). AKU gives no subject counts inside a section: Science Achievement is
     split evenly over Biology, Chemistry and Physics, and the reasoning section is half science, half mathematics. */
  aku: {
    id: "aku", name: "AKU mock", label: "AKU", minutes: 120, negFirst: 40,
    split: [
      { ...paper[0]!, count: 24, first: 14 },
      { ...paper[1]!, count: 23, first: 13 },
      { ...paper[2]!, count: 23, first: 13 },
      { subject: "Mathematics", count: 30, first: 0, tone: "var(--lemon)", solid: "#c9a400" },
    ],
  },
  /* Doctors. Each mock is one paper of the real exam: 100 single-best MCQs with five options in 2 hours, no negative
     marking. PGET Paper I follows the UHS table of specifications (uhs.edu.pk/downloads/TOSPGETNEW.pdf); Paper II
     draws on the speciality's bank (Obstetrics and Gynaecology split evenly until its TOS numbers are in).
     FCPS Part 1 (CPSP notice, January 2027): Paper I and Paper II alike, and once you press Next you can't go back
     (noBack); CPSP publishes no subject split, so this one is ours until the FCPS-I curriculum is in. */
  bsc: {
    id: "bsc", name: "PGET Paper I mock", label: "PGET Paper I", minutes: 120, negFirst: 0,
    split: [
      { subject: "Anatomy", count: 20, tone: "var(--peach)", solid: "#d9822b" },
      { subject: "Physiology", count: 19, tone: "var(--sky)", solid: "var(--blue)" },
      { subject: "Pathology", count: 13, tone: "var(--lilac)", solid: "#8a63ff" },
      { subject: "Pharmacology", count: 13, tone: "var(--mint)", solid: "var(--good)" },
      { subject: "Community Medicine", count: 12, tone: "var(--lemon)", solid: "#b08d00" },
      { subject: "Biochemistry", count: 11, tone: "var(--sky)", solid: "#0f9fb5" },
      { subject: "Microbiology", count: 7, tone: "var(--mint)", solid: "#1f9d6b" },
      { subject: "Behavioural Sciences", count: 5, tone: "var(--lilac)", solid: "#a05acb" },
    ],
  },
  pmed: { id: "pmed", name: "PGET Medicine Paper II mock", label: "PGET Medicine", minutes: 120, negFirst: 0, split: [{ subject: "Medicine", count: 100, tone: "var(--sky)", solid: "var(--blue)" }] },
  psurg: { id: "psurg", name: "PGET Surgery Paper II mock", label: "PGET Surgery", minutes: 120, negFirst: 0, soon: true, split: [{ subject: "Surgery", count: 100, tone: "var(--peach)", solid: "var(--warn)" }] },
  pgyn: {
    id: "pgyn", name: "PGET Gynaecology Paper II mock", label: "PGET Gynaecology", minutes: 120, negFirst: 0, soon: true,
    split: [{ subject: "Obstetrics", count: 50, tone: "var(--lilac)", solid: "#8a63ff" }, { subject: "Gynaecology", count: 50, tone: "var(--lilac)", solid: "#a05acb" }],
  },
  fmed: { id: "fmed", name: "FCPS Part 1 Medicine mock", label: "FCPS Medicine", minutes: 120, negFirst: 0, noBack: true, split: fcpsSplit("Applied medicine", "Medicine") },
  fsurg: { id: "fsurg", name: "FCPS Part 1 Surgery mock", label: "FCPS Surgery", minutes: 120, negFirst: 0, noBack: true, soon: true, split: fcpsSplit("Applied surgery", "Surgery") },
  fgyn: { id: "fgyn", name: "FCPS Part 1 Gynaecology mock", label: "FCPS Gynaecology", minutes: 120, negFirst: 0, noBack: true, soon: true, split: fcpsSplit("Applied gynaecology", "Gynaecology") },
} as const;
export type MockFormatId = keyof typeof mockFormats;
/* soon: the speciality's own questions aren't written yet, so the Mocks page leaves the paper out (unless it is the
   only one the student has, where it says mocks open soon). label on a split part: the name shown for it. */
export type MockFormat = { id: MockFormatId; name: string; label: string; minutes: number; negFirst: number; noBack?: boolean; soon?: boolean; split: readonly { subject: string; label?: string; count: number; tone: string; solid: string; first?: number }[] };
export const mockFormat = (id: unknown): MockFormat => (typeof id === "string" && id in mockFormats ? mockFormats[id as MockFormatId] : mockFormats.mdcat);
/* Whether a mock lets you go back to an earlier question (FCPS Part 1 doesn't). */
export const noBack = (f: MockFormat) => !!f.noBack;
export const NEG_MARK = 0.25;
/* Full mocks each test (MDCAT, NUMS, AKU) has, numbered 1 to MOCKS (server/study.ts). The home page shows the total. */
export const MOCKS = 12;
/* The doctors' mocks draw from banks that hold a few hundred questions a subject, so no two of their mocks share a
   question: each paper has as many mocks as its smallest subject can fill without repeats, up to MOCKS
   (server/study.ts). The pre-medical mocks keep MOCKS each. */
export const apartMocks = (f: MockFormat) => !["mdcat", "nums", "aku"].includes(f.id);
export const mockCount = (f: MockFormat, inSubject: (subject: string) => number) =>
  !apartMocks(f) ? MOCKS : Math.max(0, Math.min(MOCKS, ...f.split.map((p) => Math.floor(inSubject(p.subject) / Math.max(1, p.count)))));
/* The time each UHS paper allowed, in minutes: 2.5 hours up to 2019, 3.5 hours from 2022 to 2024, 3 hours otherwise. */
export const paperMinutes = (year: number) => (year <= 2019 ? 150 : year >= 2022 && year <= 2024 ? 210 : 180);
export const hoursText = (minutes: number) => minutes % 60 ? `${Math.floor(minutes / 60)} h ${minutes % 60} min` : `${minutes / 60} hours`;

/* Where Help links go: WhatsApp when there's a number, otherwise the contact form (each message becomes a support ticket). */
export const supportHref = site.whatsapp ? `https://wa.me/${site.whatsapp}` : "/contact";
export const whatsappHref = site.whatsapp ? `https://wa.me/${site.whatsapp}` : "";

/* The provincial MDCAT papers in the bank, by the university that set them (paper_sets.body in the database). Each has
   its free page at /mdcat/<slug>-past-paper-<year>. */
export const provincialPapers = [
  { body: "KMU", short: "KMU", slug: "kmu", place: "Khyber Pakhtunkhwa" },
  { body: "SZABMU", short: "SZABMU", slug: "szabmu", place: "Islamabad" },
  { body: "SIBA", short: "SIBA", slug: "siba", place: "Sindh" },
  { body: "BUMHS", short: "BUMHS", slug: "bumhs", place: "Balochistan" },
] as const;
