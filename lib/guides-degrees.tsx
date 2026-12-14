/* Guides on the degrees open after FSc pre-medical, on choosing how to prepare, and a Roman Urdu guide to becoming a
   doctor. Kept apart from lib/guides.tsx, which lists them after its own. Facts and where they come from:
   - MBBS and BDS: lib/public.ts (pass marks, weights, least FSc, result validity) and lib/colleges.ts (PMDC lists).
   - DPT and allied health: UHS made the MDCAT a requirement for its affiliated four and five year allied health and DPT
     programmes (Dawn, 5 May 2023). KEMU's admission SOPs for AHS and DPT: least 60% in matric and FSc, a valid MDCAT,
     merit = matric 10% + FSc 45% + MDCAT 45%. KEMU's DPT 2026-2030 list: 44 seats, open merit 93.62 to 92.53.
     UHS's own Jinnah campus (Kala Shah Kaku) admits Pharm-D, DPT and BS programmes by its UGAT test instead (UHS notice,
     fall 2025: merit = SSC 10% + HSSC 40% + UGAT 50%; Pharm-D 50 seats, DPT 40).
   - Pharm-D: Punjab University College of Pharmacy (pu.edu.pk program 3801): FSc pre-medical with 60%, five years,
     20 extra marks for a Hafiz-e-Quran; the page names no entry test.
   - BS Nursing: UHS BSN Generic admission 2025-26 (uhs.edu.pk/downloads/uhsbsnursing.pdf): FSc pre-medical with 50%,
     Punjab domicile, up to 35 years, merit on FSc marks, four years; government colleges admit women only, except
     the College of Nursing at Government Teaching Hospital Shahdara, which is for men.
   - Apps and academies: each one's own site, read 11 December 2026. Maqsad (maqsad.io/mdcat): Rs 30,000 for the
     MDCAT 2027 batch, 15,000+ MCQs, 500+ recorded lectures, weekly mock. Nearpeer (nearpeer.org/entry-test-preparation):
     batches from Rs 50,000 to Rs 70,000 plus some free batches, a 25,000+ MCQ bank, recorded lectures and live sessions.
     KIPS and STEP (Punjab Group of Colleges) teach on campus. Their prices change often: the guide dates them. */
import { mdcat, entry, merit, meritKmu, mdcatSize } from "@/lib/public";
import { privateCount, privateSeats, publicCount } from "@/lib/colleges";
import { prices, site } from "@/lib/site";
import type { Guide } from "@/lib/guides";

const mdcatQs = mdcatSize.replace(/\+$/, "");
const paperYears = site.bank.papers.length;
const lowest = merit.colleges.at(-1)![2];
const highest = merit.colleges[0]![2];
const kmuLowest = meritKmu.colleges.at(-1)![2];
/* UHS first selection list for BDS in Punjab's four public dental colleges, session 2025-26, released 16 January 2026:
   235 open merit seats (24 News and Pakistan Observer, 16 January 2026). */
const bdsMerit: [string, string, number][] = [
  ["de'Montmorency College of Dentistry", "Lahore", 94.5808],
  ["Nishtar Institute of Dentistry", "Multan", 94.4394],
  ["Fatima Jinnah Institute of Dental Sciences", "Lahore", 94.3758],
  ["Dental Institute, Punjab Medical College", "Faisalabad", 94.3273],
];
const mbbs2025Low = Math.min(...merit.colleges.filter((c) => c[3] !== null).map((c) => c[3]!));

export const degreeGuides: Guide[] = [
  {
    slug: "mbbs-in-pakistan",
    title: "MBBS in Pakistan: admission, MDCAT, merit, fee and colleges",
    description: `How to get MBBS admission in Pakistan: ${entry.hssc}% in FSc pre-medical, ${mdcat.pass.mbbs}% in the MDCAT, the aggregate formula, closing merit, fees and the ${publicCount + privateCount} colleges to choose from.`,
    answer: `MBBS in Pakistan is a five-year degree followed by a one-year house job. You need at least ${entry.hssc}% in FSc pre-medical and ${mdcat.pass.mbbs}% in the MDCAT, then seats go by aggregate: MDCAT ${mdcat.weights.mdcat}%, FSc ${mdcat.weights.hssc}%, matric ${mdcat.weights.ssc}%.`,
    updated: "2026-12-11",
    facts: [
      { b: "5 + 1 years", s: "MBBS, then house job" },
      { b: `${mdcat.pass.mbbs}%`, s: "least MDCAT score" },
      { b: String(publicCount), s: "public colleges (PMDC list)" },
      { b: String(privateCount), s: "private colleges" },
    ],
    steps: [
      { t: "Clear the bar", s: `${entry.hssc}% FSc, ${mdcat.pass.mbbs}% MDCAT`, to: 1 },
      { t: "Raise your aggregate", s: "MDCAT carries half of it", to: 2 },
      { t: "Choose colleges", s: "By merit and fee", to: 3 },
    ],
    body: (
      <>
        <h2>Who can apply for MBBS</h2>
        <ul>
          <li><b>FSc pre-medical</b> (or an equivalent such as A level with an IBCC certificate) with at least {entry.hssc}% marks.</li>
          <li><b>The MDCAT</b>, passed with at least {mdcat.pass.mbbs}%. A result stays valid for {entry.validYears} years.</li>
          <li><b>Domicile:</b> public seats in each province go to its own domicile holders, with a few reserved seats for others. See <a href="/guides/mdcat-eligibility-criteria">MDCAT eligibility criteria</a>.</li>
        </ul>
        <p>The MDCAT itself is {mdcat.mcqs} MCQs in {mdcat.hours} hours with no negative marking. The <a href="/mdcat/syllabus">syllabus</a> and <a href="/mdcat/paper-pattern">paper pattern</a> pages break it down by subject.</p>

        <h2>How MBBS merit is worked out</h2>
        <p>Every public college ranks applicants by one aggregate: MDCAT {mdcat.weights.mdcat}%, FSc {mdcat.weights.hssc}% and matric {mdcat.weights.ssc}%. Because the MDCAT carries half the weight, it is the part you can still change after your board results.</p>
        <p>In Punjab&apos;s {merit.seats.toLocaleString("en-GB")} public open merit seats, the first list of {merit.listed.now} closed between {highest.toFixed(2)}% at {merit.colleges[0]![0]} and {lowest.toFixed(2)}% at the last college. In Khyber Pakhtunkhwa the last public college closed at {kmuLowest.toFixed(2)}%. Work out your own with the <a href="/mdcat/aggregate-calculator">aggregate calculator</a> and compare it on the <a href="/mdcat/merit-list">merit list page</a>.</p>

        <h2>Public or private college</h2>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th></th><th>Public</th><th>Private</th></tr></thead>
          <tbody>
            <tr><td>Colleges</td><td>{publicCount}</td><td>{privateCount} ({privateSeats.toLocaleString("en-GB")} MBBS seats a year)</td></tr>
            <tr><td>Admission</td><td>Provincial merit list by aggregate</td><td>Central admission by aggregate, lower merit</td></tr>
            <tr><td>Cost</td><td>Low, mostly hostel and exam charges</td><td>Several lakh rupees a year</td></tr>
          </tbody>
        </table></div>
        <p>Exact figures by province are in the <a href="/guides/mbbs-fee-in-pakistan">MBBS fee guide</a>. Every college with its hospital and city is listed under <a href="/medical-colleges">medical colleges in Pakistan</a>.</p>

        <h2>NUMS, AKU and army colleges</h2>
        <p>The army medical colleges and a few others admit through the <a href="/nums-mdcat">NUMS entry test</a>, and Aga Khan University runs <a href="/aku-test">its own test</a>. Many students sit the MDCAT and NUMS in the same year to widen their choice. <a href="/guides/mdcat-vs-nums-vs-aku">How the three differ</a>.</p>

        <h2>After the degree</h2>
        <p>MBBS takes five years with a professional exam each year. A one-year house job follows, after which PMDC gives full registration. From there you can work as a medical officer or start specialist training through FCPS or a postgraduate programme.</p>
        <p>Not sure MBBS is for you? Compare it with <a href="/guides/bds-in-pakistan">BDS</a>, <a href="/guides/pharm-d-in-pakistan">Pharm-D</a>, <a href="/guides/dpt-in-pakistan">DPT</a> and <a href="/guides/nursing-admission-in-pakistan">nursing</a>.</p>
      </>
    ),
  },
  {
    slug: "bds-in-pakistan",
    title: "BDS in Pakistan: admission, MDCAT passing marks, merit and scope",
    description: `How to get BDS admission in Pakistan: ${entry.hssc}% in FSc pre-medical, ${mdcat.pass.bds}% in the MDCAT, how dental merit compares with MBBS, and what dentists do after the degree.`,
    answer: `BDS (dentistry) is a four-year degree followed by a one-year house job. You need ${entry.hssc}% in FSc pre-medical and only ${mdcat.pass.bds}% in the MDCAT, against ${mdcat.pass.mbbs}% for MBBS, and Punjab's public dental colleges are hard to get into: with only 235 open merit seats, their 2025-26 list closed at ${bdsMerit.at(-1)![2].toFixed(2)}%.`,
    updated: "2026-12-11",
    facts: [
      { b: "4 + 1 years", s: "BDS, then house job" },
      { b: `${mdcat.pass.bds}%`, s: "least MDCAT score" },
      { b: `${entry.hssc}%`, s: "least FSc pre-medical" },
      { b: `${bdsMerit.at(-1)![2].toFixed(2)}%`, s: "lowest public BDS merit, Punjab 2025-26" },
    ],
    body: (
      <>
        <h2>Who can apply for BDS</h2>
        <p>BDS uses the same test and the same aggregate as MBBS: MDCAT {mdcat.weights.mdcat}%, FSc {mdcat.weights.hssc}% and matric {mdcat.weights.ssc}%. The difference is the pass mark. PMDC accepts {mdcat.pass.bds}% in the MDCAT for BDS, against {mdcat.pass.mbbs}% for MBBS, and you still need {entry.hssc}% in FSc pre-medical.</p>
        <p>Most students list both MBBS and BDS on the same admission form, and seats are filled in the order of your preferences.</p>

        <h2>BDS closing merit in Punjab&apos;s public colleges</h2>
        <p>UHS&apos;s first BDS selection list for 2025-26 (16 January 2026) filled 235 open merit seats in four public dental colleges:</p>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th>College</th><th>City</th><th className="n">Closing merit</th></tr></thead>
          <tbody>{bdsMerit.map(([n, c, m]) => <tr key={n}><td>{n}</td><td>{c}</td><td className="n">{m.toFixed(4)}%</td></tr>)}</tbody>
        </table></div>
        <p>That is higher than the last public MBBS college in the same year ({mbbs2025Low.toFixed(2)}%), because there are so few public dental seats. Later lists close a little lower as seats move.</p>

        <h2>Where BDS is taught</h2>
        <p>Dental sections sit inside many medical colleges, such as de&apos;Montmorency College of Dentistry in Lahore and the dental sections of public colleges in each province. There are separate private dental colleges too.</p>
        <p>Check a college&apos;s recognition on pmdc.pk before you pay any fee. Our <a href="/medical-colleges">college directory</a> shows each college&apos;s city, hospital and merit.</p>

        <h2>BDS or MBBS</h2>
        <ul>
          <li><b>Length:</b> BDS is four years, MBBS five.</li>
          <li><b>Merit:</b> public BDS seats in Punjab close as high as MBBS. Private dental colleges are the other route, at a much higher fee.</li>
          <li><b>Work:</b> dentists can open their own practice soon after house job; doctors usually go through longer specialist training.</li>
          <li><b>Cost of setting up:</b> a private dental clinic needs equipment, which is a real investment.</li>
        </ul>

        <h2>Raise your chances</h2>
        <p>Your MDCAT score is the part you control. Use the <a href="/mdcat/aggregate-calculator">aggregate calculator</a> to see what you need, then practice with <a href="/mdcat/past-papers">solved past papers</a> and <a href="/mdcat/mock-test">mock tests</a>. More options after FSc: <a href="/guides/careers-after-fsc-pre-medical">careers after FSc pre-medical</a>.</p>
      </>
    ),
  },
  {
    slug: "pharm-d-in-pakistan",
    title: "Pharm-D in Pakistan: admission, merit, entry test and scope",
    description: "How to get Pharm-D admission in Pakistan: FSc pre-medical with 60%, which universities use their own entry test, how merit is worked out, and what pharmacists do after the degree.",
    answer: "Pharm-D is a five-year degree in pharmacy. You need FSc pre-medical with at least 60% marks. The MDCAT is not required: some universities admit on FSc and matric marks, others hold their own entry test.",
    updated: "2026-12-11",
    facts: [
      { b: "5 years", s: "Pharm-D degree" },
      { b: "60%", s: "least FSc pre-medical" },
      { b: "No", s: "MDCAT not required" },
      { b: "+20", s: "marks for a Hafiz-e-Quran (PU)" },
    ],
    body: (
      <>
        <h2>Is the MDCAT needed for Pharm-D?</h2>
        <p>No. Pharm-D admissions are set by each university under the Pharmacy Council&apos;s rules, and the MDCAT is not one of them. Two examples:</p>
        <ul>
          <li><b>Punjab University College of Pharmacy:</b> FSc pre-medical with 60%, and no entry test named.</li>
          <li><b>UHS (50 seats):</b> its own undergraduate admission test, UGAT, with at least 50% needed. Merit is matric 10%, FSc 40% and UGAT 50%.</li>
        </ul>

        <h2>Who can apply</h2>
        <ul>
          <li>FSc pre-medical or an equivalent with at least 60% marks.</li>
          <li>Some universities also take a B.Sc after FSc pre-medical.</li>
          <li>Punjab University adds 20 marks for a Hafiz-e-Quran.</li>
        </ul>
        <p>Admissions usually open in summer, before MDCAT results are final, so apply in parallel instead of waiting.</p>

        <h2>What pharmacists do</h2>
        <ul>
          <li><b>Hospital pharmacy:</b> dosing, drug safety and supply in hospitals.</li>
          <li><b>Industry:</b> production, quality control and research in drug companies.</li>
          <li><b>Regulation and community pharmacy:</b> drug inspection, or running a licensed pharmacy.</li>
        </ul>

        <h2>Pharm-D or MBBS</h2>
        <p>If you want to treat patients, MBBS is the route, and the MDCAT is the gate. Pharm-D is a good second application, or a first choice if you prefer medicines and science to clinical work. See all the options in <a href="/guides/careers-after-fsc-pre-medical">careers after FSc pre-medical</a>.</p>
      </>
    ),
  },
  {
    slug: "dpt-in-pakistan",
    title: "DPT in Pakistan: admission, MDCAT requirement, merit and scope",
    description: "How to get DPT (Doctor of Physical Therapy) admission in Pakistan: when the MDCAT is required, the merit formula, last year's closing merit at KEMU, and what physiotherapists do.",
    answer: "DPT is a five-year degree in physiotherapy. Public colleges affiliated with UHS, such as KEMU, require a valid MDCAT and at least 60% in matric and FSc, with merit worked out as matric 10%, FSc 45% and MDCAT 45%. Some universities use their own test instead.",
    updated: "2026-12-11",
    facts: [
      { b: "5 years", s: "DPT degree" },
      { b: "60%", s: "least FSc and matric (KEMU)" },
      { b: "45%", s: "MDCAT weight in merit (KEMU)" },
      { b: "92.53", s: "KEMU open merit closing, 2026" },
    ],
    body: (
      <>
        <h2>Is the MDCAT needed for DPT?</h2>
        <p>In Punjab&apos;s public colleges, yes. UHS made the MDCAT a requirement for its four and five year allied health and DPT programmes in 2023. King Edward Medical University&apos;s rules for DPT ask for a valid MDCAT result (it lasts three years) and at least 60% in both matric and FSc pre-medical.</p>
        <p>Some universities still use their own test. UHS&apos;s own Jinnah campus admitted its DPT class (40 seats) through the UGAT test in 2025. Private universities set their own rules, so read each admission notice.</p>

        <h2>How DPT merit is worked out</h2>
        <p>At KEMU the aggregate is matric 10%, FSc 45% and MDCAT 45%. For the 2026 to 2030 session its 44 DPT seats on open merit went from 93.62 down to 92.53. That is close to MBBS merit, so a strong MDCAT score matters here too.</p>
        <p>The <a href="/mdcat/aggregate-calculator">aggregate calculator</a> uses the MBBS weights (50, 40, 10), so expect your DPT figure to differ slightly.</p>

        <h2>How to become a physiotherapist in Pakistan</h2>
        <ol>
          <li>Take FSc pre-medical and keep at least 60% in both matric and FSc, the floor KEMU sets.</li>
          <li>Sit the MDCAT if you are aiming for a public college in Punjab, and aim high: KEMU&apos;s last open merit DPT seat in 2026 went at 92.53.</li>
          <li>Apply to DPT (Doctor of Physical Therapy), a five-year degree, at a public college through its admission notice, or at a private university on its own test.</li>
          <li>After the degree, work in a hospital, rehabilitation centre or sports team, or go on to a specialty and your own clinic.</li>
        </ol>

        <h2>What physiotherapists do</h2>
        <p>Physiotherapists help patients recover movement after injury, stroke, surgery and long illness. They work in hospitals, sports teams, rehabilitation centres and their own clinics, and the degree is recognised for work abroad in many countries.</p>

        <h2>Other routes</h2>
        <p>Allied health degrees such as medical lab technology, radiology and operation theatre technology follow the same UHS rules. Compare them with <a href="/guides/pharm-d-in-pakistan">Pharm-D</a>, <a href="/guides/nursing-admission-in-pakistan">nursing</a> and <a href="/guides/mbbs-in-pakistan">MBBS</a>.</p>
      </>
    ),
  },
  {
    slug: "nursing-admission-in-pakistan",
    title: "BS Nursing admission in Pakistan: eligibility, merit and MDCAT",
    description: "How to get BS Nursing (BSN) admission in Pakistan: FSc pre-medical with 50%, why the MDCAT is not needed in Punjab's government colleges, age and domicile rules, and how merit is worked out.",
    answer: "BS Nursing is a four-year degree. For Punjab's government nursing colleges (UHS) you need FSc pre-medical with at least 50%, Punjab domicile and an age of 35 or under. Merit goes by FSc marks, and the MDCAT is not required.",
    updated: "2026-12-11",
    facts: [
      { b: "4 years", s: "BS Nursing (Generic)" },
      { b: "50%", s: "least FSc pre-medical" },
      { b: "No", s: "MDCAT not required (UHS)" },
      { b: "35", s: "upper age limit (UHS)" },
    ],
    body: (
      <>
        <h2>Who can apply</h2>
        <ul>
          <li>FSc pre-medical or an equivalent with at least 50% marks.</li>
          <li>Punjab domicile for the UHS government colleges.</li>
          <li>Age 35 or under on the last date of application.</li>
          <li>Government colleges admit women, except the College of Nursing at Government Teaching Hospital Shahdara, whose seats are for men.</li>
        </ul>

        <h2>How nursing merit is worked out</h2>
        <p>For UHS&apos;s BSN Generic programme, merit goes by FSc pre-medical marks. A tie is broken by matric marks, then by age. There is no MDCAT and no separate test for these colleges. Private colleges and other provinces&apos; universities may hold their own test, so read the notice of each.</p>

        <h2>When admissions open</h2>
        <p>UHS announces BSN admissions once FSc results are out, with classes starting early the next year. The session 2025-26 classes began in March 2026. NUMS and Khyber Medical University run their own nursing admissions.</p>

        <h2>Why choose nursing</h2>
        <p>Nursing has steady demand in Pakistan&apos;s hospitals and abroad. A BSN leads to registration with the Pakistan Nursing and Midwifery Council and on to specialised and postgraduate nursing.</p>
        <p>If you are also sitting the MDCAT, apply to both: nursing merit does not depend on your test score. More options: <a href="/guides/careers-after-fsc-pre-medical">careers after FSc pre-medical</a>.</p>
      </>
    ),
  },
  {
    slug: "best-mdcat-apps-and-question-banks",
    title: `Best MDCAT apps ${site.season}: Maqsad vs Nearpeer vs KIPS vs Markhor Prep`,
    description: `An honest comparison of MDCAT preparation in Pakistan: Maqsad, Nearpeer, KIPS, STEP, MDCAT books and Markhor Prep, by price, questions, past papers and what each is best at.`,
    answer: `Pick by what you need. Maqsad and Nearpeer sell video courses with live classes (Rs 30,000 to 70,000 a batch). KIPS and STEP teach on campus. Markhor Prep is a question bank: ${mdcatQs}+ MDCAT MCQs, ${paperYears} solved UHS papers and an explanation for every option, for Rs ${prices.three} for three months.`,
    updated: "2026-12-11",
    facts: [
      { b: `Rs ${prices.three}`, s: "Markhor Prep, three months" },
      { b: "Rs 30,000", s: "Maqsad MDCAT 2027 batch" },
      { b: "Rs 50-70k", s: "Nearpeer MDCAT batches" },
      { b: String(paperYears), s: "solved UHS papers, free on Markhor Prep" },
    ],
    body: (
      <>
        <h2>The options at a glance</h2>
        <p>Prices and figures are from each platform&apos;s own website, read on 11 December 2026. They change often, so check before you pay.</p>
        <div className="pub-scroll"><table className="pub-table">
          <thead><tr><th>Platform</th><th>What it is</th><th>Price</th><th>Questions</th></tr></thead>
          <tbody>
            <tr><td><b>Markhor Prep</b></td><td>Question bank, solved past papers, timed mocks</td><td>Rs {prices.monthly} a month, Rs {prices.three} for 3 months</td><td>{mdcatQs}+ MDCAT MCQs, each option explained</td></tr>
            <tr><td>Maqsad</td><td>App with live classes and recorded lectures</td><td>Rs 30,000 (MDCAT 2027 batch)</td><td>15,000+ MCQs, 500+ lectures</td></tr>
            <tr><td>Nearpeer</td><td>Recorded courses with live sessions</td><td>Rs 50,000 to 70,000 a batch, some free batches</td><td>25,000+ MCQ bank</td></tr>
            <tr><td>KIPS</td><td>Campus academy with its own books</td><td>By campus</td><td>Printed books and class tests</td></tr>
            <tr><td>STEP (Punjab Group)</td><td>Campus academy</td><td>By campus</td><td>Class tests</td></tr>
          </tbody>
        </table></div>

        <h2>Where Markhor Prep is stronger</h2>
        <ul>
          <li><b>Price:</b> three months costs Rs {prices.three}, a small part of a course fee. You can start with 100 free questions after signing up.</li>
          <li><b>Real past papers, free:</b> every UHS MDCAT paper from 2008 to 2019 and 2022 to 2026 is solved with explanations on the open site, no account needed. <a href="/mdcat/past-papers">See them here</a>.</li>
          <li><b>Every option explained:</b> each question says why the right answer is right and why each wrong option is wrong, which is where marks are learned.</li>
          <li><b>Built on the syllabus:</b> questions are mapped to the official PMDC, NUMS and AKU syllabi chapter by chapter, and checked against the FSc textbooks.</li>
          <li><b>Test-day practice:</b> full {mdcat.mcqs}-MCQ timed mocks in the real paper&apos;s pattern, and chapter tests you build yourself.</li>
        </ul>

        <h2>Where the others are stronger</h2>
        <ul>
          <li><b>Teaching from scratch:</b> if you have not studied a chapter at all, a video course (Maqsad, Nearpeer) or a campus class (KIPS, STEP) teaches it. Markhor Prep has short revision notes, not lectures.</li>
          <li><b>A fixed timetable:</b> an academy sets your daily schedule, which some students need.</li>
        </ul>

        <h2>The combination that works</h2>
        <p>The method that works for most students: learn a chapter once (textbook, class or video), then spend most of your time on MCQs.</p>
        <ul>
          <li><b>On a budget:</b> your FSc textbook or a free lecture for learning, and Markhor Prep for the practice, past papers and mocks.</li>
          <li><b>Already in an academy:</b> use Markhor Prep for the solved past papers and timed mocks the academy does not give you.</li>
        </ul>

        <h2>MDCAT books</h2>
        <p>KIPS and Dogar MDCAT books are the most searched. They are useful printed practice; an online bank adds timed tests, explanations and a record of your weak chapters. Our take on books is in <a href="/guides/best-books-for-mdcat-preparation">best books for MDCAT</a>, and whether to join an academy is in <a href="/guides/mdcat-academy-or-online-preparation">academy or online preparation</a>.</p>
      </>
    ),
  },
  {
    slug: "mdcat-academy-or-online-preparation",
    title: "MDCAT academy or online preparation: which is better?",
    description: "Should you join an MDCAT academy, take an online course or prepare at home? What each costs you in money and time, who each suits, and a home plan that works.",
    answer: "Join an academy if you need a fixed timetable or have not studied the FSc chapters. Prepare online or at home if you have covered the syllabus and need practice: most marks come from solving MCQs and past papers, not from more lectures.",
    updated: "2026-12-11",
    facts: [
      { b: `${mdcat.mcqs}`, s: "MCQs in the MDCAT" },
      { b: "2-3 hours", s: "a day lost to travel and class" },
      { b: "Past papers", s: "what every route needs" },
      { b: `Rs ${prices.three}`, s: "three months of practice here" },
    ],
    body: (
      <>
        <h2>Who an academy suits</h2>
        <ul>
          <li>You have not studied several FSc chapters and need them taught.</li>
          <li>You find it hard to study without a fixed timetable and classmates.</li>
          <li>There is a good academy close enough that travel does not eat your day.</li>
        </ul>

        <h2>Who online or home preparation suits</h2>
        <ul>
          <li>You have finished FSc and know the chapters, but your MCQ score is not where it needs to be.</li>
          <li>You live far from a good academy, or travel takes hours.</li>
          <li>You are a repeater who knows the syllabus and needs targeted practice.</li>
        </ul>

        <h2>What every route needs</h2>
        <p>Whichever you choose, the score comes from three things: covering every chapter, solving MCQs on it the same day, and sitting timed full papers in the last weeks. An academy gives you the first. You must add the other two yourself.</p>
        <ol>
          <li>Solve the <a href="/mdcat/past-papers">UHS past papers</a> chapter by chapter, then as full timed papers.</li>
          <li>After each chapter, do 50 to 100 MCQs and read why every wrong option is wrong.</li>
          <li>From six weeks before the test, sit a <a href="/mdcat/full-mock-test">full mock</a> every week.</li>
        </ol>

        <h2>A home plan in brief</h2>
        <p>Textbook first, then MCQs, then mocks. The full method is in <a href="/guides/how-to-prepare-for-mdcat">how to prepare for MDCAT at home</a>, with shorter plans for <a href="/guides/mdcat-preparation-in-one-month">one month</a> and <a href="/guides/mdcat-preparation-for-repeaters">repeaters</a>. Comparing paid options? See <a href="/guides/best-mdcat-apps-and-question-banks">the best MDCAT apps and question banks</a>.</p>
      </>
    ),
  },
  {
    slug: "doctor-kaise-banein",
    title: "Doctor kaise banein: Pakistan mein MBBS ka poora raasta",
    description: `Pakistan mein doctor banne ka tareeqa Roman Urdu mein: FSc pre-medical, MDCAT, merit, MBBS ke paanch saal, house job aur specialisation.`,
    answer: `Doctor banne ke liye FSc pre-medical mein kam az kam ${entry.hssc}% marks, MDCAT mein ${mdcat.pass.mbbs}% aur phir merit par MBBS ki seat chahiye. MBBS paanch saal ka hai, phir ek saal house job, aur us ke baad PMDC registration.`,
    updated: "2026-12-11",
    facts: [
      { b: `${entry.hssc}%`, s: "FSc pre-medical kam az kam" },
      { b: `${mdcat.pass.mbbs}%`, s: "MDCAT pass marks" },
      { b: "5 saal", s: "MBBS" },
      { b: "1 saal", s: "house job" },
    ],
    body: (
      <>
        <h2>Pehla qadam: matric aur FSc pre-medical</h2>
        <p>Matric science (biology ke saath) ke baad FSc pre-medical karein. MBBS ke liye FSc mein kam az kam {entry.hssc}% marks zaroori hain. FSc ke marks aggregate ka {mdcat.weights.hssc}% hain, is liye board exams bhi utne hi aham hain.</p>

        <h2>Doosra qadam: MDCAT</h2>
        <p>MDCAT mein {mdcat.mcqs} MCQs hain, {mdcat.hours} ghante, aur koi negative marking nahin. Pass hone ke liye {mdcat.pass.mbbs}% chahiye, lekin government college ke liye is se kahin zyada. Aggregate: MDCAT {mdcat.weights.mdcat}%, FSc {mdcat.weights.hssc}%, matric {mdcat.weights.ssc}%. Apna aggregate yahan nikalein: <a href="/mdcat/aggregate-calculator">aggregate calculator</a>.</p>
        <p>Tayari ka tareeqa: <a href="/guides/mdcat-ki-tayari-kaise-karein">MDCAT ki tayari kaise karein</a>. Kitne marks chahiye: <a href="/guides/mdcat-mein-kitne-marks-chahiye">yahan dekhein</a>.</p>

        <h2>Teesra qadam: MBBS admission</h2>
        <p>Government colleges mein seat merit list se milti hai. Pichle saal Punjab ka aakhri government college {lowest.toFixed(2)}% par band hua. Private colleges ka merit kam hota hai lekin fees kai lakh saalana hai. Tafseel: <a href="/guides/mbbs-ki-fees-kitni-hai">MBBS ki fees kitni hai</a>.</p>

        <h2>Chautha qadam: MBBS, house job aur aage</h2>
        <ul>
          <li><b>MBBS:</b> paanch saal, har saal ek professional exam.</li>
          <li><b>House job:</b> ek saal hospital mein training, phir PMDC se full registration.</li>
          <li><b>Specialisation:</b> FCPS ya postgraduate training, 4 se 5 saal.</li>
        </ul>
        <p>Agar MBBS na ho sake to BDS, Pharm-D, DPT aur nursing bhi achhe raaste hain: <a href="/guides/fsc-pre-medical-ke-baad-kya-karein">FSc pre medical ke baad kya karein</a>. English mein poori tafseel: <a href="/guides/mbbs-in-pakistan">MBBS in Pakistan</a>.</p>
      </>
    ),
  },
];
