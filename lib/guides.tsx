/* The guides at /guides. Each is plain writing with a short answer first, since that is what a student wants and
   what a search engine quotes. Facts about the tests come from lib/public.ts so they change in one place. */
import type { ReactNode } from "react";
import { places, privateColleges, privateCount, privateSeats, publicColleges, publicCount } from "@/lib/colleges";
import { data, entry, mdcat, merit, meritKmu, next, nums, subjects } from "@/lib/public";
import { site } from "@/lib/site";
import { collegeHref } from "@/lib/college-pages";

/* facts: four numbers under the short answer. steps: the method at a glance, each pointing at the section (counted
   from 1) that explains it. question: one question from the free set (lib/public-data.json) to try halfway through. */
export type Guide = {
  slug: string; title: string; description: string; answer: string; updated: string; body: ReactNode;
  facts: { b: string; s: string }[];
  steps?: { t: string; s: string; to: number }[];
  question?: string;
};

/* The chapters the last UHS paper drew most from, for the plans that have to choose what to do first. */
const heavy = (subject: string, n = 4) => (data.paper.chapters[subject] ?? []).slice(0, n).map((c) => `${c.chapter} (${c.n})`).join(", ");
const passMarks = Math.ceil((mdcat.mcqs * mdcat.pass.mbbs) / 100);

const split = subjects.map((s) => `${s.name} ${s.count}`).join(", ");

/* Numbers for the aggregate and marks guides, worked out from lib/public.ts so they follow any change there. The
   example student: MDCAT 162, FSc 1,080 and matric 1,100 out of 1,200 (the same as the calculator page). */
const egParts = [(162 / mdcat.mcqs) * mdcat.weights.mdcat, (1080 / 1200) * mdcat.weights.hssc, (1100 / 1200) * mdcat.weights.ssc];
const egAgg = egParts.reduce((a, b) => a + b, 0);
const lowest = merit.colleges.at(-1)![2];
const highest = merit.colleges[0]![2];
const bdsMarks = Math.ceil((mdcat.mcqs * mdcat.pass.bds) / 100);
/* MDCAT marks that reach an aggregate when FSc and matric are both `pct` percent; above the paper's total = out of reach. */
const needFor = (agg: number, pct: number) => Math.ceil(((agg - (pct / 100) * (mdcat.weights.hssc + mdcat.weights.ssc)) / mdcat.weights.mdcat) * mdcat.mcqs);
const needAt90 = needFor(lowest, 90);
/* Both provinces' public colleges in one ranking by closing merit, for the top colleges guide; and last year's ends of
   the Punjab list with how many colleges closed lower than a year before, for the expected merit guide. */
const topAll = [
  ...merit.colleges.map(([name, city, m]) => ({ name, city, merit: m, province: "Punjab" })),
  ...meritKmu.colleges.map(([name, city, m]) => ({ name, city, merit: m, province: "Khyber Pakhtunkhwa" })),
].sort((a, b) => b.merit - a.merit);
const withBefore = merit.colleges.filter((c) => c[3] !== null);
const lowestBefore = Math.min(...withBefore.map((c) => c[3]!));
const highestBefore = Math.max(...withBefore.map((c) => c[3]!));
const compared = withBefore.length;
const closedLower = withBefore.filter((c) => c[2] < c[3]!).length;
const reach = (n: number) => (n > mdcat.mcqs ? "mumkin nahin" : `${Math.max(n, 0)} / ${mdcat.mcqs}`);

/* The preparation guides, listed together on the main study plan so it works as their hub. */
const prepGuides: [string, string, string][] = [
  ["/guides/mdcat-and-fsc-together", `MDCAT ${site.season} with FSc`, "if the test comes right after your board exams"],
  ["/guides/mdcat-preparation-during-fsc", "MDCAT preparation during FSc", "starting in 1st or 2nd year"],
  ["/guides/mdcat-preparation-in-one-month", "MDCAT preparation in one month", "the last four weeks"],
  ["/guides/mdcat-preparation-in-15-days", "MDCAT preparation in 15 days", "the final stretch"],
  ["/guides/mdcat-preparation-for-repeaters", "MDCAT preparation for repeaters", "a second attempt"],
  ["/guides/best-books-for-mdcat-preparation", "Best books for MDCAT", "what to read and what to skip"],
  ["/guides/how-to-practice-mcqs", "How to practice MCQs", "a method that raises your score"],
  ["/guides/mdcat-ki-tayari-kaise-karein", "MDCAT ki tayari kaise karein", "the same plan in Roman Urdu"],
];

export const guides: Guide[] = [
  {
    slug: "how-to-prepare-for-mdcat",
    title: `How to Prepare for MDCAT ${site.season}: Study Plan at Home`,
    description: `The best way to prepare for MDCAT ${site.season}, at home or alongside an academy: what to study first, how many hours and MCQs a day, and when to start full mocks.`,
    answer: `The best way to prepare is to finish the syllabus chapter by chapter with MCQs after every chapter, spend your time in proportion to the paper (${split}), and switch to full timed mocks in the last six weeks.`,
    updated: "2026-12-05",
    facts: [
      { b: String(mdcat.mcqs), s: "MCQs in the paper" },
      { b: `${mdcat.hours} hours`, s: "one minute a question" },
      { b: "70%", s: "Biology and Chemistry" },
      { b: "6 weeks", s: "of full mocks at the end" },
    ],
    steps: [
      { t: "Cover every chapter", s: "Read it, then MCQs the same day", to: 2 },
      { t: "Fix weak chapters", s: "Most marks per hour", to: 3 },
      { t: "Sit full mocks", s: "One a week, last six weeks", to: 4 },
    ],
    question: "BIO-0999",
    body: (
      <>
        <h2>Start from the paper, not the books</h2>
        <p>The MDCAT has {mdcat.mcqs} MCQs in {mdcat.hours} hours: {split}. Biology and Chemistry together are 70% of your marks, so they deserve about 70% of your hours. English and Logical Reasoning are 18 questions between them, and they are quick to improve with regular short practice.</p>
        <p>Print the <a href="/mdcat/syllabus">chapter list</a> and tick chapters off. A plan you can see is a plan you keep.</p>

        <h2>Phase 1: cover every chapter once</h2>
        <ul>
          <li>Read one chapter from the textbook, then answer MCQs on that chapter the same day.</li>
          <li>Aim for 40 to 60 MCQs a day on school days and 100 or more on free days.</li>
          <li>Read the explanation for every question you got wrong and every question you guessed.</li>
          <li>Keep a single list of the facts you keep forgetting. Read it once a week.</li>
        </ul>

        <h2>Phase 2: fix weak chapters</h2>
        <p>Once every chapter has been covered, your results by chapter show where the marks are. A chapter at 55% gives more marks per hour than a chapter at 85%. Redo your wrong questions first, then practice fresh questions on the same chapter until it reaches 75% or more.</p>
        <p>Past papers help here too. The <a href="/mdcat/biology/past-papers">Biology</a>, <a href="/mdcat/chemistry/past-papers">Chemistry</a> and <a href="/mdcat/physics/past-papers">Physics</a> past paper pages list every UHS question since 2008 by chapter, so you can see which chapters come up year after year.</p>

        <h2>Phase 3: full mocks in the last six weeks</h2>
        <ul>
          <li>Sit one full mock of {mdcat.mcqs} MCQs in {mdcat.hours} hours every week, at the same time of day as the real test.</li>
          <li>That is one minute per question. Mark and move on when a question takes longer.</li>
          <li>There is no negative marking, so never leave a question blank.</li>
          <li>Spend as long reviewing the mock as you spent sitting it.</li>
        </ul>

        <h2>Preparing at home, without an academy</h2>
        <p>You can prepare for the MDCAT at home. What an academy gives you is structure, a fixed timetable and regular tests, and you can build all three yourself:</p>
        <ul>
          <li><b>Books:</b> your FSc textbooks are the syllabus. Read the chapter in the textbook before you answer MCQs on it, because the paper is set from the same content.</li>
          <li><b>Timetable:</b> fix the same study hours every day and write the chapters for each week on one page. Missing a day is fine, missing a week is not.</li>
          <li><b>Tests:</b> answer MCQs on every chapter you finish, and sit a timed test at the end of each week on everything covered so far.</li>
          <li><b>Feedback:</b> track your score by chapter, so you can see which chapters are holding you back instead of guessing.</li>
        </ul>

        <h2>How many hours a day</h2>
        <p>During FSc classes, two to three focused hours a day is enough to cover the syllabus once by the summer. After your FSc exams, six to eight hours a day is realistic, split into blocks of about 90 minutes with a break between them. Hours matter less than what you do in them.</p>
        <blockquote>An hour of MCQs with explanations beats three hours of rereading.</blockquote>

        <h2>If you have three months or less</h2>
        <p>Skip nothing in Biology, do the high-yield Chemistry and Physics chapters first, and start weekly mocks straight away. The <a href="/mdcat/past-papers">past papers with answers</a> show which chapters carried the most questions.</p>

        <h2>If you have one month, or 15 days</h2>
        <p>Do not start new reading. Spend the time on MCQs from the chapters that carry the most marks, read every explanation, and sit two or three full timed papers, reviewing each one the next day. In the last 15 days, cut to one chapter revision block and one timed set a day so you reach the test rested. A quick way to see where you stand today is the <a href="/mdcat/mock-test">free mini mock</a>.</p>

        <h2>Preparing for MDCAT {site.season}</h2>
        <p>PMDC has not announced the {site.season} date yet, and there is talk of moving the test closer to the FSc exams. Either way, starting now with Biology and Chemistry leaves room for both. See <a href="/mdcat/2027">MDCAT {site.season}</a> for what is confirmed and a month-by-month plan.</p>

        <h2>Common mistakes</h2>
        <ul>
          <li>Reading for months without answering MCQs. Recall under time pressure is a separate skill.</li>
          <li>Doing thousands of MCQs without reading the explanations.</li>
          <li>Leaving English and Logical Reasoning to the last week.</li>
          <li>Ignoring FSc marks. They are {mdcat.weights.hssc}% of your <a href="/mdcat/aggregate-calculator">aggregate</a>.</li>
        </ul>

        <h2>Every preparation guide</h2>
        <p>One plan for each situation. Pick the one that matches the time you have.</p>
        <ul>
          {prepGuides.map(([href, name, when]) => <li key={href}><a href={href}>{name}</a>: {when}</li>)}
        </ul>
      </>
    ),
  },
  {
    slug: "how-to-practice-mcqs",
    title: "How to practice MCQs so your score actually goes up",
    description: "A method for MCQ practice: untimed first, then timed, review every wrong answer, redo mistakes after a few days, and how to guess MCQs correctly when you are stuck.",
    answer: "Practice a chapter untimed until you understand it, then timed at one minute a question, and review every wrong or guessed answer the same day. Redo those questions a few days later.",
    updated: "2026-12-05",
    facts: [
      { b: "70%", s: "on a chapter before timing" },
      { b: "1 minute", s: "a question, timed" },
      { b: "20 to 30", s: "questions a timed set" },
      { b: "3 to 4 days", s: "before you redo mistakes" },
    ],
    steps: [
      { t: "Untimed", s: "Understand why", to: 1 },
      { t: "Timed", s: "One minute each", to: 1 },
      { t: "Review", s: "Every wrong and guessed answer", to: 2 },
      { t: "Redo", s: "Mistakes, days later", to: 3 },
    ],
    question: "BIO-6013",
    body: (
      <>
        <h2>Untimed first, timed second</h2>
        <p>When a chapter is new, answer its questions without a clock and read the explanation after each one. The aim is to understand why. When you are above 70% on a chapter, switch to timed sets of 20 to 30 questions at one minute each, which is the pace of the real paper.</p>

        <h2>Review is where the marks come from</h2>
        <p>For each wrong answer, decide which of three things happened:</p>
        <ul>
          <li><b>You did not know the fact.</b> Go back to the textbook page and add it to your forgetting list.</li>
          <li><b>You knew it but misread the question.</b> Underline words like not, except, always and most in the stem.</li>
          <li><b>You were between two options.</b> Read why the other option is wrong. This is where a good explanation matters most.</li>
        </ul>
        <p>Review guessed answers too, even the ones you got right.</p>
        <blockquote>A lucky guess is a wrong answer waiting for the real paper.</blockquote>

        <h2>Redo your mistakes</h2>
        <p>Answer your wrong questions again after three or four days, without looking at the answer first. If you get one wrong twice, the gap is in the concept and not the question, so reread that part of the chapter.</p>

        <h2>Mix chapters once you are confident</h2>
        <p>The real paper jumps between chapters. After a subject is covered, practice mixed sets from the whole subject so you learn to recognise which chapter a question belongs to.</p>

        <h2>How to guess MCQs correctly</h2>
        <p>The MDCAT has no negative marking, so never leave a question blank. When you are not sure, a careful guess still beats a random one:</p>
        <ul>
          <li><b>Cross out what you know is wrong.</b> Removing two options turns a one in four guess into one in two.</li>
          <li><b>Be careful with always, never and only.</b> Biology and chemistry facts have exceptions, so an option with an absolute word is wrong more often than not.</li>
          <li><b>Look at opposite pairs.</b> When two options say the opposite of each other, the answer is often one of them.</li>
          <li><b>Check the units in physics.</b> An option with the wrong unit or a number of the wrong size can be dropped without any working.</li>
          <li><b>Go with your first reasoned choice.</b> Change an answer only when you find a real reason, not a feeling.</li>
        </ul>
        <p>Mark every guess in practice and review it afterwards. Guessing well is a skill for the exam hall; it does not replace knowing the chapter.</p>

        <h2>How many MCQs is enough?</h2>
        <p>There is no magic number. Two hundred questions reviewed properly beat a thousand rushed. A useful check is your score on questions you have never seen: when that is steady above your target across every chapter, you are ready for full mocks.</p>
      </>
    ),
  },
  {
    slug: "mdcat-vs-nums-vs-aku",
    title: "MDCAT vs NUMS vs AKU test: differences and how to prepare",
    description: `The MDCAT, NUMS MDCAT and AKU test compared: number of MCQs, time, subjects and negative marking, and how to prepare for more than one.`,
    answer: `The MDCAT is ${mdcat.mcqs} MCQs in ${mdcat.hours} hours with five subjects. The NUMS MDCAT is ${nums.mcqs} subject MCQs in ${nums.time} plus a psychological test. The AKU test is 100 MCQs in 2 hours with a reasoning section and some negative marking.`,
    updated: "2026-12-02",
    facts: [
      { b: String(mdcat.mcqs), s: "MDCAT MCQs" },
      { b: String(nums.mcqs), s: "NUMS MCQs" },
      { b: "100", s: "AKU MCQs" },
      { b: "Only AKU", s: "has negative marking" },
    ],
    question: "LR-0057",
    body: (
      <>
        <h2>Side by side</h2>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th></th><th>MDCAT</th><th>NUMS MDCAT</th><th>AKU test</th></tr></thead>
          <tbody>
            <tr><td>For</td><td>Public and private medical and dental colleges</td><td>Army medical colleges and NUMS affiliates</td><td>Aga Khan University</td></tr>
            <tr><td>MCQs</td><td>{mdcat.mcqs}</td><td>{nums.mcqs}, plus a 50-item psychological test</td><td>100</td></tr>
            <tr><td>Time</td><td>{mdcat.hours} hours</td><td>{nums.time}</td><td>2 hours</td></tr>
            <tr><td>Subjects</td><td>Biology, Chemistry, Physics, English, Logical Reasoning</td><td>Biology, Chemistry, Physics, English</td><td>Science achievement, science and mathematics reasoning</td></tr>
            <tr><td>Negative marking</td><td>No</td><td>No</td><td>0.25 in the science achievement section</td></tr>
          </tbody>
        </table></div>
        <p>Figures are from each body&apos;s 2026 notices and can change. Check the official notice for your year before the test. AKU says it is likely to use the UCAT from the 2027 admission cycle, with details to follow: see <a href="/aku-test/ucat">AKU and the UCAT</a>.</p>

        <h2>What overlaps</h2>
        <blockquote>Prepare the MDCAT syllabus well and you have covered most of the other two.</blockquote>
        <p>Biology, Chemistry and Physics at FSc level are the core of all three. If you prepare the PMDC syllabus well, you have covered most of the NUMS science content and the science achievement part of the AKU test.</p>

        <h2>What is different</h2>
        <ul>
          <li><b>NUMS</b> has no Logical Reasoning, gives English more questions, and lists some chapters PMDC does not. See the <a href="/nums-mdcat">NUMS chapter list</a>.</li>
          <li><b>AKU</b> tests reasoning with numbers and data, which FSc does not train directly. Practice quantitative comparison, data sufficiency and reading graphs. See the <a href="/aku-test">AKU page</a>.</li>
          <li><b>AKU</b> has negative marking in one section, so blind guessing costs marks there. In the MDCAT and NUMS tests, always answer every question.</li>
          <li><b>AKU</b> also asks for a valid MDCAT score, so the MDCAT is part of an AKU application too.</li>
        </ul>

        <h2>Preparing for more than one</h2>
        <ol>
          <li>Build your plan around the <a href="/mdcat">MDCAT</a>, since it has the widest syllabus and decides most seats.</li>
          <li>Add the NUMS-only chapters in the month before the NUMS test.</li>
          <li>Give AKU reasoning two or three short sessions a week from the start. It improves slowly and steadily.</li>
        </ol>
      </>
    ),
  },
  {
    slug: "medical-colleges-in-pakistan",
    title: "Medical Colleges in Pakistan 2026: List, Merit and Top 10",
    description: `The top 10 government medical colleges by 2026 closing merit, then all ${publicCount} government and ${privateCount} private medical colleges in Pakistan by province and city, with MBBS seats.`,
    answer: `PMDC's lists carry ${publicCount} government and ${privateCount} private medical colleges. Government colleges cost far less and fill first, so their merit is highest: the last open merit seat in Punjab closed at ${merit.colleges.at(-1)![2].toFixed(2)}% in 2026.`,
    updated: "2026-12-01",
    facts: [
      { b: String(publicCount), s: "government colleges" },
      { b: String(privateCount), s: "private colleges" },
      { b: `${merit.colleges[0]![2].toFixed(2)}%`, s: "highest closing merit, 2026" },
      { b: privateSeats.toLocaleString("en-GB"), s: "private MBBS seats a year" },
    ],
    body: (
      <>
        <h2>Top government medical colleges in Punjab by merit</h2>
        <p>Students rank colleges by the merit they close at. This is the aggregate of the last student admitted to MBBS on open merit in the UHS first list of {merit.listed.now}. Every government and private MBBS college, with its teaching hospitals, has its own page in the <a href="/medical-colleges">medical colleges list</a>.</p>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th>Rank</th><th>College</th><th>City</th><th>Closing merit</th></tr></thead>
          <tbody>
            {merit.colleges.slice(0, 10).map(([name, city, now], i) => <tr key={name}><td>{i + 1}</td><td>{collegeHref(name) ? <a href={collegeHref(name)}>{name}</a> : name}</td><td>{city}</td><td>{now.toFixed(2)}%</td></tr>)}
          </tbody>
        </table></div>
        <p>All {merit.colleges.length} colleges on that list, with last year&apos;s merit beside them, are on the <a href="/mdcat/merit-list/uhs">UHS merit list page</a>, and every province together is on <a href="/guides/top-medical-colleges-in-pakistan">top medical colleges in Pakistan by merit</a>.</p>

        <h2>How admission works</h2>
        <p>Every medical and dental college in Pakistan admits on one aggregate: MDCAT {mdcat.weights.mdcat}%, FSc {mdcat.weights.hssc}% and matric {mdcat.weights.ssc}%. You need at least {entry.hssc}% in FSc pre-medical and {mdcat.pass.mbbs}% in the MDCAT for MBBS ({mdcat.pass.bds}% for BDS) to be eligible at all. Work out yours with the <a href="/mdcat/aggregate-calculator">aggregate calculator</a>.</p>
        <p>Government colleges are filled by the admitting university of each province, such as UHS in Punjab and KMU in Khyber Pakhtunkhwa, in order of aggregate. Private colleges use the same aggregate and are filled after them.</p>

        <h2>Top government medical colleges in Khyber Pakhtunkhwa by merit</h2>
        <p>KMU fills the public colleges of Khyber Pakhtunkhwa. These are the closing merits for MBBS on open merit in {meritKmu.now.round} of the {meritKmu.now.session} session ({meritKmu.now.date}).</p>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th>Rank</th><th>College</th><th>City</th><th>Closing merit</th></tr></thead>
          <tbody>
            {meritKmu.colleges.map(([name, city, now], i) => <tr key={name}><td>{i + 1}</td><td>{name}</td><td>{city}</td><td>{now.toFixed(2)}%</td></tr>)}
          </tbody>
        </table></div>
        <p>Last year&apos;s figures and BDS are on the <a href="/mdcat/merit-list/kmu">KMU merit list page</a>; work out where you stand with the <a href="/mdcat/aggregate-calculator/kmu">KMU aggregate calculator</a>. Sindh&apos;s universities publish merit lists by candidate rather than a closing merit for each college.</p>

        <h2>Government medical colleges by province</h2>
        {publicColleges.map((r) => (
          <div key={r.region} className="gd-group">
            <h3>{r.region}<span>{r.list.length}</span></h3>
            <ul className="gd-names">{r.list.map(([name, city]) => <li key={name}><b>{name}</b><small>{city}</small></li>)}</ul>
          </div>
        ))}
        <p>Punjab&apos;s 2026 merit list also carries two newer colleges, in Mianwali and Mandi Bahauddin.</p>
        <p>By city: {places.map((p, i) => <span key={p.slug}>{i > 0 && ", "}<a href={`/medical-colleges/${p.slug}`}>{p.name}</a></span>)}.</p>

        <h2>Private medical colleges by city</h2>
        <p>With MBBS seats a year, as PMDC lists them.</p>
        {privateColleges.map((c) => (
          <div key={c.city} className="gd-group">
            <h3>{c.city}<span>{c.list.length}</span></h3>
            <ul className="gd-names">{c.list.map(([name, seats]) => <li key={name}><b>{name}</b><small>{seats} seats</small></li>)}</ul>
          </div>
        ))}

        <h2>Government or private</h2>
        <ul>
          <li><b>Fee.</b> A government college in Punjab costs about Rs 18,000 a year. A private college may charge up to PMDC&apos;s cap, about Rs 1.9 million a year. See the <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a>.</li>
          <li><b>Merit.</b> Government seats close above 93% in Punjab. Private colleges close lower, and each publishes its own list.</li>
          <li><b>Hospital.</b> Older government colleges are attached to the largest teaching hospitals. For a private college, look at its own teaching hospital before you pay.</li>
        </ul>
        <blockquote>One more correct answer in the MDCAT adds about {(mdcat.weights.mdcat / mdcat.mcqs).toFixed(2)} to your aggregate. Colleges in Punjab are separated by less than that.</blockquote>

        <h2>Before you choose</h2>
        <ol>
          <li>Confirm the college is recognised on <a href="https://pmdc.pk" rel="noopener">pmdc.pk</a> on the day you apply. Recognition and seats can change.</li>
          <li>Compare your aggregate with last year&apos;s closing merit of each college, then list every college you would accept in order.</li>
          <li>Ask a private college for its full yearly fee in writing, with hostel and transport.</li>
        </ol>
        <p>Lists are from PMDC and merit from UHS, read on 1 December 2026.</p>
      </>
    ),
  },
  {
    slug: "mbbs-fee-in-pakistan",
    title: "MBBS Fee in Pakistan 2026: Govt Rs 18,000, Private Rs 1.89m",
    description: "MBBS fee in government medical colleges is about Rs 18,000 a year in Punjab; private colleges charge up to PMDC's cap of Rs 1.89 million. 5-year totals and what the cap leaves out.",
    answer: "A government medical college in Punjab charges about Rs 18,000 a year. Private colleges are capped by PMDC at Rs 1.8 million a year in tuition, Rs 1.89 million for 2025-26 after the allowed 5% rise, and some may charge more with PMDC's approval.",
    updated: "2026-12-01",
    facts: [
      { b: "Rs 18,000", s: "a year, government (Punjab)" },
      { b: "Rs 1.89m", s: "private cap a year, 2025-26" },
      { b: "Rs 2.5m", s: "most PMDC can approve" },
      { b: "5 years", s: "MBBS, 4 for BDS" },
    ],
    body: (
      <>
        <h2>Government and private fee at a glance</h2>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th></th><th>Government (Punjab)</th><th>Private, at the 2025-26 cap</th></tr></thead>
          <tbody>
            <tr><td>Tuition a year</td><td>About Rs 18,000</td><td>Rs 1.89 million</td></tr>
            <tr><td>MBBS, 5 years</td><td>About Rs 90,000</td><td>About Rs 9.45 million</td></tr>
            <tr><td>BDS, 4 years</td><td>About Rs 72,000</td><td>About Rs 7.56 million</td></tr>
          </tbody>
        </table></div>
        <p>The totals are the yearly figure times the years, before any yearly rise and without hostel, transport or examination fees.</p>

        <h2>Government medical colleges</h2>
        <p>The yearly fee of a public medical college in Punjab is about Rs 18,000, the figure reported with the UHS merit list of December 2025. Hostel and mess are charged separately. Other provinces set their own fees.</p>
        <p>That is why government seats fill first and their merit is highest. See the <a href="/guides/medical-colleges-in-pakistan">list of medical colleges with closing merit</a>.</p>

        <h2>Private medical colleges: the PMDC cap</h2>
        <ul>
          <li><b>Rs 1.8 million a year</b> is the base cap on tuition for MBBS and BDS that PMDC set in 2025.</li>
          <li><b>Rs 1.89 million</b> is the cap for the 2025-26 session, after the 5% rise PMDC allowed.</li>
          <li><b>From 2026-27</b> a rise is tied to inflation (the Consumer Price Index), as notified by PMDC.</li>
          <li><b>Up to Rs 2.5 million</b> can be approved by PMDC for a college that proves its costs with audited accounts. In August 2026 the health minister said 35 colleges had been allowed Rs 2.1 million.</li>
        </ul>
        <blockquote>A college may not charge above the cap unless PMDC has approved it for that college.</blockquote>

        <h2>What the cap leaves out</h2>
        <p>Under PMDC&apos;s agreement with the private colleges, reported in February 2026, the cap is on tuition. Examination fee, university and PMDC registration fee, hostel and transport are charged on top. Ask for these in writing before you pay.</p>

        <h2>How to pay less</h2>
        <ol>
          <li>Raise your aggregate. The gap between a government and a private seat is a few marks in the MDCAT. Check yours with the <a href="/mdcat/aggregate-calculator">aggregate calculator</a>.</li>
          <li>Practice by chapter and sit timed mocks. Start with the <a href="/mdcat/mock-test">free mock test</a>.</li>
          <li>Ask each college about merit scholarships and fee instalments before the first payment.</li>
        </ol>
        <p>Figures are from PMDC&apos;s notifications as reported by Dawn, Geo and The Express Tribune between April 2025 and August 2026. Confirm the fee with the college and on <a href="https://pmdc.pk" rel="noopener">pmdc.pk</a> for your session.</p>
      </>
    ),
  },
  {
    slug: "mdcat-preparation-in-one-month",
    title: "How to prepare for MDCAT in one month: a 30 day plan",
    description: "A day by day plan to prepare for the MDCAT in one month: which chapters first, how many MCQs a day, when to sit mocks and what to leave.",
    answer: `In one month, spend three weeks on MCQs from the heaviest Biology and Chemistry chapters, one subject block a day, and the last week on full timed mocks. Passing needs ${passMarks} of ${mdcat.mcqs}; a good seat needs far more.`,
    updated: "2026-12-01",
    facts: [
      { b: "30 days", s: "three weeks of chapters, one of mocks" },
      { b: "150+", s: "MCQs a day" },
      { b: "4", s: "full mocks in the last week" },
      { b: String(passMarks), s: `marks to pass for MBBS` },
    ],
    steps: [
      { t: "Days 1 to 12", s: "Biology, heavy chapters first", to: 2 },
      { t: "Days 13 to 21", s: "Chemistry, then Physics", to: 3 },
      { t: "Days 22 to 30", s: "Full mocks and weak chapters", to: 4 },
    ],
    body: (
      <>
        <h2>Be honest about one month</h2>
        <p>One month is enough to pass and to lift a score that already has a base from FSc. It is not enough to learn every chapter from nothing. So the plan is about order: the chapters that carry the most questions come first.</p>
        <p>Start with the <a href="/mdcat/mock-test">free mock test</a> today. Your score by subject tells you where the month should go.</p>

        <h2>Days 1 to 12: Biology</h2>
        <p>Biology is {subjects[0]!.count} of {mdcat.mcqs} MCQs. In the {data.paper.year} paper the most tested chapters were {heavy("Biology", 5)}.</p>
        <ul>
          <li>One or two chapters a day, in that order. Read the chapter fast, then do 100 MCQs on it the same day.</li>
          <li>Read the explanation of every wrong answer and every guess.</li>
          <li>Write the facts you miss on one sheet. Read it every night.</li>
        </ul>

        <h2>Days 13 to 21: Chemistry and Physics</h2>
        <ul>
          <li><b>Chemistry, five days.</b> Most tested in {data.paper.year}: {heavy("Chemistry")}.</li>
          <li><b>Physics, four days.</b> Most tested in {data.paper.year}: {heavy("Physics")}. Learn the formulas, then do numericals against the clock.</li>
          <li>Keep 30 Biology MCQs a day so the first twelve days do not fade.</li>
          <li>English and Logical Reasoning: 15 MCQs a day from now to the test.</li>
        </ul>

        <h2>Days 22 to 30: full mocks</h2>
        <ol>
          <li>Sit a full mock of {mdcat.mcqs} MCQs in {mdcat.hours} hours every second day, at the hour of the real test.</li>
          <li>On the days between, review the mock and redo the chapters you lost most marks in.</li>
          <li>There is no negative marking. Answer every question.</li>
          <li>Stop new chapters two days before the test. Read your sheet and sleep.</li>
        </ol>
        <blockquote>A chapter you practiced beats two chapters you only read.</blockquote>
        <p>See every chapter and its weight in the <a href="/mdcat/syllabus">syllabus</a> and the <a href="/mdcat/most-repeated-mcqs">most tested chapters</a>.</p>
      </>
    ),
  },
  {
    slug: "mdcat-preparation-in-15-days",
    title: "How to prepare for MDCAT in 15 days: what to do and what to skip",
    description: "A 15 day MDCAT plan for the last two weeks: the chapters worth your time, a mock every third day and what to leave alone.",
    answer: "With 15 days, stop reading whole books. Do MCQs from the most tested chapters for ten days, sit a full timed mock every third day, and use the last two days only for review.",
    updated: "2026-12-01",
    facts: [
      { b: "15 days", s: "ten of chapters, five of mocks" },
      { b: "5", s: "full mocks" },
      { b: "200", s: "MCQs a day" },
      { b: "0", s: "new chapters in the last two days" },
    ],
    body: (
      <>
        <h2>What 15 days can do</h2>
        <p>Two weeks will not build a subject, but it can add many marks to one you have already studied. The marks come from practice on the chapters the paper uses most and from getting used to {mdcat.mcqs} MCQs in {mdcat.hours} hours.</p>

        <h2>Days 1 to 10: the chapters that pay</h2>
        <ul>
          <li><b>Biology, five days:</b> {heavy("Biology", 5)}.</li>
          <li><b>Chemistry, three days:</b> {heavy("Chemistry")}.</li>
          <li><b>Physics, two days:</b> {heavy("Physics")}.</li>
        </ul>
        <p>The numbers are questions in the {data.paper.year} paper. For each chapter, do MCQs first and open the book only for what you get wrong.</p>

        <h2>A mock every third day</h2>
        <ol>
          <li>Days 3, 6, 9, 12 and 14: a full mock, timed, in one sitting.</li>
          <li>Mark the questions you guessed. Review those and the wrong ones the same evening.</li>
          <li>Note which subject runs you out of time, and start with it or leave it to the end next time.</li>
        </ol>

        <h2>What to skip</h2>
        <ul>
          <li>New books, new notes and long video lectures.</li>
          <li>Chapters you have never opened, unless they are on the list above.</li>
          <li>Late nights in the last three days.</li>
        </ul>
        <p>Have more time? Use the <a href="/guides/mdcat-preparation-in-one-month">one month plan</a> or the <a href="/guides/how-to-prepare-for-mdcat">full study plan</a>.</p>
      </>
    ),
  },
  {
    slug: "mdcat-preparation-for-repeaters",
    title: "MDCAT preparation for repeaters: how to improve your score",
    description: "A plan for MDCAT repeaters: find where last year's marks were lost, fix the weakest chapters first and use the extra months well.",
    answer: `A repeater improves by fixing what cost marks last time, not by starting the books again. Find your weakest chapters with a mock, practice them first, and sit full mocks from early in the year. An MDCAT result stays valid for ${entry.validYears} years.`,
    updated: "2026-12-01",
    facts: [
      { b: `${entry.validYears} years`, s: "an MDCAT result stays valid" },
      { b: (mdcat.weights.mdcat / mdcat.mcqs).toFixed(2), s: "added to aggregate per mark" },
      { b: "Weakest first", s: "the order of chapters" },
      { b: "1 a week", s: "full mocks in the last months" },
    ],
    body: (
      <>
        <h2>Start from last year&apos;s result</h2>
        <p>Your FSc and matric marks are fixed, so the MDCAT is the only part of your aggregate you can still raise. One more correct answer adds about {(mdcat.weights.mdcat / mdcat.mcqs).toFixed(2)}. Put your marks in the <a href="/mdcat/aggregate-calculator">aggregate calculator</a> and see how many more you need for the colleges you want.</p>

        <h2>Find where the marks went</h2>
        <ol>
          <li>Sit a full timed mock before you open a book.</li>
          <li>Sort the result by chapter. Mark every chapter under 60%.</li>
          <li>Ask of each wrong answer: did I not know it, misread it or run out of time? The fix is different for each.</li>
        </ol>

        <h2>Fix weak chapters first</h2>
        <p>A chapter at 50% gives more marks per hour than a chapter at 85%. Take the weak chapters in order of their weight in the paper: for Biology that is {heavy("Biology")}. Practice until each is above 75% on questions you have not seen.</p>

        <h2>Use the extra months</h2>
        <ul>
          <li>Keep fixed hours every day, as you would in a college.</li>
          <li>Sit a full mock every two weeks from the start, and every week in the last two months.</li>
          <li>Change your sources of MCQs. Questions you remember from last year tell you nothing.</li>
          <li>Watch for a new PMDC syllabus or pattern and adjust the day it is announced. See <a href="/mdcat/2027">MDCAT 2027</a>.</li>
        </ul>
        <blockquote>The second attempt is won on the chapters you avoided in the first.</blockquote>
      </>
    ),
  },
  {
    slug: "best-books-for-mdcat-preparation",
    title: "Best books for MDCAT preparation: what you really need",
    description: "Which books to use for MDCAT preparation: the FSc textbooks first, what a practice book adds, and how many sources are too many.",
    answer: "The best books for the MDCAT are your FSc textbooks for Biology, Chemistry and Physics, because the paper is set from the syllabus they cover. Add one good source of chapter-wise MCQs with explanations and stop there.",
    updated: "2026-12-01",
    facts: [
      { b: "3", s: "textbooks: Biology, Chemistry, Physics" },
      { b: "1", s: "source of MCQs with explanations" },
      { b: `${subjects[0]!.count + subjects[1]!.count}`, s: "MCQs from Biology and Chemistry" },
      { b: "2 times", s: "read each textbook chapter" },
    ],
    body: (
      <>
        <h2>The textbooks come first</h2>
        <p>The MDCAT follows PMDC&apos;s syllabus, and that syllabus is built on FSc Biology, Chemistry and Physics. Many questions turn on one line of the textbook. Read every chapter on the <a href="/mdcat/syllabus">syllabus</a> from your board&apos;s textbook, including the diagrams, tables and boxes.</p>

        <h2>What a practice source adds</h2>
        <ul>
          <li><b>Questions by chapter,</b> so you can practice a chapter the day you read it.</li>
          <li><b>An explanation on every question,</b> so a wrong answer teaches you something.</li>
          <li><b>Timed full papers,</b> so the real test is not your first sitting of {mdcat.mcqs} MCQs.</li>
        </ul>
        <p>Whatever you choose, check that it follows the current syllabus and the current split of {subjects.map((s) => `${s.name} ${s.count}`).join(", ")}.</p>

        <h2>English and Logical Reasoning</h2>
        <p>These are {subjects[3]!.count + subjects[4]!.count} MCQs together. No big book is needed. Practice a few questions of each type every day: see the <a href="/mdcat/english">English</a> and <a href="/mdcat/logical-reasoning">Logical Reasoning</a> chapters.</p>

        <h2>How many books is too many</h2>
        <p>More than one practice source per subject usually means none is finished. Finish one, review your mistakes, and only then add another.</p>
        <blockquote>One source finished and reviewed beats four sources started.</blockquote>

        <h2>Past papers</h2>
        <p>Past papers show how the syllabus is tested. Read the <a href="/mdcat/past-papers">solved past papers</a> after you have covered a subject, not before.</p>
      </>
    ),
  },
  {
    slug: "mdcat-preparation-during-fsc",
    title: "MDCAT preparation during FSc: how to start in 1st year",
    description: "How to start MDCAT preparation during FSc: what to do in 1st year and 2nd year so the board exams and the MDCAT help each other.",
    answer: `Start in 1st year by doing MCQs on each FSc chapter the week your college finishes it. Your FSc result is ${mdcat.weights.hssc}% of your aggregate and the MDCAT is ${mdcat.weights.mdcat}%, so the same study serves both.`,
    updated: "2026-12-01",
    facts: [
      { b: `${mdcat.weights.hssc}%`, s: "of aggregate from FSc" },
      { b: `${mdcat.weights.mdcat}%`, s: "of aggregate from MDCAT" },
      { b: `${entry.hssc}%`, s: "least FSc marks for MBBS" },
      { b: "20", s: "MCQs a day is enough to start" },
    ],
    body: (
      <>
        <h2>Why start during FSc</h2>
        <p>The MDCAT is set from FSc Biology, Chemistry and Physics. A student who has practiced MCQs on every chapter for two years has little left to do after the board exams. A student who starts after them has a few weeks for the whole syllabus.</p>

        <h2>In 1st year</h2>
        <ul>
          <li>After each chapter in college, do 20 to 30 MCQs on it that week.</li>
          <li>Read the explanation of each wrong answer and mark the line in your textbook.</li>
          <li>Do not join a full MDCAT session yet. The board exam matters more this year.</li>
        </ul>

        <h2>In 2nd year</h2>
        <ul>
          <li>Keep the same habit for 2nd year chapters.</li>
          <li>Once a week, do a mixed set from 1st year chapters so they stay fresh.</li>
          <li>Stop MCQ practice three weeks before the board exams and write long answers instead.</li>
        </ul>

        <h2>After the board exams</h2>
        <ol>
          <li>Sit one full mock to see where you stand.</li>
          <li>Fix the weakest chapters first.</li>
          <li>Sit a full timed mock every week until the test.</li>
        </ol>
        <p>Read more about <a href="/fsc-pre-medical">FSc pre-medical</a>, its subjects and marks, and the <a href="/guides/how-to-prepare-for-mdcat">full MDCAT study plan</a>.</p>
      </>
    ),
  },
  {
    slug: "mdcat-ki-tayari-kaise-karein",
    title: "MDCAT ki tayari kaise karein: ghar par preparation ka tareeqa",
    description: "MDCAT ki tayari ka asaan tareeqa Roman Urdu mein: kahan se shuru karein, rozana kitne MCQs, kaun se chapters pehle aur mock test kab.",
    answer: `MDCAT ki tayari ka sab se acha tareeqa yeh hai ke har chapter parh kar usi din us ke MCQs karein, zyada waqt Biology aur Chemistry ko dein, aur aakhri chhe hafton mein har hafte poora timed mock dein. Paper mein ${mdcat.mcqs} MCQs hain aur negative marking nahin hai.`,
    updated: "2026-12-01",
    facts: [
      { b: String(mdcat.mcqs), s: "MCQs, 3 ghante" },
      { b: String(subjects[0]!.count), s: "Biology ke MCQs" },
      { b: `${mdcat.pass.mbbs}%`, s: "MBBS ke liye pass marks" },
      { b: "Nahin", s: "negative marking" },
    ],
    body: (
      <>
        <h2>Pehle paper ko samjhein</h2>
        <p>MDCAT mein {mdcat.mcqs} MCQs hote hain aur waqt {mdcat.hours} ghante: {split}. Biology aur Chemistry mil kar 70% paper hain, is liye aap ka 70% waqt bhi inhi ka haq hai.</p>
        <p>Poora <a href="/mdcat/syllabus">syllabus</a> dekh lein aur chapters ki list bana kar tick karte jayein.</p>

        <h2>Rozana ka tareeqa</h2>
        <ul>
          <li>Aik chapter textbook se parhein, phir usi din us chapter ke MCQs karein.</li>
          <li>College ke dinon mein 40 se 60 MCQs, chutti ke din 100 ya zyada.</li>
          <li>Har ghalat jawab aur har tukke ki explanation zaroor parhein.</li>
          <li>Jo baatein baar baar bhoolti hain unhein aik page par likhein aur har hafte dohrayein.</li>
        </ul>

        <h2>Kaun se chapters pehle</h2>
        <p>{data.paper.year} ke paper mein sab se zyada sawal in chapters se aaye. Biology: {heavy("Biology")}. Chemistry: {heavy("Chemistry")}. Physics: {heavy("Physics")}.</p>
        <p>Syllabus ka har chapter aa sakta hai, is liye sab cover karein, lekin in par zyada practice karein.</p>

        <h2>Kamzor chapters theek karein</h2>
        <p>Jab saare chapters aik baar ho jayein to apna result chapter ke hisaab se dekhein. Jis chapter mein 55% hai wahan mehnat ka faida 85% wale chapter se zyada hai.</p>

        <h2>Aakhri chhe hafte: mock tests</h2>
        <ol>
          <li>Har hafte {mdcat.mcqs} MCQs ka poora mock {mdcat.hours} ghante mein dein.</li>
          <li>Aik sawal par aik minute. Mushkil sawal chhor kar aage barhein aur baad mein wapas aayein.</li>
          <li>Negative marking nahin hai, koi sawal khali na chhorein.</li>
          <li>Mock ke baad utna hi waqt us ki ghaltiyon par lagayein.</li>
        </ol>
        <p>Abhi <a href="/mdcat/mock-test">free mock test</a> dein, ya apna merit <a href="/mdcat/aggregate-calculator">aggregate calculator</a> se nikalein.</p>
      </>
    ),
  },
  {
    slug: "fsc-pre-medical-ke-baad-kya-karein",
    title: "FSc pre medical ke baad kya karein: fields aur degrees",
    description: "FSc pre medical ke baad kaun si fields hain: MBBS aur BDS ke liye MDCAT, aur MDCAT ke baghair Pharm-D, DPT, DVM, nursing aur BS degrees.",
    answer: `FSc pre medical ke baad MBBS aur BDS ke liye MDCAT zaroori hai aur FSc mein kam az kam ${entry.hssc}% marks chahiye. MDCAT ke baghair Pharm-D, DPT, DVM, nursing, allied health sciences aur BS degrees mein dakhla mil sakta hai.`,
    updated: "2026-12-01",
    facts: [
      { b: "2", s: "degrees ke liye MDCAT: MBBS, BDS" },
      { b: `${entry.hssc}%`, s: "FSc mein kam az kam" },
      { b: `${mdcat.weights.hssc}%`, s: "aggregate mein FSc ka hissa" },
      { b: "8+", s: "fields MDCAT ke baghair" },
    ],
    body: (
      <>
        <h2>MDCAT ke saath: MBBS aur BDS</h2>
        <p>Doctor ya dentist banne ke liye MDCAT dena hota hai. MBBS paanch saal ka hai aur BDS chaar saal ka. Dakhla aggregate par hota hai: MDCAT {mdcat.weights.mdcat}%, FSc {mdcat.weights.hssc}% aur matric {mdcat.weights.ssc}%.</p>
        <p>MDCAT mein MBBS ke liye {mdcat.pass.mbbs}% aur BDS ke liye {mdcat.pass.bds}% pass marks hain. <a href="/mdcat">MDCAT ke baare mein sab kuch</a>.</p>

        <h2>MDCAT ke baghair fields</h2>
        <ul>
          <li><b>Pharm-D:</b> paanch saal, pharmacist.</li>
          <li><b>DPT:</b> Doctor of Physical Therapy, paanch saal.</li>
          <li><b>DVM:</b> janwaron ke doctor, paanch saal.</li>
          <li><b>BS Nursing</b> aur <b>allied health sciences</b> (lab technology, radiology, operation theatre).</li>
          <li><b>BS degrees:</b> biotechnology, microbiology, biochemistry, nutrition, psychology, zoology, botany.</li>
        </ul>
        <p>In sab mein har university apna merit ya test rakhti hai, is liye us ka admission notice zaroor dekhein.</p>

        <h2>Faisla kaise karein</h2>
        <ol>
          <li>Apna aggregate <a href="/mdcat/aggregate-calculator">calculator</a> se nikalein aur pichle saal ke closing merit se milayein.</li>
          <li>Government aur private college ki fees ka farq dekhein: <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a>.</li>
          <li>Agar merit thora kam hai to MDCAT dobara dena bhi aik raasta hai. Result {entry.validYears} saal tak valid rehta hai.</li>
        </ol>
        <p>Mazeed: <a href="/fsc-pre-medical">FSc pre-medical ke subjects aur marks</a> aur <a href="/guides/medical-colleges-in-pakistan">medical colleges ki list</a>.</p>
      </>
    ),
  },
  {
    slug: "mdcat-aggregate-kaise-nikalein",
    title: "MDCAT aggregate kaise nikalein: formula aur misal",
    description: `MDCAT aggregate ka formula Roman Urdu mein: MDCAT ${mdcat.weights.mdcat}%, FSc ${mdcat.weights.hssc}% aur matric ${mdcat.weights.ssc}%, aik misal ke saath, aur government college ka closing merit.`,
    answer: `Aggregate = (MDCAT marks ÷ ${mdcat.mcqs} × ${mdcat.weights.mdcat}) + (FSc marks ÷ FSc total × ${mdcat.weights.hssc}) + (matric marks ÷ matric total × ${mdcat.weights.ssc}). Misal: MDCAT 162, FSc 1,080 aur matric 1,100 (dono 1,200 mein se) ka aggregate ${egAgg.toFixed(2)}% banta hai.`,
    updated: "2026-12-05",
    facts: [
      { b: `${mdcat.weights.mdcat}%`, s: "MDCAT ka hissa" },
      { b: `${mdcat.weights.hssc}%`, s: "FSc ka hissa" },
      { b: `${mdcat.weights.ssc}%`, s: "matric ka hissa" },
      { b: `${lowest.toFixed(2)}%`, s: `Punjab ka sab se kam closing merit ${merit.listed.now.slice(-4)}` },
    ],
    body: (
      <>
        <h2>Formula</h2>
        <p>Har result ko us ke total se divide karein, us ke weight se multiply karein, aur teenon ko jama kar dein:</p>
        <ul>
          <li><b>MDCAT:</b> marks ÷ {mdcat.mcqs} × {mdcat.weights.mdcat}</li>
          <li><b>FSc:</b> marks ÷ total × {mdcat.weights.hssc}</li>
          <li><b>Matric:</b> marks ÷ total × {mdcat.weights.ssc}</li>
        </ul>
        <p>Yeh weights PMDC ke 2026-27 ke admission rules ke mutabiq hain, aur government aur private dono colleges par lagte hain.</p>

        <h2>Aik misal</h2>
        <ol>
          <li>MDCAT 162 / {mdcat.mcqs}: 162 ÷ {mdcat.mcqs} × {mdcat.weights.mdcat} = {egParts[0]!.toFixed(2)}</li>
          <li>FSc 1,080 / 1,200: 1,080 ÷ 1,200 × {mdcat.weights.hssc} = {egParts[1]!.toFixed(2)}</li>
          <li>Matric 1,100 / 1,200: 1,100 ÷ 1,200 × {mdcat.weights.ssc} = {egParts[2]!.toFixed(2)}</li>
        </ol>
        <p>Jama karein to aggregate <b>{egAgg.toFixed(2)}%</b> banta hai. Apne marks se seedha hisaab <a href="/mdcat/aggregate-calculator">aggregate calculator</a> par karein.</p>

        <h2>MDCAT ka har sawal kitna qeemti hai</h2>
        <p>MDCAT ka aik sahi jawab aggregate mein taqreeban {(mdcat.weights.mdcat / mdcat.mcqs).toFixed(2)} ka izafa karta hai. FSc ke marks ab badal nahin sakte, is liye merit barhane ka asal raasta MDCAT ke marks hain.</p>

        <h2>Kitna aggregate kaafi hai</h2>
        <p>UHS ki {merit.listed.now} ki pehli list mein Punjab ke government colleges mein MBBS open merit {lowest.toFixed(2)}% se {highest.toFixed(2)}% par band hua. Private colleges ka merit kam hota hai. Har college ka closing merit <a href="/mdcat/aggregate-calculator#closing-merit">calculator ke page</a> par dekhein.</p>
        <p>KPK aur NUMS ke liye: <a href="/mdcat/aggregate-calculator/kmu">KMU calculator</a> aur <a href="/mdcat/aggregate-calculator/nums">NUMS calculator</a>.</p>
      </>
    ),
  },
  {
    slug: "mdcat-mein-kitne-marks-chahiye",
    title: "MDCAT mein kitne marks chahiye: pass marks aur MBBS ka merit",
    description: `MDCAT mein MBBS ke liye ${passMarks} aur BDS ke liye ${bdsMarks} marks pass hain. Government college ke liye kitne marks chahiye, Roman Urdu mein hisaab ke saath.`,
    answer: `MDCAT pass karne ke liye MBBS mein ${mdcat.pass.mbbs}% (${passMarks} / ${mdcat.mcqs}) aur BDS mein ${mdcat.pass.bds}% (${bdsMarks} / ${mdcat.mcqs}) chahiye. Lekin government college ke liye pass hona kaafi nahin: agar FSc aur matric mein 90% hon to Punjab ke sab se kam closing merit tak pohanchne ke liye MDCAT mein taqreeban ${needAt90} marks chahiye.`,
    updated: "2026-12-05",
    facts: [
      { b: String(passMarks), s: "MBBS ke pass marks" },
      { b: String(bdsMarks), s: "BDS ke pass marks" },
      { b: String(needAt90), s: "government college ke liye (FSc, matric 90%)" },
      { b: "Nahin", s: "negative marking" },
    ],
    body: (
      <>
        <h2>Pass marks</h2>
        <p>PMDC ke rules ke mutabiq MBBS ke liye MDCAT mein kam az kam {mdcat.pass.mbbs}% aur BDS ke liye {mdcat.pass.bds}% chahiye. {mdcat.mcqs} marks ke paper mein yeh {passMarks} aur {bdsMarks} marks bante hain. Pass hone se aap sirf eligible hote hain; seat aggregate par milti hai.</p>

        <h2>Government college ke liye kitne marks</h2>
        <p>UHS ki {merit.listed.now} ki pehli list mein Punjab ke government colleges mein MBBS open merit {lowest.toFixed(2)}% se {highest.toFixed(2)}% par band hua. FSc aur matric ke marks ke hisaab se MDCAT mein itne marks chahiye:</p>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th>FSc aur matric</th><th>Sab se kam merit ({lowest.toFixed(2)}%)</th><th>Sab se ooncha merit ({highest.toFixed(2)}%)</th></tr></thead>
          <tbody>{[85, 90, 95].map((p) => <tr key={p}><td>{p}%</td><td>{reach(needFor(lowest, p))}</td><td>{reach(needFor(highest, p))}</td></tr>)}</tbody>
        </table></div>
        <p>Har saal merit badalta hai, is liye yeh andaza hai, guarantee nahin. Apne asal marks <a href="/mdcat/aggregate-calculator">aggregate calculator</a> mein daal kar dekhein.</p>

        <h2>Private college aur BDS</h2>
        <p>Private colleges aur BDS ka merit government MBBS se kam hota hai, lekin fees zyada hain. Fees ka farq <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a> mein dekhein.</p>

        <h2>Marks kaise barhayein</h2>
        <ul>
          <li>Negative marking nahin hai, koi sawal khali na chhorein.</li>
          <li>Biology {subjects[0]!.count} MCQs ka hai, sab se zyada waqt usay dein.</li>
          <li>Har hafte poora timed <a href="/mdcat/mock-test">mock test</a> dein aur ghaltiyon ko chapter ke hisaab se theek karein.</li>
        </ul>
        <p>Tayari ka poora tareeqa: <a href="/guides/mdcat-ki-tayari-kaise-karein">MDCAT ki tayari kaise karein</a>. Paper ka pattern: <a href="/mdcat/paper-pattern">MDCAT paper pattern</a>.</p>
      </>
    ),
  },
  {
    slug: "mbbs-ki-fees-kitni-hai",
    title: "MBBS ki fees kitni hai: government aur private college",
    description: "MBBS ki fees Roman Urdu mein: Punjab ke government college mein taqreeban Rs 18,000 saal, private college mein PMDC ki had Rs 1.89 million saal tak.",
    answer: "Punjab ke government medical college mein MBBS ki fees taqreeban Rs 18,000 saal hai. Private college mein PMDC ne tuition fees ki had Rs 1.8 million saal rakhi hai, jo 2025-26 mein 5% izafe ke baad Rs 1.89 million hai.",
    updated: "2026-12-06",
    facts: [
      { b: "Rs 18,000", s: "saal, government (Punjab)" },
      { b: "Rs 1.89m", s: "private ki had, 2025-26" },
      { b: "Rs 2.5m", s: "PMDC ki ijazat se zyada se zyada" },
      { b: "5 saal", s: "MBBS, BDS 4 saal" },
    ],
    body: (
      <>
        <h2>Government medical college</h2>
        <p>Punjab ke government medical college ki saalana fees taqreeban Rs 18,000 hai. Hostel aur mess ka kharcha alag hai. Doosre subon ki fees apni apni hai.</p>
        <p>Isi liye government seats sab se pehle bharti hain aur un ka merit sab se ooncha hota hai. UHS ki {merit.listed.now} ki pehli list mein yeh {lowest.toFixed(2)}% se {highest.toFixed(2)}% par band hua.</p>

        <h2>Private medical college</h2>
        <p>PMDC ne private colleges ki tuition fees ki had Rs 1.8 million saal rakhi hai. 2025-26 ke liye 5% izafe ke baad yeh Rs 1.89 million hai. PMDC ki ijazat se koi college zyada se zyada Rs 2.5 million tak le sakta hai.</p>
        <p>Is had mein hostel, transport aur kitabein shamil nahin. Dakhle se pehle college se poori fees ka likha hua hisaab zaroor lein.</p>

        <h2>Paanch saal ka kharcha</h2>
        <ul>
          <li><b>Government:</b> tuition taqreeban Rs 90,000 (paanch saal), hostel aur kitabein alag.</li>
          <li><b>Private:</b> sirf tuition Rs 9 million ya us se zyada (paanch saal, Rs 1.8 million se 1.89 million saal ke hisaab se).</li>
        </ul>
        <p>Tafseel English mein: <a href="/guides/mbbs-fee-in-pakistan">MBBS fee in Pakistan</a>. Colleges ki list aur merit: <a href="/guides/medical-colleges-in-pakistan">medical colleges in Pakistan</a>. Government seat ke liye MDCAT mein kitne marks chahiye: <a href="/guides/mdcat-mein-kitne-marks-chahiye">yahan dekhein</a>.</p>
      </>
    ),
  },
  {
    slug: "careers-after-fsc-pre-medical",
    title: "Careers after FSc pre-medical: MBBS, BDS and fields without MDCAT",
    description: `What to do after FSc pre-medical: MBBS and BDS through the MDCAT, and degrees that need no MDCAT, such as Pharm-D, DPT, DVM, nursing, allied health and BS sciences.`,
    answer: `MBBS and BDS need the MDCAT and at least ${entry.hssc}% in FSc pre-medical. Without the MDCAT you can study Pharm-D, DPT, DVM, BS Nursing, allied health sciences or a BS in a life science, each on that university's own merit or test.`,
    updated: "2026-12-07",
    facts: [
      { b: "2", s: "degrees that need the MDCAT" },
      { b: `${entry.hssc}%`, s: "least FSc for MBBS and BDS" },
      { b: "5 years", s: "MBBS, Pharm-D, DPT, DVM" },
      { b: "4 years", s: "BDS, nursing, BS degrees" },
    ],
    steps: [
      { t: "Know your aggregate", s: "Then compare with last year", to: 1 },
      { t: "Pick a second field", s: "Apply in parallel", to: 2 },
      { t: "Decide on a repeat", s: "Your result lasts three years", to: 4 },
    ],
    body: (
      <>
        <h2>MBBS and BDS: the MDCAT route</h2>
        <p>To become a doctor (MBBS, five years) or a dentist (BDS, four years) you sit the MDCAT and pass it with at least {mdcat.pass.mbbs}% for MBBS or {mdcat.pass.bds}% for BDS. Seats then go by aggregate: MDCAT {mdcat.weights.mdcat}%, FSc {mdcat.weights.hssc}% and matric {mdcat.weights.ssc}%.</p>
        <p>Work out yours with the <a href="/mdcat/aggregate-calculator">aggregate calculator</a> and compare it with the <a href="/mdcat/merit-list">closing merit of each college</a>.</p>

        <h2>Degrees without the MDCAT</h2>
        <ul>
          <li><b>Pharm-D (five years):</b> pharmacist, in hospitals, the drug industry or a pharmacy.</li>
          <li><b>DPT, Doctor of Physical Therapy (five years):</b> rehabilitation after injury, stroke and surgery.</li>
          <li><b>DVM, Doctor of Veterinary Medicine (five years):</b> animal health, livestock and food safety.</li>
          <li><b>BS Nursing (four years):</b> in steady demand at home and abroad.</li>
          <li><b>Allied health sciences (four years):</b> medical lab technology, radiology and imaging, operation theatre, anaesthesia, optometry, dental technology.</li>
          <li><b>BS sciences (four years):</b> biotechnology, microbiology, biochemistry, human nutrition, psychology, zoology, botany.</li>
        </ul>
        <p>Each university sets its own merit or entry test for these, so read its admission notice. Many open before MBBS lists are final, so apply in parallel rather than waiting.</p>

        <h2>Choosing between them</h2>
        <ol>
          <li><b>Interest first:</b> five years of a field you dislike is a long time, however good the merit looks.</li>
          <li><b>Cost:</b> a government seat is far cheaper than a private one. See the <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a>.</li>
          <li><b>Where it leads:</b> MBBS and BDS lead to house job and specialisation; Pharm-D and DPT to licensed practice; BS degrees often to an MPhil.</li>
        </ol>

        <h2>Should you repeat the MDCAT?</h2>
        <p>An MDCAT result stays valid for {entry.validYears} years, so a better score next year can lift your aggregate. Repeat if you were close to a college&apos;s closing merit and can study full time. Read the <a href="/guides/mdcat-preparation-for-repeaters">plan for repeaters</a>.</p>
        <p>In Roman Urdu: <a href="/guides/fsc-pre-medical-ke-baad-kya-karein">FSc pre medical ke baad kya karein</a>.</p>
      </>
    ),
  },
  {
    slug: "mdcat-eligibility-criteria",
    title: `MDCAT eligibility criteria ${site.season}: FSc marks, domicile and O level`,
    description: `Who can sit the MDCAT: at least ${entry.hssc}% in FSc pre-medical or equivalent, the province rule for domicile, O and A level equivalence, and the result's ${entry.validYears} year validity.`,
    answer: `You need at least ${entry.hssc}% in FSc pre-medical or an equivalent such as A level with an IBCC certificate. You sit the test in the province of your domicile, and the result stays valid for ${entry.validYears} years.`,
    updated: "2026-12-07",
    facts: [
      { b: `${entry.hssc}%`, s: "least FSc pre-medical" },
      { b: `${entry.validYears} years`, s: "a result stays valid" },
      { b: `${mdcat.pass.mbbs}%`, s: "to pass for MBBS" },
      { b: "None", s: "negative marking" },
    ],
    body: (
      <>
        <h2>FSc marks</h2>
        <p>PMDC raised the least FSc pre-medical mark from 60% to {entry.hssc}% in June 2025. An equivalent qualification counts the same.</p>
        <p>Find your percentage with the <a href="/fsc-percentage-calculator">FSc percentage calculator</a>.</p>

        <h2>O and A level students</h2>
        <p>You need an IBCC equivalence certificate showing at least {entry.hssc}% for FSc pre-medical. A level must include Biology, Chemistry and Physics. Check where you stand with the <a href="/ibcc-equivalence-calculator">IBCC equivalence calculator</a>.</p>

        <h2>Domicile and province</h2>
        <p>Since 2025 the MDCAT is held by a university in each province, and you sit it in the province of your domicile and education. Each province&apos;s admitting university then fills its colleges: see <a href="/mdcat/punjab">Punjab</a>, <a href="/mdcat/kpk">KPK</a>, <a href="/mdcat/sindh">Sindh</a> and <a href="/mdcat/balochistan">Balochistan</a>.</p>

        <h2>After the test</h2>
        <ul>
          <li><b>Passing marks:</b> {mdcat.pass.mbbs}% for MBBS ({Math.ceil(mdcat.mcqs * mdcat.pass.mbbs / 100)} of {mdcat.mcqs}) and {mdcat.pass.bds}% for BDS ({Math.ceil(mdcat.mcqs * mdcat.pass.bds / 100)}).</li>
          <li><b>Validity:</b> a result counts for {entry.validYears} years, so you can use your best recent score.</li>
          <li><b>NUMS and AKU</b> run their own tests: see <a href="/guides/mdcat-vs-nums-vs-aku">how the three differ</a>.</li>
        </ul>
        <p>More on the paper itself: <a href="/mdcat/paper-pattern">MDCAT paper pattern</a> and <a href="/guides/mdcat-passing-marks">passing marks</a>.</p>
      </>
    ),
  },
  {
    slug: "mdcat-passing-marks",
    title: "MDCAT passing marks: MBBS, BDS and negative marking",
    description: `MDCAT passing marks are ${mdcat.pass.mbbs}% for MBBS and ${mdcat.pass.bds}% for BDS, which is ${Math.ceil(mdcat.mcqs * mdcat.pass.mbbs / 100)} and ${Math.ceil(mdcat.mcqs * mdcat.pass.bds / 100)} out of ${mdcat.mcqs}. No negative marking. What passing means for a government seat.`,
    answer: `You pass the MDCAT with ${mdcat.pass.mbbs}% for MBBS (${Math.ceil(mdcat.mcqs * mdcat.pass.mbbs / 100)} of ${mdcat.mcqs}) and ${mdcat.pass.bds}% for BDS (${Math.ceil(mdcat.mcqs * mdcat.pass.bds / 100)}). There is no negative marking. Passing only makes you eligible; a government seat needs a far higher aggregate.`,
    updated: "2026-12-07",
    facts: [
      { b: String(Math.ceil(mdcat.mcqs * mdcat.pass.mbbs / 100)), s: `of ${mdcat.mcqs} to pass for MBBS` },
      { b: String(Math.ceil(mdcat.mcqs * mdcat.pass.bds / 100)), s: `of ${mdcat.mcqs} to pass for BDS` },
      { b: "None", s: "negative marking" },
      { b: `${merit.colleges.at(-1)![2].toFixed(1)}%`, s: "lowest Punjab public closing merit" },
    ],
    body: (
      <>
        <h2>Passing is not the same as a seat</h2>
        <p>PMDC sets the pass line: {mdcat.pass.mbbs}% for MBBS and {mdcat.pass.bds}% for BDS. In April 2026 PMDC allowed a one-time cut of up to 3% only to fill seats left empty in 2025-26; that ended with that session.</p>
        <p>Passing lets you apply. Seats go by aggregate, and in the UHS first list of {merit.listed.now} the last Punjab public MBBS seat on open merit went at {merit.colleges.at(-1)![2].toFixed(2)}%. See <a href="/guides/mdcat-mein-kitne-marks-chahiye">how many marks you need for a government seat</a>.</p>

        <h2>No negative marking</h2>
        <p>A wrong answer costs nothing, so never leave a question blank. If you are unsure, cut the options you know are wrong and pick from the rest.</p>

        <h2>Check your own numbers</h2>
        <ul>
          <li><a href="/mdcat/marks-needed">MDCAT marks needed calculator</a>: the score that reaches a college.</li>
          <li><a href="/mdcat/percentage-calculator">MDCAT percentage calculator</a>: your score as a percentage.</li>
          <li><a href="/mdcat/aggregate-calculator">Aggregate calculator</a>: your merit for every university.</li>
        </ul>
      </>
    ),
  },
  {
    slug: "top-medical-colleges-in-pakistan",
    title: "Top Medical Colleges in Pakistan 2026: Ranked by Merit",
    description: `The top government medical colleges in Pakistan ranked by 2026 closing merit: all ${merit.colleges.length} in Punjab and ${meritKmu.colleges.length} in Khyber Pakhtunkhwa, the top 10 in each, and how private colleges compare.`,
    answer: `By 2026 closing merit, the top medical college in Pakistan is ${topAll[0]!.name}, ${topAll[0]!.city}, which closed at ${topAll[0]!.merit.toFixed(2)}%. In Punjab the top three are ${merit.colleges.slice(0, 3).map((c) => c[0]).join(", ")}.`,
    updated: "2026-12-10",
    facts: [
      { b: `${topAll[0]!.merit.toFixed(2)}%`, s: "highest closing merit, 2026" },
      { b: `${lowest.toFixed(2)}%`, s: "last Punjab public seat" },
      { b: String(merit.colleges.length + meritKmu.colleges.length), s: "colleges ranked" },
      { b: String(privateCount), s: "private colleges, ranked by their own lists" },
    ],
    body: (
      <>
        <h2>Top 10 government medical colleges in Pakistan</h2>
        <p>Ranked by the closing merit for MBBS on open merit: the aggregate of the last student admitted. Punjab is the UHS first list of {merit.listed.now}; Khyber Pakhtunkhwa is KMU {meritKmu.now.round} of {meritKmu.now.session} ({meritKmu.now.date}).</p>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th>Rank</th><th>College</th><th>Province</th><th>Closing merit</th></tr></thead>
          <tbody>
            {topAll.slice(0, 10).map((c, i) => <tr key={c.name}><td>{i + 1}</td><td>{collegeHref(c.name) ? <a href={collegeHref(c.name)}>{c.name}</a> : c.name}, {c.city}</td><td>{c.province}</td><td>{c.merit.toFixed(2)}%</td></tr>)}
          </tbody>
        </table></div>
        <p>The two provinces sit different papers, so a point in Punjab and a point in Khyber Pakhtunkhwa are not exactly the same. You can only apply in the province of your domicile, so compare colleges within it.</p>

        <h2>Top 10 medical colleges in Punjab</h2>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th>Rank</th><th>College</th><th>City</th><th>2026</th><th>2025</th></tr></thead>
          <tbody>
            {merit.colleges.slice(0, 10).map(([name, city, now, before], i) => <tr key={name}><td>{i + 1}</td><td>{collegeHref(name) ? <a href={collegeHref(name)}>{name}</a> : name}</td><td>{city}</td><td>{now.toFixed(2)}%</td><td>{before === null ? "New" : `${before.toFixed(2)}%`}</td></tr>)}
          </tbody>
        </table></div>
        <p>All {merit.colleges.length} Punjab public colleges are on the <a href="/mdcat/merit-list/uhs">UHS merit list page</a>.</p>

        <h2>Top medical colleges in Khyber Pakhtunkhwa</h2>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th>Rank</th><th>College</th><th>City</th><th>Closing merit</th></tr></thead>
          <tbody>
            {meritKmu.colleges.map(([name, city, now], i) => <tr key={name}><td>{i + 1}</td><td>{collegeHref(name) ? <a href={collegeHref(name)}>{name}</a> : name}</td><td>{city}</td><td>{now.toFixed(2)}%</td></tr>)}
          </tbody>
        </table></div>
        <p>BDS and last year&apos;s figures are on the <a href="/mdcat/merit-list/kmu">KMU merit list page</a>.</p>

        <h2>Sindh, Balochistan and the NUMS colleges</h2>
        <p>Sindh&apos;s medical universities and BUMHS in Balochistan publish merit lists by candidate, not a closing merit for each college, so they cannot be ranked the same way. The army and CMH colleges admit through NUMS on its own test: see <a href="/nums-mdcat/colleges">NUMS colleges</a>.</p>

        <h2>Private medical colleges</h2>
        <p>There is no single ranking of private colleges. Each one publishes its own merit list after the public lists close, and their merit runs lower than government seats. Pakistan has {privateCount} private colleges with {privateSeats.toLocaleString("en-GB")} MBBS seats a year; they are listed by city in the <a href="/guides/medical-colleges-in-pakistan">full list of medical colleges</a>. Fees are in the <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a>.</p>

        <h2>What a ranking by merit tells you</h2>
        <ul>
          <li><b>It measures demand.</b> Older colleges in big cities fill first because students list them first.</li>
          <li><b>The gaps are small.</b> The 10th college in Punjab closed {(highest - merit.colleges[9]![2]).toFixed(2)} points below the 1st. One more correct MDCAT answer adds about {(mdcat.weights.mdcat / mdcat.mcqs).toFixed(2)} to your aggregate.</li>
          <li><b>It moves every year.</b> See the <a href="/guides/mdcat-expected-merit-2027">expected merit for 2027</a> and work out your own with the <a href="/mdcat/aggregate-calculator">aggregate calculator</a>.</li>
        </ul>
      </>
    ),
  },
  {
    slug: "mdcat-expected-merit-2027",
    title: `MDCAT Expected Merit ${site.season}: UHS and KMU Closing Merit`,
    description: `What MDCAT ${site.season} merit is likely to be, from the last two years of UHS and KMU closing merit: the range for a government seat and the MDCAT marks it takes.`,
    answer: `If ${site.season} follows the last two years, a public MBBS seat in Punjab will close between about ${Math.min(lowest, lowestBefore).toFixed(1)}% and ${Math.max(highest, highestBefore).toFixed(1)}%. This is an estimate from past lists; UHS and KMU publish the real figures with each list.`,
    updated: "2026-12-10",
    facts: [
      { b: `${highest.toFixed(2)}%`, s: `top Punjab college, 2026` },
      { b: `${lowest.toFixed(2)}%`, s: "last Punjab seat, 2026" },
      { b: `${closedLower} of ${compared}`, s: "Punjab colleges lower than 2025" },
      { b: String(needAt90), s: `MDCAT marks for ${lowest.toFixed(1)}% at 90% FSc and matric` },
    ],
    body: (
      <>
        <h2>The expected range for {site.season}</h2>
        <p>Closing merit has stayed within about a point of the year before at every Punjab college. On that pattern, the last open merit seat in Punjab should close near {lowest.toFixed(1)}% and the top college near {highest.toFixed(1)}% in {site.season}. The paper&apos;s difficulty moves every college up or down together, so a harder paper means lower merit everywhere.</p>
        <blockquote>This is an estimate, not a forecast anyone can promise. Plan to beat last year&apos;s figure by a point, not to match it.</blockquote>

        <h2>Punjab: 2025 and 2026 side by side</h2>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th>College</th><th>2025</th><th>2026</th><th>Change</th></tr></thead>
          <tbody>
            {merit.colleges.map(([name, , now, before]) => <tr key={name}><td>{name}</td><td>{before === null ? "Not listed" : `${before.toFixed(2)}%`}</td><td>{now.toFixed(2)}%</td><td>{before === null ? "" : `${now - before >= 0 ? "+" : ""}${(now - before).toFixed(2)}`}</td></tr>)}
          </tbody>
        </table></div>
        <p>First lists of {merit.listed.before} and {merit.listed.now}. Later lists close a little lower: the second 2026 list went down to {merit.lists[1]!.lowest!.toFixed(2)}%.</p>

        <h2>Khyber Pakhtunkhwa</h2>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th>College</th><th>{meritKmu.session}</th><th>{meritKmu.now.session}</th></tr></thead>
          <tbody>
            {meritKmu.colleges.map(([name, , now, before]) => <tr key={name}><td>{name}</td><td>{before === null ? "Not checked" : `${before.toFixed(2)}%`}</td><td>{now.toFixed(2)}%</td></tr>)}
          </tbody>
        </table></div>
        <p>{meritKmu.session}: final round. {meritKmu.now.session}: {meritKmu.now.round}, which closes higher than the final round. KMU merit rose at every college where both years are known.</p>

        <h2>The MDCAT marks that reach it</h2>
        <p>With 90% in both FSc and matric, reaching {lowest.toFixed(2)}% takes {needAt90} out of {mdcat.mcqs} in the MDCAT. Put in your own marks with the <a href="/mdcat/marks-needed">marks needed calculator</a>, and see where you would stand with the <a href="/mdcat/aggregate-calculator">aggregate calculator</a>.</p>

        <h2>When the real figures come</h2>
        <p>The MDCAT result comes a few days after the test, and UHS&apos;s first selection list follows about two months later (18 November in 2026). This page will show the {site.season} figures the day UHS and KMU publish them.</p>
      </>
    ),
  },
  {
    slug: "how-to-register-for-mdcat",
    title: `How to Register for MDCAT ${site.season}: Steps, Fee and Dates`,
    description: `How MDCAT registration works on PMDC's portal: the steps, the fee (Rs 9,000 in 2026, Rs 13,000 late), choosing your test city, and when ${site.season} registration is expected.`,
    answer: `You register online on PMDC's MDCAT portal, linked from pmdc.pk. In 2026 registration ran from 22 June to 8 July for Rs 9,000, and to 13 July with a late fee of Rs 13,000. PMDC has not announced the ${site.season} dates yet.`,
    updated: "2026-12-10",
    facts: [
      { b: "Rs 9,000", s: "fee in 2026" },
      { b: "Rs 13,000", s: "late fee in 2026" },
      { b: "22 days", s: "to register in 2026, late fee included" },
      { b: "1 city", s: "chosen once, cannot change" },
    ],
    steps: [
      { t: "Get ready early", s: "CNIC or B-form, photo, results", to: 2 },
      { t: "Register on the portal", s: "One account, one city", to: 3 },
      { t: "Pay before the deadline", s: "Late fee after it", to: 4 },
    ],
    body: (
      <>
        <h2>MDCAT {site.season} registration: what is known</h2>
        <p>{next.status} {next.talk} If the test moves next to the FSc exams, registration will open earlier than the June window of 2026. Check <a href="/mdcat/2027">MDCAT {site.season}</a> for the dates the day PMDC issues them.</p>

        <h2>What to have ready</h2>
        <ul>
          <li>Your CNIC, or B-form if you do not have a CNIC yet.</li>
          <li>A recent passport-size photo with a plain background, as a picture file.</li>
          <li>Your matric marks, and your FSc marks or roll number if the result is not out.</li>
          <li>Your domicile: you sit the paper of your own province or region.</li>
          <li>A working mobile number and email address that you check every day.</li>
        </ul>
        <p>PMDC&apos;s notice lists the exact documents each year, so read it before you start.</p>

        <h2>How to register, step by step</h2>
        <ol>
          <li>Open PMDC&apos;s MDCAT registration portal from <a href="https://pmdc.pk" rel="noopener">pmdc.pk</a> and make an account with your own CNIC or B-form number.</li>
          <li>Fill in your personal details, education and domicile exactly as on your documents. PMDC does not accept incomplete applications.</li>
          <li>Choose one test city. In 2026 a student could only sit in the province or region of domicile, Sindh-domiciled students could also choose Islamabad, and the city could not be changed later.</li>
          <li>Pay the fee by the method the portal gives, keep the receipt, and check that the portal shows the payment.</li>
          <li>Download your roll number slip when it is issued before the test, and check your name, photo and centre.</li>
        </ol>

        <h2>Fee and dates in 2026</h2>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th></th><th>Centres in Pakistan</th><th>Riyadh</th></tr></thead>
          <tbody>
            <tr><td>Registration, 22 June to 8 July</td><td>Rs 9,000</td><td>Rs 45,000</td></tr>
            <tr><td>Late, to 13 July</td><td>Rs 13,000</td><td>Rs 55,000</td></tr>
          </tbody>
        </table></div>
        <p>The fee is not refundable. The test was first set for 16 August and held on {mdcat.held2026}. Each province&apos;s paper was set by its admitting university: UHS in Punjab, KMU in Khyber Pakhtunkhwa, Sukkur IBA in Sindh, BUMHS in Balochistan and SZABMU for Islamabad, AJK and Gilgit-Baltistan.</p>

        <h2>NUMS and AKU register separately</h2>
        <p>NUMS runs its own test and portal: in 2026 its registration opened on 18 May and its test was on 23 August. AKU has its own application too. If you want all three, keep each deadline. See <a href="/nums-mdcat">NUMS MDCAT</a> and the <a href="/guides/mdcat-vs-nums-vs-aku">three tests compared</a>.</p>

        <h2>After you register</h2>
        <p>Registration is the easy part. Use the weeks before the test for timed papers: the <a href="/mdcat/full-mock-test">free full-length mock</a>, the <a href="/mdcat/past-papers">past papers with answers</a> and the <a href="/guides/mdcat-eligibility-criteria">eligibility rules</a>.</p>
      </>
    ),
  },
  {
    slug: "mdcat-and-fsc-together",
    title: `MDCAT ${site.season} with FSc: How to Prepare for Both`,
    description: `A plan to prepare for MDCAT ${site.season} and the FSc exams together, in case the test moves next to the board exams: what to study each month and how to split your day.`,
    answer: `Prepare for both from one study plan: read each FSc chapter, then do MCQs on it the same day. Finish Biology and Chemistry by March, switch to board-style writing before the FSc exams, and keep 30 MCQs a day so you can sit the MDCAT soon after.`,
    updated: "2026-12-10",
    facts: [
      { b: `${mdcat.weights.hssc}% + ${mdcat.weights.mdcat}%`, s: "FSc and MDCAT in your aggregate" },
      { b: "70%", s: "of the paper is Biology and Chemistry" },
      { b: "30", s: "MCQs a day through the board exams" },
      { b: "Not set", s: `MDCAT ${site.season} date` },
    ],
    steps: [
      { t: "Dec to Feb", s: "Biology and Chemistry with MCQs", to: 2 },
      { t: "Mar to boards", s: "Physics, then board writing", to: 3 },
      { t: "After the boards", s: "Full mocks only", to: 4 },
    ],
    question: "BIO-0999",
    body: (
      <>
        <h2>Why plan for both now</h2>
        <p>{next.talk} If that happens, there will be no summer between the board exams and the MDCAT, so the MDCAT has to be ready before the boards. If it does not, the same plan leaves you ahead. Your FSc marks are {mdcat.weights.hssc}% of your aggregate and the MDCAT {mdcat.weights.mdcat}%, so neither can be traded for the other.</p>

        <h2>December to February: Biology and Chemistry</h2>
        <ul>
          <li>Read the FSc chapter, then do 30 to 40 MCQs on it the same day. The MDCAT is set from the same books.</li>
          <li>Start with the chapters the paper tests most. In the {data.paper.year} UHS paper: Biology {heavy("Biology", 3)}; Chemistry {heavy("Chemistry", 3)}.</li>
          <li>Keep one page of facts you forget, for both exams.</li>
        </ul>

        <h2>March to the board exams: Physics, then writing</h2>
        <ul>
          <li>Physics chapters with MCQs, in March. Its numericals serve both exams.</li>
          <li>From three weeks before the boards, write long answers and past board papers. Keep 30 MCQs a day so recall stays fast.</li>
          <li>English and Logical Reasoning need 15 minutes a day, not a separate month.</li>
        </ul>

        <h2>After the board exams: timed papers only</h2>
        <ol>
          <li>Sit a full <a href="/mdcat/full-mock-test">{mdcat.mcqs}-MCQ mock</a> the day after your last board paper.</li>
          <li>Fix the two weakest chapters it shows, then sit another.</li>
          <li>Work through <a href="/mdcat/past-papers">past papers</a> in timed mode until the test.</li>
        </ol>

        <h2>A day during FSc classes</h2>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th>Time</th><th>What</th></tr></thead>
          <tbody>
            <tr><td>After college, 1 hour</td><td>Today&apos;s FSc chapter from the textbook</td></tr>
            <tr><td>Evening, 1 hour</td><td>MCQs on that chapter, then the explanations of every wrong answer</td></tr>
            <tr><td>15 minutes</td><td>English or Logical Reasoning</td></tr>
            <tr><td>Sunday</td><td>A timed mixed set on everything covered so far</td></tr>
          </tbody>
        </table></div>
        <p>More: <a href="/guides/mdcat-preparation-during-fsc">MDCAT preparation during FSc</a>, <a href="/fsc-pre-medical">FSc pre-medical subjects and marks</a> and the <a href="/guides/how-to-prepare-for-mdcat">full MDCAT study plan</a>.</p>
      </>
    ),
  },
];

export const guideBySlug = (s: string) => guides.find((g) => g.slug === s);
