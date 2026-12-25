import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import { everyBank } from "@/lib/banks";
import { data, entry, faqData, ld, mdcat, round, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../landing-new.css";
import "../public.css";

/* FSc pre-medical for a student choosing it or sitting in it: the subjects and marks of both years, what the result
   counts for in medical admission, the degrees it opens with and without the MDCAT, and the chapters of both books as
   the app's FSc banks file them. Marks are the Punjab boards' scheme of studies for intermediate 2024-26 (BISE Lahore):
   555 theory marks in each year (Biology, Chemistry and Physics 85 each, with Translation of the Holy Quran 50 a
   year) plus 90 practical marks, 1,200 in all. The older scheme, still printed by some boards, is 550 a year, 1,100 in
   all, so the page also tells the student to use the total on their own result card. Checked 11 December 2026. */
const updated = "2026-12-11";
const fsc1 = everyBank.find((b) => b.id === "fsc1")!;
const fsc2 = everyBank.find((b) => b.id === "fsc2")!;
const science = ["Biology", "Chemistry", "Physics"];
const size = round((data.banks.fsc1 ?? 0) + (data.banks.fsc2 ?? 0));
const w = mdcat.weights;

export const metadata = pageMeta({
  title: "FSc Pre-Medical Subjects and Total Marks (1st and 2nd Year)",
  description: `FSc pre-medical total marks are 1,200 in Punjab: 555 a year plus 90 for practicals. The marks of every 1st and 2nd year subject, and fields after FSc.`,
  path: "/fsc-pre-medical",
  updated,
});

/* Theory marks a year on the Punjab boards' 2024-26 scheme; practicals are counted once, 30 a science. */
const marks: [string, string, string][] = [
  ["Biology", "85", "85"],
  ["Chemistry", "85", "85"],
  ["Physics", "85", "85"],
  ["English", "100", "100"],
  ["Urdu", "100", "100"],
  ["Islamic Education (1st year), Pakistan Studies (2nd year)", "50", "50"],
  ["Translation of the Holy Quran", "50", "50"],
];

const after: { t: string; s: string; list: string[] }[] = [
  { t: "With the MDCAT", s: "PMDC requires the test for these two degrees.", list: ["MBBS (5 years)", "BDS (4 years)"] },
  { t: "Without the MDCAT", s: "Each university admits on its own merit or test.", list: ["Pharm-D", "Doctor of Veterinary Medicine (DVM)", "BS Nursing", "BS Biotechnology, Microbiology, Biochemistry", "BS Nutrition and Dietetics", "BS Psychology, Zoology, Botany"] },
  { t: "MDCAT in Punjab's public colleges", s: "UHS asks for a valid MDCAT for these, with a lower bar than MBBS.", list: ["Doctor of Physical Therapy (DPT)", "Allied health sciences"] },
];

const faqs = [
  { q: "What are the subjects in FSc pre-medical?", a: "Biology, Chemistry and Physics are the three science subjects in both years. English and Urdu are compulsory in both years, with Islamiat in the 1st year and Pakistan Studies in the 2nd year." },
  { q: "Pre-medical kya hota hai?", a: "FSc pre-medical intermediate (class 11 aur 12) ka woh group hai jis mein Biology, Chemistry aur Physics parhi jati hain. MBBS, BDS, Pharm-D aur nursing ke liye yahi group chahiye. Maths is mein nahi hoti; woh pre-engineering mein hai." },
  { q: "Does FSc pre-medical have maths?", a: "No. Pre-medical has Biology in place of Mathematics; Mathematics is in pre-engineering. A pre-medical student can add Mathematics as an extra subject (see below)." },
  { q: "What are the total marks of FSc pre-medical?", a: "1,200 on the Punjab boards: 555 in the 1st year, 555 in the 2nd year and 90 for the Biology, Chemistry and Physics practicals. The older scheme, which some boards still use, is 1,100 (550 a year). Always use the total printed on your own result card." },
  { q: "What are the total marks of FSc pre-medical 1st year?", a: "555 on the Punjab boards: English 100, Urdu 100, Biology 85, Chemistry 85, Physics 85, Islamic Education 50 and Translation of the Holy Quran 50. The practical marks of the three sciences are added to the full FSc total." },
  { q: "How many marks in FSc are needed for MBBS?", a: `You need at least ${entry.hssc}% in FSc pre-medical to be eligible for the MDCAT and for MBBS or BDS. FSc then counts for ${w.hssc}% of your aggregate, so a public college seat in practice needs far more than the minimum.` },
  { q: "What can I do after FSc pre-medical?", a: "MBBS and BDS through the MDCAT. Pharm-D, DVM, nursing or a BS degree such as biotechnology, microbiology, nutrition or psychology need no MDCAT. DPT and allied health also use the MDCAT in Punjab's public colleges." },
  { q: "Which fields after FSc pre-medical do not need the MDCAT?", a: "Pharm-D, DVM, BS Nursing and BS degrees such as biotechnology, nutrition and psychology need no MDCAT. DPT and allied health in Punjab's public colleges under UHS do ask for a valid MDCAT, so check each university's notice." },
  { q: "Is FSc pre-medical difficult?", a: "It is demanding because three science subjects run together, and the result counts directly toward medical admission. Students who practice MCQs chapter by chapter from the 1st year find both the board exams and the MDCAT easier." },
  { q: "When should I start MDCAT preparation during FSc?", a: "From the 1st year. Most of the MDCAT syllabus is FSc Biology, Chemistry and Physics, so practicing MCQs on each chapter as your college finishes it prepares you for both." },
  { q: "Can I do FSc pre-medical with additional mathematics?", a: "Yes. Boards let a pre-medical student sit Mathematics as an additional subject, which opens engineering and computing degrees as well. Check your own board's rules and dates." },
];

export default function FscPreMedical() {
  const trail = [{ name: "Home", href: "/" }, { name: "FSc pre-medical", href: "/fsc-pre-medical" }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1>FSc pre-medical subjects{" "}<br /><span>total marks and what comes after</span></h1>
        <p className="lede">
          FSc pre-medical is the two-year intermediate course with <b>Biology, Chemistry and Physics</b>. It is the route to MBBS and BDS, and your FSc result is <b>{w.hssc}% of your medical aggregate</b>.
        </p>
        <div className="pub-acts" data-nosnippet>
          <a className="x3-btn x3-blue" href="/signup">Practice FSc MCQs free</a>
        </div>
      </header>

      <div className="pub-stats">
        <div><b>2 years</b> <span>1st year and 2nd year</span></div>
        <div><b>1,200</b> <span>total marks in Punjab</span></div>
        <div><b>{entry.hssc}%</b> <span>least marks for MBBS and BDS</span></div>
        <a href="/mdcat/aggregate-calculator"><b>{w.hssc}%</b> <span>of your aggregate, work it out</span></a>
      </div>

      <h2>Subjects and total marks, 1st and 2nd year</h2>
      <p><b>FSc pre-medical total marks are 1,200</b> on the Punjab boards: 555 in the 1st year, 555 in the 2nd year and 90 for practicals.</p>
      <table className="pub-table">
        <thead><tr><th>Subject</th><th className="n">1st year</th><th className="n">2nd year</th></tr></thead>
        <tbody>{marks.map(([s, a, b]) => <tr key={s}><td>{s}</td><td className="n">{a}</td><td className="n">{b}</td></tr>)}</tbody>
        <tfoot>
          <tr><td>Theory</td><td className="n">555</td><td className="n">555</td></tr>
          <tr><td>Practicals, Biology, Chemistry and Physics (30 each)</td><td className="n" colSpan={2}>90</td></tr>
          <tr><td>Total</td><td className="n" colSpan={2}>1,200</td></tr>
        </tfoot>
      </table>
      <p className="note">This is the Punjab boards&apos; scheme for intermediate 2024-26. The older scheme, which some boards still print, gave every science 100 a year, with no Quran paper, for 550 a year and 1,100 in all.</p>
      <p className="note">Use the total on your own result card in the <a href="/fsc-percentage-calculator">FSc percentage calculator</a> (O and A level: the <a href="/ibcc-equivalence-calculator">IBCC equivalence calculator</a>) and the <a href="/mdcat/aggregate-calculator">aggregate calculator</a>.</p>

      <h2>After FSc pre-medical</h2>
      <div className="pub-cols">
        {after.map((a) => (
          <div key={a.t}>
            <h2>{a.t}</h2>
            <table className="pub-table">
              <tbody>{a.list.map((x) => <tr key={x}><td>{x}</td></tr>)}</tbody>
              <tfoot><tr><td>{a.s}</td></tr></tfoot>
            </table>
          </div>
        ))}
      </div>
      <p className="note">For MBBS and BDS, see <a href="/mdcat">the MDCAT</a>, the <a href="/medical-colleges">medical colleges and their merit</a> and the <a href="/guides/mbbs-fee-in-pakistan">MBBS fee</a>.</p>

      {[fsc1, fsc2].map((bank, i) => (
        <section key={bank.id}>
          <h2>{i === 0 ? "1st year" : "2nd year"} chapters</h2>
          {bank.subjects.filter((s) => science.includes(s.name)).map((s) => (
            <div key={s.name} className="fsc-sub">
              <h3 className="with-mark"><PubMark subject={s.name} size="sm" /><a href={`/fsc-pre-medical/${s.name.toLowerCase()}-${i === 0 ? "1st" : "2nd"}-year`}>{s.name}: {s.chapters.length} chapters</a></h3>
              <div className="pub-grid">
                {s.chapters.map((c, j) => <div key={c} className="tile"><b><span className="num">{j + 1}</span>{c}</b></div>)}
              </div>
            </div>
          ))}
        </section>
      ))}
      <p className="note">Chapters follow the current Punjab textbooks. The bank has {size} FSc MCQs sorted by these chapters, each with an explanation. A free account gets 7 days of full access, then 100 free questions. Board paper pattern: <a href="/fsc-pre-medical/pairing-scheme">FSc pairing scheme 2027</a>. Dates: <a href="/fsc-pre-medical/date-sheet">FSc date sheet</a> and <a href="/fsc-pre-medical/result">FSc result</a>.</p>

      <h2>From FSc to the MDCAT</h2>
      <div className="pub-grid">
        {subjects.map((s) => (
          <a key={s.slug} className="tile" href={`/mdcat/${s.slug}`}><span className="tl"><PubMark subject={s.name} size="sm" /><b>MDCAT {s.name} MCQs</b></span><em>{s.count} in the paper</em></a>
        ))}
        <a className="tile" href="/mdcat/syllabus"><b>MDCAT syllabus</b><em>every chapter</em></a>
      </div>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
