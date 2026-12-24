import { readMinutes } from "@/components/guide/GuideFrame";
import Fold from "@/components/public/Fold";
import { Book, BookEnd } from "@/components/public/Shell";
import { guides } from "@/lib/guides";
import { pageMeta } from "@/lib/public-meta";
import "../landing-new.css";
import "../home.css";
import "../guide.css";
import "../public.css";

export const metadata = pageMeta({
  title: "MDCAT Preparation Guides",
  description: "Short, practical guides for MDCAT, NUMS and AKU preparation: study plans, how to practice MCQs and how the tests differ.",
  path: "/guides",
});

/* The list of guides as a book's contents page (2026-12-14): each guide one ruled row with its line and reading time,
   grouped by what a student comes for, so 29 guides are not one long list. A guide missing from every group still
   shows, under "More guides". */
const groups: [string, string[]][] = [
  ["Study plans", ["how-to-prepare-for-mdcat", "mdcat-study-plan-2027", "mdcat-preparation-in-3-months", "mdcat-preparation-in-2-months", "mdcat-and-fsc-together", "mdcat-preparation-during-fsc", "mdcat-preparation-in-one-month", "mdcat-preparation-in-15-days", "mdcat-preparation-for-repeaters"]],
  ["How to study", ["how-to-practice-mcqs", "mdcat-biology-preparation", "mdcat-chemistry-preparation", "mdcat-physics-preparation", "mdcat-english-preparation", "mdcat-logical-reasoning-preparation", "best-books-for-mdcat-preparation", "best-mdcat-apps-and-question-banks", "mdcat-academy-or-online-preparation"]],
  ["The test", ["mdcat-vs-nums-vs-aku", "how-to-register-for-mdcat", "how-to-register-for-nums-mdcat", "mdcat-test-day", "mdcat-eligibility-criteria", "mdcat-passing-marks", "mdcat-for-a-level-students", "fsc-improvement-for-mdcat"]],
  ["Merit, colleges and fees", ["mdcat-expected-merit-2027", "top-medical-colleges-in-pakistan", "mbbs-fee-in-pakistan", "self-finance-mbbs-seats", "mbbs-foreign-and-overseas-seats", "army-medical-college-admission"]],
  ["After FSc", ["careers-after-fsc-pre-medical", "mbbs-in-pakistan", "bds-in-pakistan", "pharm-d-in-pakistan", "dpt-in-pakistan", "nursing-admission-in-pakistan", "mbbs-abroad-vs-pakistan"]],
  ["In Roman Urdu", ["mdcat-ki-tayari-kaise-karein", "mdcat-aggregate-kaise-nikalein", "mdcat-mein-kitne-marks-chahiye", "mbbs-ki-fees-kitni-hai", "fsc-pre-medical-ke-baad-kya-karein", "doctor-kaise-banein"]],
];

export default function Guides() {
  const trail = [{ name: "Home", href: "/" }, { name: "Guides", href: "/guides" }];
  const listed = new Set(groups.flatMap(([, xs]) => xs));
  const rest = guides.filter((g) => !listed.has(g.slug));
  const sections: [string, typeof guides][] = [
    ...groups.map(([t, xs]) => [t, xs.map((x) => guides.find((g) => g.slug === x)).filter((g) => !!g)] as [string, typeof guides]),
    ...(rest.length ? [["More guides", rest] as [string, typeof guides]] : []),
  ];
  return (
    <Book trail={trail} end={<BookEnd />}>
      <div className="bk-head">
        <header className="pub-head">
          <h1>MDCAT preparation guides{" "}<br /><span>Plans and methods that work</span></h1>
        </header>
      </div>
      {sections.filter(([, xs]) => xs.length).map(([t, xs]) => (
        <Fold key={t} title={t} note={`${xs.length} guides`}>
          <ol className="bk-guides">
            {xs.map((g) => (
              <li key={g.slug}>
                <a href={`/guides/${g.slug}`}><b>{g.title}</b><span>{g.description}</span><em>{readMinutes(g.body)} min read</em></a>
              </li>
            ))}
          </ol>
        </Fold>
      ))}
    </Book>
  );
}
