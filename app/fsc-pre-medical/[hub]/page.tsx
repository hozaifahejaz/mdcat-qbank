import { PubMark } from "@/components/public/Mark";
import Shell from "@/components/public/Shell";
import { fscHubs, hubBySlug, hubChapters } from "@/lib/fsc-hubs";
import { data, faqData, ld, mdcat, round, subjects } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../../landing-new.css";
import "../../public.css";

/* One page per FSc pre-medical science and year (/fsc-pre-medical/biology-1st-year and so on): the chapters of the
   Punjab textbook in book order, which of them the MDCAT tests and where to practice each one free. Chapters and
   the MDCAT match: lib/fsc-hubs.ts. */
export const dynamicParams = false;
export const generateStaticParams = () => fscHubs.map((h) => ({ hub: h.slug }));
const updated = "2026-12-11";
const yearName = (y: 1 | 2) => (y === 1 ? "1st year" : "2nd year");

export async function generateMetadata({ params }: { params: Promise<{ hub: string }> }) {
  const h = hubBySlug((await params).hub)!;
  const ch = hubChapters(h);
  const tested = ch.filter((c) => c.mdcat.length).length;
  return pageMeta({
    title: `FSc ${h.subject} ${yearName(h.year)}: All ${ch.length} Chapters, MCQs and Notes`,
    description: `FSc ${h.subject} ${yearName(h.year)} (Part ${h.year}) chapter-wise: all ${ch.length} chapters of the new ${h.book} book, the ${tested} that the MDCAT tests, and free MCQs with answers and notes for each.`,
    path: `/fsc-pre-medical/${h.slug}`,
    updated,
  });
}

export default async function FscHub({ params }: { params: Promise<{ hub: string }> }) {
  const h = hubBySlug((await params).hub)!;
  const ch = hubChapters(h);
  const tested = ch.filter((c) => c.mdcat.length);
  const inPaper = subjects.find((s) => s.name === h.subject)!;
  const size = round(data.banks[h.bank] ?? 0);
  const name = `FSc ${h.subject} ${yearName(h.year)}`;
  const other = fscHubs.filter((x) => x.slug !== h.slug);
  const faqs = [
    { q: `How many chapters are in ${name}?`, a: `${ch.length} in the new Punjab textbook, ${h.book} (National Curriculum 2023), numbered ${h.first} to ${h.first + ch.length - 1}. Older books and other boards (FBISE, KPK, Sindh) number and split them differently.` },
    { q: `Which chapters of ${name} come in the MDCAT?`, a: `${tested.length} of the ${ch.length}: ${tested.map((c) => c.name).join(", ")}. The table on this page links each one to its MDCAT chapter.` },
    { q: `Where can I practice ${name} MCQs chapter-wise?`, a: `Each chapter here links to free MCQs with answers and explanations on its MDCAT chapter page. The app's FSc bank sorts its MCQs by these same textbook chapters, and a free account gets 7 days of full access, then 100 free questions.` },
    { q: `How much of the MDCAT is ${h.subject}?`, a: `${inPaper.count} of the ${mdcat.mcqs} MCQs, from both FSc years together.` },
  ];
  const trail = [{ name: "Home", href: "/" }, { name: "FSc pre-medical", href: "/fsc-pre-medical" }, { name, href: `/fsc-pre-medical/${h.slug}` }];
  return (
    <Shell trail={trail}>
      <header className="pub-head">
        <h1 className="with-mark"><PubMark subject={h.subject} />{name}{" "}<br /><span>chapter-wise MCQs and notes</span></h1>
        <p className="lede">All <b>{ch.length} chapters</b> of the new {h.book} book, in order. <b>{tested.length}</b> of them come in the MDCAT, where {h.subject} is {inPaper.count} of {mdcat.mcqs} MCQs.</p>
        <div className="pub-acts" data-nosnippet>
          <a className="x3-btn x3-blue" href="/signup">Practice FSc MCQs free</a>
        </div>
      </header>

      <div className="pub-stats">
        <div><b>{ch.length}</b> <span>chapters in {h.book}</span></div>
        <div><b>{tested.length}</b> <span>tested in the MDCAT</span></div>
        <div><b>{inPaper.count}</b> <span>MDCAT {h.subject} MCQs</span></div>
        <div><b>{size}</b> <span>FSc Part {h.year} MCQs in the bank</span></div>
      </div>

      <h2>{name} chapters</h2>
      {/* The chapters as a numbered list, each row a link to its MDCAT chapter page (2026-12-12; was a table whose
          rows did not read as links and sat in a card wider than itself). */}
      <ol className="fsc-ch">
        {ch.map((c) => {
          const [first, ...more] = c.mdcat;
          return (
            <li key={c.name} className={first ? undefined : "board"}>
              <span className="n">{c.n}</span>
              {first ? <a href={first.href}><b>{c.name}</b><small>{c.mdcat.map((m) => `${m.name} MCQs`).join(", ")}</small></a> : <div><b>{c.name}</b><small>Board exam only</small></div>}
              {more.length > 0 && <span className="also">{more.map((m) => <a key={m.href} href={m.href}>{m.name}</a>)}</span>}
            </li>
          );
        })}
      </ol>
      <p className="note">Chapters as numbered in the Punjab textbook. The linked pages are the MDCAT chapters with the same content: each has revision notes and free MCQs with answers and explanations. &quot;Board exam only&quot; chapters are not in the MDCAT syllabus.</p>

      <h2>Board exam and MDCAT together</h2>
      <ol>
        <li>Read the chapter in the textbook the week your college teaches it.</li>
        <li>Solve its MCQs the same day and read why each wrong option is wrong.</li>
        <li>Write the board&apos;s short and long questions at the weekend. MCQ practice makes the theory stick for both exams.</li>
      </ol>
      <p>A full plan: <a href="/guides/mdcat-preparation-during-fsc">MDCAT preparation during FSc</a>. Subjects and total marks: <a href="/fsc-pre-medical">FSc pre-medical</a>. Board paper pattern: <a href="/fsc-pre-medical/pairing-scheme">FSc pairing scheme and paper pattern</a>.</p>

      <h2>Other FSc subjects</h2>
      <div className="pub-grid">
        {other.map((x) => (
          <a key={x.slug} className="tile" href={`/fsc-pre-medical/${x.slug}`}><span className="tl"><PubMark subject={x.subject} size="sm" /><b>FSc {x.subject} {yearName(x.year)}</b></span></a>
        ))}
      </div>

      <h2>Common questions</h2>
      <div className="pub-faq">
        {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
