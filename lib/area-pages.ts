import type { Track } from "@/lib/catalogue";
import { trackPages } from "@/lib/track-pages";
import { bankSize } from "@/lib/public";
import { prices, site } from "@/lib/site";
export { areaSlugs, areaHref, areaBySlug } from "@/lib/area-slugs";

/* One page per area (pre-medical, pre-engineering, doctors, law...), each about that area alone: its tests, a sample
   question, its subjects, its prices and its own FAQ. The page is the home page's design pinned to one area
   (app/[area]/page.tsx). Addresses are in lib/area-slugs.ts. Here: what each area page says that the home page doesn't. */

export const isOpen = (t: Track) => t.exams.some((e) => e.live);

const list = (names: string[]) => (names.length < 2 ? names.join("") : `${names.slice(0, -1).join(", ")} and ${names[names.length - 1]}`);
const pay = () => (site.payments
  ? `By debit or credit card, or by a transfer to our bank account from any bank app, Raast, JazzCash or Easypaisa. Card payments open your plan straight away; a transfer opens it once we have checked your screenshot. Nothing is charged automatically, and renewing costs ${prices.renewOff}% less.`
  : `Payments open soon: JazzCash, Easypaisa, card or bank transfer. Nothing is charged automatically, and renewing costs ${prices.renewOff}% less. The free questions are open now.`);

/* Pre-medical is open, so its FAQ is the one the home page has always had (the home page reads it from here). */
export const medicalFaqs = () => [
  { q: "Is this a coaching course?", a: "No. It's a practice tool: MCQs, explanations, timed mocks and past papers, for a fraction of a course." },
  { q: "Is it free?", a: "A new account gets 7 days of full access free: the whole bank, timed mocks and past papers. After that, 100 questions stay free, each with a full explanation, plus one mini mock. No card is needed, and a paid plan opens everything again." },
  { q: "How many questions are there?", a: `${bankSize} original MCQs across Biology, Chemistry, Physics, English, Logical Reasoning and Mathematics, sorted by chapter for the MDCAT, NUMS and AKU syllabi.` },
  { q: "Where do the questions come from?", a: "Every question is written for this bank from the syllabus and its textbooks, then checked against the textbook." },
  { q: "Which tests do you cover?", a: "MDCAT, NUMS and the AKU test, plus FSc chapter practice." },
  { q: "Does it follow the current syllabus?", a: "Yes. Questions are filed under the chapters of the MDCAT syllabus, with separate chapter lists for NUMS and AKU." },
  { q: "How do I pay?", a: pay() },
  { q: "Does it work on a phone?", a: "Yes. The site is built for phones first and works in any browser. iOS and Android apps are coming soon." },
];

/* An area that isn't open yet: when it opens, what it covers, its own question, how paying works, phones. */
export function areaFaqs(t: Track) {
  if (t.id === "medical") return medicalFaqs().map((f) => (f.q === "Which tests do you cover?" ? { ...f, a: "MDCAT, NUMS and the AKU test, plus FSc Part 1 and Part 2 chapter practice." } : f));
  const names = t.exams.map((e) => e.name);
  return [
    { q: `When does ${t.name} open?`, a: `Soon. Its question banks are being written and checked now. Make a free account and you can start the day it opens.` },
    { q: "Which tests will it cover?", a: `${list(names)}.` },
    ...trackPages[t.id].faqs,
    { q: "Do I pay for the whole area?", a: "No. You pay only for the tests you sit, and you can add another test from this area later." },
    { q: "How will I pay?", a: `By card, or by a bank transfer from any bank app, Raast, JazzCash or Easypaisa. Nothing is charged automatically, and renewing costs ${prices.renewOff}% less.` },
    { q: "Does it work on a phone?", a: "Yes. The site is built for phones first and works in any browser. iOS and Android apps are coming soon." },
  ];
}

/* The title and description search engines show for the page. */
export function areaMeta(t: Track) {
  const names = t.exams.map((e) => e.name);
  const short = list(names.slice(0, 3));
  return {
    title: `${t.name} Question Bank: ${short}${names.length > 3 ? " and more" : ""}`,
    description: isOpen(t)
      ? `Practice MCQs for ${list(names.slice(0, 4))} by chapter, with a full explanation on every question, timed mocks and past papers. 7 days free, then 100 questions free.`
      : `${t.name} on ${site.name}: practice MCQs for ${list(names)}, with a full explanation on every question and timed mocks. Coming soon.`,
  };
}
