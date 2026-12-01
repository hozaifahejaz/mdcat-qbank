/* The guides at /guides. Each is plain writing with a short answer first, since that is what a student wants and
   what a search engine quotes. Facts about the tests come from lib/public.ts so they change in one place. */
import type { ReactNode } from "react";
import { privateColleges, privateCount, privateSeats, publicColleges, publicCount } from "@/lib/colleges";
import { entry, mdcat, merit, nums, subjects } from "@/lib/public";
import { site } from "@/lib/site";

/* facts: four numbers under the short answer. steps: the method at a glance, each pointing at the section (counted
   from 1) that explains it. question: one question from the free set (lib/public-data.json) to try halfway through. */
export type Guide = {
  slug: string; title: string; description: string; answer: string; updated: string; body: ReactNode;
  facts: { b: string; s: string }[];
  steps?: { t: string; s: string; to: number }[];
  question?: string;
};

const split = subjects.map((s) => `${s.name} ${s.count}`).join(", ");

export const guides: Guide[] = [
  {
    slug: "how-to-prepare-for-mdcat",
    title: `How to prepare for MDCAT ${site.season} at home: the best study plan`,
    description: `The best way to prepare for MDCAT ${site.season}, at home or alongside an academy: what to study first, how many hours and MCQs a day, and when to start full mocks.`,
    answer: `The best way to prepare is to finish the syllabus chapter by chapter with MCQs after every chapter, spend your time in proportion to the paper (${split}), and switch to full timed mocks in the last six weeks.`,
    updated: "2026-11-30",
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
      </>
    ),
  },
  {
    slug: "how-to-practice-mcqs",
    title: "How to practice MCQs so your score actually goes up",
    description: "A method for MCQ practice: untimed first, then timed, review every wrong answer, and redo mistakes after a few days.",
    answer: "Practice a chapter untimed until you understand it, then timed at one minute a question, and review every wrong or guessed answer the same day. Redo those questions a few days later.",
    updated: "2026-11-20",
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

        <h2>How many MCQs is enough?</h2>
        <p>There is no magic number. Two hundred questions reviewed properly beat a thousand rushed. A useful check is your score on questions you have never seen: when that is steady above your target across every chapter, you are ready for full mocks.</p>
      </>
    ),
  },
  {
    slug: "mdcat-vs-nums-vs-aku",
    title: "MDCAT vs NUMS vs AKU test: what is different and how to prepare for all three",
    description: `The MDCAT, NUMS MDCAT and AKU test compared: number of MCQs, time, subjects and negative marking, and how to prepare for more than one.`,
    answer: `The MDCAT is ${mdcat.mcqs} MCQs in ${mdcat.hours} hours with five subjects. The NUMS MDCAT is ${nums.mcqs} subject MCQs in ${nums.time} plus a psychological test. The AKU test is 100 MCQs in 2 hours with a reasoning section and some negative marking.`,
    updated: "2026-11-20",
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
        <p>Figures are from each body&apos;s 2026 notices and can change. Check the official notice for your year before the test.</p>

        <h2>What overlaps</h2>
        <blockquote>Prepare the MDCAT syllabus well and you have covered most of the other two.</blockquote>
        <p>Biology, Chemistry and Physics at FSc level are the core of all three. If you prepare the PMDC syllabus well, you have covered most of the NUMS science content and the science achievement part of the AKU test.</p>

        <h2>What is different</h2>
        <ul>
          <li><b>NUMS</b> has no Logical Reasoning, gives English more questions, and lists some chapters PMDC does not. See the <a href="/nums-mdcat">NUMS chapter list</a>.</li>
          <li><b>AKU</b> tests reasoning with numbers and data, which FSc does not train directly. Practice quantitative comparison, data sufficiency and reading graphs. See the <a href="/aku-test">AKU page</a>.</li>
          <li><b>AKU</b> has negative marking in one section, so blind guessing costs marks there. In the MDCAT and NUMS tests, always answer every question.</li>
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
    title: "Medical colleges in Pakistan: government and private list with merit",
    description: `Every government and private medical college in Pakistan on PMDC's lists, by province and city, with MBBS seats, the closing merit of Punjab's public colleges and how to choose.`,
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
        <h2>How admission works</h2>
        <p>Every medical and dental college in Pakistan admits on one aggregate: MDCAT {mdcat.weights.mdcat}%, FSc {mdcat.weights.hssc}% and matric {mdcat.weights.ssc}%. You need at least {entry.hssc}% in FSc pre-medical and {mdcat.pass.mbbs}% in the MDCAT for MBBS ({mdcat.pass.bds}% for BDS) to be eligible at all. Work out yours with the <a href="/mdcat/aggregate-calculator">aggregate calculator</a>.</p>
        <p>Government colleges are filled by the admitting university of each province, such as UHS in Punjab and KMU in Khyber Pakhtunkhwa, in order of aggregate. Private colleges use the same aggregate and are filled after them.</p>

        <h2>Top government medical colleges in Punjab by merit</h2>
        <p>Students rank colleges by the merit they close at. This is the aggregate of the last student admitted to MBBS on open merit in the UHS first list of {merit.listed.now}.</p>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th>Rank</th><th>College</th><th>City</th><th>Closing merit</th></tr></thead>
          <tbody>
            {merit.colleges.slice(0, 10).map(([name, city, now], i) => <tr key={name}><td>{i + 1}</td><td>{name}</td><td>{city}</td><td>{now.toFixed(2)}%</td></tr>)}
          </tbody>
        </table></div>
        <p>All {merit.colleges.length} colleges on that list, with last year&apos;s merit beside them, are on the <a href="/mdcat/aggregate-calculator#closing-merit">closing merit table</a>.</p>

        <h2>Government medical colleges by province</h2>
        {publicColleges.map((r) => (
          <div key={r.region} className="gd-group">
            <h3>{r.region}<span>{r.list.length}</span></h3>
            <ul className="gd-names">{r.list.map(([name, city]) => <li key={name}><b>{name}</b><small>{city}</small></li>)}</ul>
          </div>
        ))}
        <p>Punjab&apos;s 2026 merit list also carries two newer colleges, in Mianwali and Mandi Bahauddin.</p>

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
    title: "MBBS fee in Pakistan 2026: government and private medical colleges",
    description: "What MBBS and BDS cost in Pakistan: government college fee, PMDC's fee cap for private medical colleges, what the cap leaves out and the cost of all five years.",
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

        <h2>The cost of the whole degree</h2>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th></th><th>Government (Punjab)</th><th>Private, at the 2025-26 cap</th></tr></thead>
          <tbody>
            <tr><td>Tuition a year</td><td>About Rs 18,000</td><td>Rs 1.89 million</td></tr>
            <tr><td>MBBS, 5 years</td><td>About Rs 90,000</td><td>About Rs 9.45 million</td></tr>
            <tr><td>BDS, 4 years</td><td>About Rs 72,000</td><td>About Rs 7.56 million</td></tr>
          </tbody>
        </table></div>
        <p>The totals are the yearly figure times the years, before any yearly rise and without hostel, transport or examination fees.</p>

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
];

export const guideBySlug = (s: string) => guides.find((g) => g.slug === s);
