/* More guides, listed after lib/guides.tsx's own: longer study plans, one guide per MDCAT subject, admission routes
   (NUMS, Army Medical College, foreign and self-finance seats, A level, FSc improvement), test day and MBBS abroad.
   Facts and where they come from:
   - Test numbers, weights, pass marks, least FSc: lib/public.ts. Chapter weight: every UHS paper the site has solved,
     chapter per question from lib/paper-chapters.json.
   - NUMS 2026: NUMS MDCAT-2026 advertisement and table of specifications (numspak.edu.pk): registration 18 May to
     8 June 2026 (late fee to 15 June), Rs 7,500 (late Rs 8,500; centres abroad Rs 40,000), test first set for 23 August, held 13 September 2026 (admit cards 7 September),
     Paper I 150 MCQs in 2 h 45 min, Paper II psychological test of 50 items in 15 minutes, no negative marking,
     20% easy, 60% moderate, 20% hard.
   - Army Medical College medical cadets: Pakistan Army's Medical Cadet Entry 2026 (ProPakistani, 15 June 2026): male,
     17 to 21, FSc pre-medical 70% or A level Biology, Chemistry, Physics at C or better, NUMS MDCAT required,
     registration 15 June to 14 July 2026 on joinpakarmy.gov.pk, for the 51st MBBS and 29th BDS entry.
   - Seats: PMDC's revised admission rules for 2026-27 (APP, 27 October 2026): self-finance and expatriate seats up to
     15% and foreign-student seats 10% on top of a college's approved seats; online admission only; NUMS runs the
     armed forces colleges; public medical lists by 15 December, final admission by 31 December (private 31 January).
   - Self-finance fees in Sindh: the joint Sindh MBBS and BDS prospectus 2025-26 (lib/college-fees.ts).
   - Studying abroad: PMDC's conditions for students joining foreign colleges (ProPakistani, 1 June 2026): 60% FSc,
     50% MDCAT, a college on PMDC's list, five years and 6,200 hours with 80% attendance, PMDC registration before
     admission, and the National Registration Examination (NRE, two parts, 60% each: Dawn, 2 June 2025) to practise.
   - Test day (UHS MDCAT 2026 admit card notice, as Pak Admissions summarised it): report by 9 AM; original CNIC,
     juvenile card or passport only; clear clipboard, two blue ballpoint pens and a clear water bottle allowed;
     phones, calculators, smart watches and any device banned; no leaving before the end.
   - FSc improvement: the Lahore High Court ordered UHS in February 2022 to make its lists on improved marks (Dawn,
     7 February 2022). */
import { mdcat, entry, subjects, nums, merit, data, papers, meritPrivate } from "@/lib/public";
import placed from "@/lib/paper-chapters.json";
import { numsFee } from "@/lib/colleges";
import { site } from "@/lib/site";
import type { Guide } from "@/lib/guides";

const chapterOf = placed as Record<string, string>;
const pass = Math.ceil((mdcat.mcqs * mdcat.pass.mbbs) / 100);
const count = (name: string) => subjects.find((s) => s.name === name)?.count ?? 0;
/* Questions per chapter over every solved UHS paper, most first. */
const weight = (subject: string) => {
  const n = new Map<string, number>();
  for (const p of papers) for (const q of p.samples) if (q.subject === subject && chapterOf[q.id]) n.set(chapterOf[q.id]!, (n.get(chapterOf[q.id]!) ?? 0) + 1);
  return [...n].sort((a, b) => b[1] - a[1]);
};
const top = (subject: string, k = 5) => weight(subject).slice(0, k).map(([c, n]) => `${c} (${n})`).join(", ");
const chapterHref = (subject: string, chapter: string) => `/mdcat/${subject.toLowerCase().replace(/ /g, "-")}/${chapter.toLowerCase().replace(/&/g, "and").replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "")}`;
const nPapers = papers.length;
const lowPublic = merit.colleges.at(-1)![2];
const lowPrivate = Math.min(...meritPrivate.colleges.map((c) => meritPrivate.lists.at(-1)!.closing[c[0]] ?? c[2]));

function SubjectTable({ subject, k = 8 }: { subject: string; k?: number }) {
  return (
    <div className="pub-scroll"><table className="pub-table">
      <thead><tr><th>Chapter</th><th className="n">Questions in {nPapers} UHS papers</th></tr></thead>
      <tbody>{weight(subject).slice(0, k).map(([c, n]) => <tr key={c}><td><a href={chapterHref(subject, c)}>{c}</a></td><td className="n">{n}</td></tr>)}</tbody>
    </table></div>
  );
}

const subjectGuide = (subject: string, slugName: string, intro: string, how: React.ReactNode, mistakes: string[]): Guide => ({
  slug: `mdcat-${slugName}-preparation`,
  title: `How to prepare ${subject} for MDCAT`,
  description: `How to prepare MDCAT ${subject}: the ${count(subject)} MCQs, which chapters carry the most marks in ${nPapers} UHS papers, how to study them and the mistakes that cost marks.`,
  answer: `${subject} is ${count(subject)} of the ${mdcat.mcqs} MCQs. ${intro}`,
  updated: "2026-12-15",
  facts: [
    { b: String(count(subject)), s: `${subject} MCQs of ${mdcat.mcqs}` },
    { b: `${Math.round((count(subject) / mdcat.mcqs) * 100)}%`, s: "of the paper" },
    { b: weight(subject)[0]?.[0] ?? "", s: "most asked chapter" },
    { b: String(nPapers), s: "UHS papers counted" },
  ],
  body: (
    <>
      <h2>Where the marks are</h2>
      <p>The chapters that carried the most {subject} questions across {nPapers} UHS papers:</p>
      <SubjectTable subject={subject} />
      <p>Every chapter and its share: <a href="/mdcat/chapter-wise-weightage">chapter-wise weightage</a>. All {subject} chapters: <a href={`/mdcat/${subject.toLowerCase().replace(/ /g, "-")}`}>MDCAT {subject}</a>.</p>
      <h2>How to study it</h2>
      {how}
      <h2>Mistakes that cost marks</h2>
      <ul>{mistakes.map((m) => <li key={m}>{m}</li>)}</ul>
      <p>Practice: <a href={`/mdcat/mock-test/${subject.toLowerCase().replace(/ /g, "-")}`}>{subject} mock test</a> and <a href={`/mdcat/most-repeated-mcqs`}>most repeated MCQs</a>.</p>
    </>
  ),
});

export const moreGuides: Guide[] = [
  {
    slug: "mdcat-study-plan-2027",
    title: `MDCAT ${site.season} study plan: month by month`,
    description: `A month-by-month MDCAT ${site.season} study plan from December to the test: which subject when, how many MCQs a day, when to start mocks, and how to fit FSc board exams in.`,
    answer: `From now to the test is about eight months. Spend December to March learning chapters with MCQs (Biology first), keep April and May for the FSc boards, and use June onwards for past papers and full timed mocks.`,
    updated: "2026-12-15",
    facts: [
      { b: "8 months", s: "from December to the test" },
      { b: String(mdcat.mcqs), s: `MCQs in ${mdcat.hours} hours` },
      { b: String(count("Biology")), s: "Biology MCQs, the biggest share" },
      { b: String(pass), s: "marks to pass for MBBS" },
    ],
    steps: [
      { t: "December to March", s: "Every chapter once, with MCQs", to: 2 },
      { t: "April and May", s: "FSc board exams", to: 3 },
      { t: "June to the test", s: "Past papers and full mocks", to: 4 },
    ],
    body: (
      <>
        <h2>Start with where you stand</h2>
        <p>Take the <a href="/mdcat/mock-test">free mock test</a> this week. Its score by subject tells you which months need the most time. Then set a daily number of MCQs you can keep up for eight months: 60 a day on college days and 120 on holidays adds up to well over 15,000 before the test.</p>

        <h2>December to March: every chapter once</h2>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th>Month</th><th>Main subject</th><th>Every day as well</th></tr></thead>
          <tbody>
            <tr><td>December</td><td>Biology: {top("Biology", 3)}</td><td>15 English or reasoning MCQs</td></tr>
            <tr><td>January</td><td>Rest of Biology, then Chemistry: {top("Chemistry", 3)}</td><td>20 Biology revision MCQs</td></tr>
            <tr><td>February</td><td>Rest of Chemistry, then Physics: {top("Physics", 3)}</td><td>20 Biology revision MCQs</td></tr>
            <tr><td>March</td><td>Rest of Physics, then weak chapters</td><td>One timed 60-MCQ set a week</td></tr>
          </tbody>
        </table></div>
        <p>The numbers in brackets are how many questions those chapters carried across {nPapers} UHS papers. Learn a chapter from the textbook, then do its MCQs the same day and read the explanation of every wrong answer and every guess.</p>

        <h2>April and May: the boards</h2>
        <p>Your FSc result is {mdcat.weights.hssc}% of the aggregate, so the board exams come first in these two months. Keep 30 MCQs a day so recall stays fast. The <a href="/guides/mdcat-and-fsc-together">MDCAT with FSc guide</a> has a day plan for this stretch.</p>

        <h2>June to the test: papers and mocks</h2>
        <ol>
          <li>Solve the <a href="/mdcat/past-papers">past papers</a> in timed mode, newest first. Mark every chapter you lose marks in.</li>
          <li>From July, sit a full <a href="/mdcat/full-mock-test">{mdcat.mcqs}-MCQ mock</a> twice a week at the hour of the real test.</li>
          <li>Between mocks, redo the two weakest chapters each mock shows.</li>
          <li>Register on time: <a href="/guides/how-to-register-for-mdcat">how to register for the MDCAT</a>.</li>
          <li>Last week: no new chapters. Revise your mistakes sheet and the <a href="/guides/mdcat-test-day">test day rules</a>.</li>
        </ol>
        <p>Shorter time left? See <a href="/guides/mdcat-preparation-in-3-months">3 months</a>, <a href="/guides/mdcat-preparation-in-2-months">2 months</a> or <a href="/guides/mdcat-preparation-in-one-month">one month</a>.</p>
      </>
    ),
  },
  {
    slug: "mdcat-preparation-in-3-months",
    title: "How to prepare for MDCAT in 3 months: a 12 week plan",
    description: "A 12 week MDCAT plan: four weeks of Biology, three of Chemistry, two of Physics, then three weeks of past papers and full timed mocks, with daily MCQ targets.",
    answer: `Three months is enough to cover the whole syllabus once and test it. Give Biology four weeks, Chemistry three, Physics two, and keep the last three weeks for past papers and full mocks of ${mdcat.mcqs} MCQs.`,
    updated: "2026-12-15",
    facts: [
      { b: "12 weeks", s: "nine of chapters, three of mocks" },
      { b: "120", s: "MCQs a day" },
      { b: "8", s: "full mocks before the test" },
      { b: String(pass), s: "marks to pass for MBBS" },
    ],
    steps: [
      { t: "Weeks 1 to 4", s: "Biology", to: 1 },
      { t: "Weeks 5 to 9", s: "Chemistry and Physics", to: 2 },
      { t: "Weeks 10 to 12", s: "Papers and mocks", to: 3 },
    ],
    body: (
      <>
        <h2>Weeks 1 to 4: Biology</h2>
        <p>Biology is {count("Biology")} of {mdcat.mcqs} MCQs. Go in order of weight: {top("Biology", 6)} (questions across {nPapers} UHS papers).</p>
        <ul>
          <li>Two chapters a week at least; three for the light ones.</li>
          <li>Read the textbook chapter, then 100 MCQs on it the same day.</li>
          <li>Keep a mistakes sheet and read it every Sunday.</li>
        </ul>
        <h2>Weeks 5 to 9: Chemistry and Physics</h2>
        <ul>
          <li><b>Chemistry, three weeks.</b> Heaviest chapters: {top("Chemistry", 5)}.</li>
          <li><b>Physics, two weeks.</b> Heaviest chapters: {top("Physics", 5)}. Learn the formulas first: <a href="/mdcat/physics-formula-sheet">physics formula sheet</a>.</li>
          <li>Keep 30 Biology MCQs a day so it stays fresh, and 15 English or reasoning MCQs.</li>
        </ul>
        <h2>Weeks 10 to 12: past papers and full mocks</h2>
        <ol>
          <li>Solve the last five <a href="/mdcat/past-papers">past papers</a> in timed mode.</li>
          <li>Sit a <a href="/mdcat/full-mock-test">full mock</a> every third day, at the time of the real test.</li>
          <li>The days between: redo the chapters each mock exposed.</li>
          <li>There is no negative marking, so answer everything.</li>
        </ol>
        <p>More time? Use the <a href="/guides/mdcat-study-plan-2027">month-by-month plan</a>. Less? <a href="/guides/mdcat-preparation-in-2-months">2 months</a>.</p>
      </>
    ),
  },
  {
    slug: "mdcat-preparation-in-2-months",
    title: "How to prepare for MDCAT in 2 months: an 8 week plan",
    description: "An 8 week MDCAT plan: the heaviest chapters first, 150 MCQs a day, then two weeks of full timed mocks. What to cover and what to leave.",
    answer: `In two months, cover the heaviest chapters of each subject in six weeks at about 150 MCQs a day, then spend the last two weeks on full timed mocks and past papers.`,
    updated: "2026-12-15",
    facts: [
      { b: "8 weeks", s: "six of chapters, two of mocks" },
      { b: "150", s: "MCQs a day" },
      { b: "6", s: "full mocks before the test" },
      { b: String(pass), s: "marks to pass for MBBS" },
    ],
    body: (
      <>
        <h2>Weeks 1 to 3: Biology</h2>
        <p>Do the heavy chapters first: {top("Biology", 6)}. Light chapters get one day each at the end of week 3.</p>
        <h2>Weeks 4 to 6: Chemistry and Physics</h2>
        <p>Chemistry first ({top("Chemistry", 4)}), then Physics ({top("Physics", 4)}). Keep 30 Biology MCQs and 15 English or reasoning MCQs a day.</p>
        <h2>Weeks 7 and 8: mocks</h2>
        <ol>
          <li>A <a href="/mdcat/full-mock-test">full mock</a> every second day.</li>
          <li>Past papers in timed mode on the days between: <a href="/mdcat/past-papers">past papers</a>.</li>
          <li>Two days before the test, stop new work and read your mistakes sheet.</li>
        </ol>
        <h2>What to leave</h2>
        <p>With two months you will not master everything. Leave the chapters that carried one or two questions in all {nPapers} papers until the end, and never skip a heavy chapter to finish a light one. The full ranking is on the <a href="/mdcat/chapter-wise-weightage">chapter-wise weightage</a> page.</p>
      </>
    ),
  },
  subjectGuide("Biology", "biology",
    "It decides most scores: the heavy chapters are human physiology, coordination and inheritance, and nearly every question tests a fact from the Punjab textbook.",
    <ul>
      <li>Read the textbook, not only notes: questions use its words and diagrams.</li>
      <li>After each chapter, 100 MCQs the same day, then the explanation of every wrong answer.</li>
      <li>Make one sheet per chapter of names, numbers and exceptions (hormones, enzymes, cell parts, disorders).</li>
      <li>Draw the diagrams yourself once: heart, nephron, neuron, eye, ear, reproductive systems.</li>
    </ul>,
    ["Skipping small chapters: acellular life and biotechnology still bring questions.", "Learning from summaries only and missing textbook wording.", "Mixing up similar names (hormones of the anterior and posterior pituitary, types of immunity)."]),
  subjectGuide("Chemistry", "chemistry",
    "About half is physical chemistry (calculations and laws) and half organic and inorganic facts, so it needs both practice and memory.",
    <ul>
      <li>Physical chemistry: learn each formula with its units, then do 30 numericals a chapter without a calculator.</li>
      <li>Organic: make one table of reactions (reagent, product, conditions) for each family and test yourself on it.</li>
      <li>Inorganic: learn the trends down a group and across a period, then the exceptions.</li>
    </ul>,
    ["Unit mistakes in mole and gas law questions.", "Forgetting conditions of named reactions (catalyst, temperature).", "Learning organic reactions as a list instead of by functional group."]),
  subjectGuide("Physics", "physics",
    "Most questions are short numericals or concept checks. Formulas, units and fast mental arithmetic decide the score.",
    <ul>
      <li>Learn every formula with its units and when it applies: <a href="/mdcat/physics-formula-sheet">physics formula sheet</a>.</li>
      <li>Do numericals without a calculator, since none is allowed. Round smartly and check the options.</li>
      <li>For each chapter, learn the graphs too: their slopes and areas are frequent questions.</li>
    </ul>,
    ["Calculation slips from working with a calculator during practice.", "Spending three minutes on one numerical: move on and come back.", "Ignoring theory questions; many Physics MCQs have no numbers at all."]),
  subjectGuide("English", "english",
    "The questions test grammar and vocabulary in short sentences: tenses, voice, narration, prepositions, and word meaning in context.",
    <ul>
      <li>Learn the rule behind each grammar type, then do 20 MCQs on it.</li>
      <li>Read the full sentence before you choose: the clue is often at the end.</li>
      <li>Keep a list of the words you miss in context questions and their meanings.</li>
    </ul>,
    ["Answering by sound instead of by rule.", "Leaving English to the last week: it needs 15 minutes a day for months."]),
  subjectGuide("Logical Reasoning", "logical-reasoning",
    "It is new to most FSc students: series, patterns, deductions and courses of action. It is learnt by solving many types, not by reading.",
    <ul>
      <li>Learn the common types one by one: number and letter series, analogies, seating and ranking, syllogisms, cause and effect.</li>
      <li>Time yourself: one minute a question at most.</li>
      <li>For deduction questions, use only what the statement says, not what you know.</li>
    </ul>,
    ["Bringing outside knowledge into deduction questions.", "Spending too long on one puzzle."]),
  {
    slug: "how-to-register-for-nums-mdcat",
    title: "How to register for the NUMS MDCAT",
    description: `How NUMS MDCAT registration works: when it opens, the fee, documents, the test (${nums.mcqs} MCQs plus a psychological test) and what happens after selection.`,
    answer: `NUMS runs its own registration on numspak.edu.pk, usually from mid-May to early June. In 2026 it was open from 18 May to 8 June, the fee was Rs 7,500 and the test was on ${nums.held2026}.`,
    updated: "2026-12-15",
    facts: [
      { b: "Rs 7,500", s: "registration fee, 2026" },
      { b: String(nums.mcqs), s: `MCQs in ${nums.time}` },
      { b: "50", s: "psychological test items" },
      { b: `Rs ${numsFee.open.toLocaleString("en-GB")}`, s: "paid to NUMS on selection" },
    ],
    body: (
      <>
        <h2>Who takes it</h2>
        <p>The NUMS test admits to the armed forces medical and dental colleges: Army Medical College and the CMH, HITEC, Wah, Karachi and Quetta colleges, plus the designated seats at the Bahria and Fazaia colleges. It is separate from the provincial MDCAT, so many students sit both. The college list: <a href="/nums-mdcat/colleges">NUMS colleges</a>.</p>
        <h2>The 2026 timeline</h2>
        <div className="pub-scroll"><table className="pub-table">
          <tbody>
            <tr><td>Registration</td><td>18 May to 8 June 2026, with a late fee to 15 June</td></tr>
            <tr><td>Fee</td><td>Rs 7,500 (late Rs 8,500); Rs 40,000 for a centre abroad</td></tr>
            <tr><td>Test</td><td>{nums.held2026}, 10 AM</td></tr>
            <tr><td>Merit lists</td><td>From 1 December 2026, about twice a week</td></tr>
          </tbody>
        </table></div>
        <h2>Steps</h2>
        <ol>
          <li>Create an account on the NUMS admission portal (linked from numspak.edu.pk) with your CNIC or B-Form.</li>
          <li>Fill in your matric and FSc marks (or expected marks), upload a photo and choose a test centre.</li>
          <li>Pay the fee by the method the portal gives and keep the receipt.</li>
          <li>Download the admit card when NUMS issues it and check the centre.</li>
          <li>After the result, apply for colleges in the separate admission window and rank them.</li>
        </ol>
        <h2>The test</h2>
        <p>Paper I is {nums.mcqs} MCQs in {nums.time}: {nums.split.map(([s, n]) => `${s} ${n}`).join(", ")}, with no negative marking. Paper II is a psychological test of 50 items in 15 minutes. Details: <a href="/nums-mdcat/paper-pattern">NUMS paper pattern</a> and <a href="/nums-mdcat/syllabus">syllabus</a>. Last year&apos;s cut-offs: <a href="/nums-mdcat/merit">NUMS merit list</a>.</p>
      </>
    ),
  },
  {
    slug: "army-medical-college-admission",
    title: "Army Medical College admission: medical cadet and NUMS routes",
    description: "How to get into Army Medical College, Rawalpindi: the medical cadet entry for boys (age, 70% FSc, NUMS MDCAT), the civilian route through NUMS, and what the test involves.",
    answer: "Army Medical College admits mainly through Pakistan Army's Medical Cadet Entry: boys aged 17 to 21 with at least 70% in FSc pre-medical, who register with the army and sit the NUMS MDCAT. Its fee for open merit was Rs 1,210,000 a year in 2025-26.",
    updated: "2026-12-15",
    facts: [
      { b: "17 to 21", s: "age for medical cadets" },
      { b: "70%", s: "FSc pre-medical needed" },
      { b: "NUMS", s: "test you must sit" },
      { b: "Rs 1.21m", s: "yearly fee, open merit 2025-26" },
    ],
    body: (
      <>
        <h2>Medical cadet entry</h2>
        <ul>
          <li>Male, 17 to 21 years old.</li>
          <li>FSc pre-medical with at least 70%, or A level Biology, Chemistry and Physics at grade C or better.</li>
          <li>Register on the Join Pakistan Army website when the entry opens (15 June to 14 July in 2026, for the 51st MBBS and 29th BDS entry).</li>
          <li>Sit the NUMS MDCAT; the army then runs its own selection steps for cadets.</li>
        </ul>
        <h2>Through NUMS</h2>
        <p>NUMS is the university of Army Medical College and fills its seats through the same test and portal as its other colleges. Check the NUMS admission notice of your year for the seats open to civilians. How to register: <a href="/guides/how-to-register-for-nums-mdcat">NUMS registration</a>.</p>
        <h2>The test</h2>
        <p>{nums.mcqs} MCQs in {nums.time} on the NUMS syllabus, then a psychological test. Practice: <a href="/nums-mdcat">NUMS MDCAT</a>. College details: <a href="/medical-colleges/army-medical-college">Army Medical College</a>.</p>
      </>
    ),
  },
  {
    slug: "mbbs-foreign-and-overseas-seats",
    title: "MBBS foreign and overseas seats in Pakistan",
    description: "How foreign and overseas Pakistani seats in MBBS work: how many there are, who can apply, the fee in dollars, the merit, and how they differ from open merit.",
    answer: "PMDC lets each college add foreign-student seats (10% of its seats) and self-finance or expatriate seats (up to 15%) on top of its open merit seats. They are filled on their own merit, much lower than open merit, and paid in dollars or at a higher fee.",
    updated: "2026-12-15",
    facts: [
      { b: "10%", s: "foreign-student seats" },
      { b: "15%", s: "self-finance and expatriate seats" },
      { b: "USD", s: "fee for most foreign seats" },
      { b: `${entry.hssc}%`, s: "FSc or equivalent needed" },
    ],
    body: (
      <>
        <h2>Who can apply</h2>
        <ul>
          <li><b>Foreign nationals</b>, including dual nationals in some colleges.</li>
          <li><b>Overseas Pakistanis</b> and their children, on the expatriate or overseas quota.</li>
          <li>Each university sets the test it wants: a valid MDCAT, or for foreign nationals the foreign test its notice names. Read the college&apos;s own notice.</li>
        </ul>
        <h2>How merit works</h2>
        <p>These seats have their own merit list. NUMS&apos;s overseas list for 2026-27, for example, closed between about 60% and 82% by college, against 87% to 88% on open merit: <a href="/nums-mdcat/merit">NUMS merit list</a>. Punjab&apos;s public colleges&apos; overseas seats closed at {merit.reserved.find((r) => r[0].startsWith("Overseas"))?.[1].toFixed(2)}% in UHS&apos;s first 2026 list.</p>
        <h2>Fees</h2>
        <p>Foreign seats are usually charged in US dollars. Dow Medical College, for example, charges an overseas Pakistani USD 18,911 for the first year. See <a href="/guides/mbbs-fee-in-pakistan">MBBS fee in Pakistan</a>.</p>
        <p>Foreign students admitted on the foreign quota cannot do a house job in Pakistan under PMDC&apos;s 2026-27 rules.</p>
      </>
    ),
  },
  {
    slug: "self-finance-mbbs-seats",
    title: "Self-finance MBBS seats: what they are and what they cost",
    description: "Self-finance MBBS seats in public medical colleges: who offers them, how merit works, what they cost compared with a private college, and how to apply.",
    answer: "A self-finance seat is a seat in a public medical college for which you pay a much higher fee in return for a lower merit. PMDC allows up to 15% of a college's seats as self-finance or expatriate seats. In Sindh, Dow Medical College charged Rs 768,895 for the first year in 2025-26.",
    updated: "2026-12-15",
    facts: [
      { b: "15%", s: "most seats a college may add" },
      { b: "Rs 768,895", s: "Dow, first year 2025-26" },
      { b: "Rs 1.2m", s: "KMDC tuition a year" },
      { b: `${lowPublic.toFixed(2)}%`, s: "Punjab open merit, last college" },
    ],
    body: (
      <>
        <h2>Who offers them</h2>
        <p>Mostly Sindh&apos;s public universities: Dow, JSMU, LUMHS, SMBBMU and Karachi Metropolitan University list self-finance seats in their joint prospectus. Punjab&apos;s public colleges admit on open merit and reserved seats through UHS instead. Elsewhere, check your university&apos;s notice.</p>
        <h2>Cost</h2>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th>Seat</th><th className="n">First year</th></tr></thead>
          <tbody>
            <tr><td>Dow Medical College, self-finance</td><td className="n">Rs 768,895</td></tr>
            <tr><td>Karachi Medical and Dental College, self-finance</td><td className="n">Rs 100,000 admission + Rs 1,200,000 tuition</td></tr>
            <tr><td>Dow Medical College, open merit</td><td className="n">Rs 119,500</td></tr>
            <tr><td>Private college (PMDC tuition cap)</td><td className="n">Rs 1.89 million and up</td></tr>
          </tbody>
        </table></div>
        <p>From the joint Sindh MBBS and BDS prospectus 2025-26. A self-finance seat in a public college still costs less than most private colleges: <a href="/medical-colleges/lowest-fee">fees compared</a>.</p>
        <h2>How to apply</h2>
        <ol>
          <li>Tick the self-finance category on the university&apos;s admission form; you are placed on open merit first if you qualify.</li>
          <li>Self-finance merit is published as its own list after the open merit lists.</li>
          <li>Pay the fee within the time on the list, or the seat moves on.</li>
        </ol>
      </>
    ),
  },
  {
    slug: "mdcat-for-a-level-students",
    title: "MDCAT for A level students: equivalence, subjects and merit",
    description: `How A and O level students apply for MBBS in Pakistan: IBCC equivalence, the subjects you need, the ${entry.hssc}% rule, the MDCAT and how your grades count in the aggregate.`,
    answer: `A level students apply like FSc students: get an IBCC equivalence certificate, show at least ${entry.hssc}% with Biology, Chemistry and Physics, and sit the MDCAT. IBCC's marks then count as your FSc (${mdcat.weights.hssc}%) and matric (${mdcat.weights.ssc}%) in the aggregate.`,
    updated: "2026-12-15",
    facts: [
      { b: `${entry.hssc}%`, s: "equivalence needed" },
      { b: "3", s: "A level sciences" },
      { b: `${mdcat.weights.mdcat}%`, s: "MDCAT share of merit" },
      { b: "IBCC", s: "issues the equivalence" },
    ],
    body: (
      <>
        <h2>Step by step</h2>
        <ol>
          <li>Apply to IBCC for equivalence of O level (as matric) and A level (as FSc pre-medical). Turn grades into marks first: <a href="/ibcc-equivalence-calculator">IBCC equivalence calculator</a>.</li>
          <li>You need Biology, Chemistry and Physics at A level. Some universities accept Mathematics in place of Physics; check the notice.</li>
          <li>Sit the MDCAT of your domicile province, or NUMS for armed forces colleges.</li>
          <li>Apply to colleges with the IBCC marks as your FSc and matric marks.</li>
        </ol>
        <h2>Watch for</h2>
        <ul>
          <li>Results come late: A level results are out in August, close to the MDCAT. Universities accept the equivalence later in the admission window.</li>
          <li>IBCC gives A* a fixed mark that changes by session; lower grades lose more marks than students expect.</li>
          <li>AKU does not accept IBCC conversion in place of grades: it asks for at least a B in each A level science.</li>
        </ul>
        <p>The MDCAT syllabus follows the Punjab FSc books, so A level students should read the textbook chapters that A level does not cover: <a href="/mdcat/syllabus">MDCAT syllabus</a>.</p>
      </>
    ),
  },
  {
    slug: "fsc-improvement-for-mdcat",
    title: "FSc improvement for MDCAT: is it worth it?",
    description: `When improving your FSc marks helps your MBBS chances, how much it adds to the aggregate, and the timing to watch with the board and the admission lists.`,
    answer: `FSc counts ${mdcat.weights.hssc}% of the aggregate, so every 10 extra FSc marks out of 1,200 add about ${((10 / 1200) * mdcat.weights.hssc).toFixed(2)} to it. Improvement is worth it when you are close to the closing merit and can sit the board exam without losing MDCAT time.`,
    updated: "2026-12-15",
    facts: [
      { b: `${mdcat.weights.hssc}%`, s: "FSc share of merit" },
      { b: ((10 / 1200) * mdcat.weights.hssc).toFixed(2), s: "aggregate per 10 FSc marks" },
      { b: ((50 / 1200) * mdcat.weights.hssc).toFixed(2), s: "aggregate per 50 FSc marks" },
      { b: (mdcat.weights.mdcat / mdcat.mcqs).toFixed(2), s: "aggregate per 1 MDCAT mark" },
    ],
    body: (
      <>
        <h2>What it adds</h2>
        <p>One extra MDCAT mark adds {(mdcat.weights.mdcat / mdcat.mcqs).toFixed(2)} to the aggregate; one extra FSc mark out of 1,200 adds {(mdcat.weights.hssc / 1200).toFixed(3)}. So 50 more FSc marks are worth about {Math.round(((50 / 1200) * mdcat.weights.hssc) / (mdcat.weights.mdcat / mdcat.mcqs))} MDCAT marks. Try your own numbers on the <a href="/mdcat/aggregate-calculator">aggregate calculator</a>.</p>
        <h2>When it is worth it</h2>
        <ul>
          <li>Your FSc is clearly below your ability (an illness, one bad paper) and you can gain 50 marks or more.</li>
          <li>You are repeating the MDCAT anyway, so you have the year.</li>
          <li>The improvement result comes out before the admission lists close. Universities have used improved marks since the Lahore High Court ordered UHS to in February 2022, but check your university&apos;s rule for the year.</li>
        </ul>
        <h2>When it is not</h2>
        <p>If the board exam would eat the months you need for the MDCAT. The MDCAT carries more weight, and its marks are easier to gain. Repeating? See <a href="/guides/mdcat-preparation-for-repeaters">MDCAT for repeaters</a>.</p>
      </>
    ),
  },
  {
    slug: "mdcat-test-day",
    title: "MDCAT test day: what to bring and the rules",
    description: "What to bring to the MDCAT, what is banned, when to report and how to use the three hours, from UHS's admit card notice for the 2026 test.",
    answer: "Bring your printed admit card and your original CNIC, juvenile card or passport. You may also bring a clear clipboard, two blue ballpoint pens and a clear water bottle. Phones, calculators, smart watches and any device are banned. In 2026 UHS asked candidates to report by 9 AM.",
    updated: "2026-12-15",
    facts: [
      { b: "9 AM", s: "last entry, UHS 2026" },
      { b: `${mdcat.hours} hours`, s: `for ${mdcat.mcqs} MCQs` },
      { b: "2", s: "blue ballpoint pens" },
      { b: "0", s: "negative marking" },
    ],
    body: (
      <>
        <h2>Bring</h2>
        <ul>
          <li>The admit card, printed on white A4 paper.</li>
          <li>Original CNIC (18 and over), juvenile card (under 18) or passport. B-Form, domicile, certificates and photocopies are not accepted.</li>
          <li>A transparent clipboard, two blue ballpoint pens and a small transparent water bottle.</li>
        </ul>
        <h2>Leave at home</h2>
        <p>Phones, calculators, smart or digital watches, Bluetooth or any electronic device, books and notes. There is nowhere to keep valuables, and you may not leave before the paper ends.</p>
        <h2>The three hours</h2>
        <ol>
          <li>First pass: answer every question you know at once, and mark the rest.</li>
          <li>Second pass: the marked ones. Give a hard numerical one minute, then move on.</li>
          <li>Last 15 minutes: fill every remaining bubble. There is no negative marking.</li>
          <li>Check that every answer is filled in the right row.</li>
        </ol>
        <p>Practice in the same conditions with a <a href="/mdcat/full-mock-test">full timed mock</a>. Each testing body issues its own notice, so read yours when the admit card comes out.</p>
      </>
    ),
  },
  {
    slug: "mbbs-abroad-vs-pakistan",
    title: "MBBS abroad or in Pakistan? What PMDC requires",
    description: "MBBS abroad vs in Pakistan: PMDC's conditions for foreign colleges (60% FSc, 50% MDCAT, recognised list, NRE licensing exam), costs, and when going abroad makes sense.",
    answer: `To practise in Pakistan after MBBS abroad you need, before you go, ${entry.hssc}% in FSc and 50% in the MDCAT, a college on PMDC's recognised list and PMDC's registration certificate; after you graduate you must pass PMDC's National Registration Examination.`,
    updated: "2026-12-15",
    facts: [
      { b: `${entry.hssc}%`, s: "FSc before going" },
      { b: "50%", s: "MDCAT before going" },
      { b: "NRE", s: "licensing exam on return" },
      { b: `${lowPrivate.toFixed(0)}%`, s: "about the lowest Punjab private merit" },
    ],
    body: (
      <>
        <h2>PMDC&apos;s conditions for a foreign degree</h2>
        <ul>
          <li>At least {entry.hssc}% in FSc and 50% in the MDCAT (or 50% in an MCAT or UCAT).</li>
          <li>A college on PMDC&apos;s list of recognised foreign institutions, teaching a five-year programme of at least 6,200 hours with 80% attendance.</li>
          <li>PMDC&apos;s online registration certificate before you join, and the host country&apos;s language course before admission.</li>
          <li>Back home: the National Registration Examination, two parts, at least 60% in each, before PMDC licenses you.</li>
        </ul>
        <h2>Compare honestly</h2>
        <ul>
          <li>A Pakistani private college admits on merit as low as about {lowPrivate.toFixed(0)}% in the later lists and costs about Rs 2 to 2.7 million a year: <a href="/medical-colleges/lowest-fee">fees</a>.</li>
          <li>Abroad, tuition can be lower, but add travel, living costs and the risk of failing the NRE.</li>
          <li>A higher MDCAT score widens your Pakistani choices most. See <a href="/mdcat/college-predictor">which college you can get</a>.</li>
        </ul>
      </>
    ),
  },
];
