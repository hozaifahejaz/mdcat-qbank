import Shell from "@/components/public/Shell";
import CollegePredictor, { type PredictGroup } from "@/components/public/CollegePredictor";
import { ToolHead, ToolHero } from "@/components/public/Drawn";
import { faqData, ld, mdcat, merit, meritKmu, meritPrivate } from "@/lib/public";
import { bdsMerit } from "@/lib/college-admission";
import { collegePages, collegePath } from "@/lib/college-pages";
import { slug } from "@/lib/public";
import { pageMeta } from "@/lib/public-meta";
import "../../landing-new.css";
import "../../public.css";
import "../../tools.css";

/* "Which medical college can I get with my marks": the aggregate from MDCAT, FSc and matric, set against the last
   closing merit of every college we have a published figure for (the same lists as the merit list pages). */
const w = mdcat.weights;
const page = (name: string) => { const c = collegePages.find((p) => p.slug === slug(name) || p.name === name); return c ? collegePath(c) : undefined; };
const latestPrivate = meritPrivate.lists.at(-1)!;
const byMerit = (a: { merit: number }, b: { merit: number }) => b.merit - a.merit;
const groups: PredictGroup[] = [
  { key: "punjab", name: "Punjab public", label: `UHS first list, ${merit.listed.now}`,
    colleges: merit.colleges.map(([n, , a]) => ({ name: n, merit: a, href: page(n) })).sort(byMerit) },
  { key: "kpk", name: "KPK public", label: `KMU ${meritKmu.now.round}, ${meritKmu.now.date}`,
    colleges: meritKmu.colleges.map(([n, , a]) => ({ name: n, merit: a, href: page(n) })).sort(byMerit) },
  { key: "private", name: "Punjab private", label: `UHS private ${latestPrivate.name} list, ${latestPrivate.date}`,
    colleges: meritPrivate.colleges.map(([n, , first]) => ({ name: n, merit: latestPrivate.closing[n] ?? first, href: page(n) })).sort(byMerit) },
  { key: "bds", name: "BDS", label: "UHS BDS 2025-26 and KMU BDS 2026-27",
    colleges: [...bdsMerit.map(([n, , a]) => ({ name: n, merit: a })), ...meritKmu.bds.map(([n, , a]) => ({ name: n, merit: a }))].sort(byMerit) },
];
const lowPrivate = groups[2]!.colleges.at(-1)!;

export const metadata = pageMeta({
  title: "Which Medical College Can I Get? MDCAT College Predictor",
  description: `Enter your MDCAT, FSc and matric marks to see which government and private medical colleges your aggregate would have reached in 2026, from the UHS, KMU and BDS closing merit lists.`,
  path: "/mdcat/college-predictor",
  updated: "2026-12-15",
});

const faqs = [
  { q: "Which medical college can I get with my marks?", a: `Enter your marks above: the predictor works out your aggregate (${w.mdcat}% MDCAT, ${w.hssc}% FSc, ${w.ssc}% matric) and marks every college whose 2026 closing merit it reaches. Public colleges in Punjab closed between ${merit.colleges.at(-1)![2].toFixed(2)}% and ${merit.colleges[0]![2].toFixed(2)}% in the first list.` },
  { q: "How accurate is the college predictor?", a: "It tells you where your aggregate would have stood this year. Next year's closing merit will move by a few tenths with the paper and the number of applicants, so treat a college within half a mark of yours as uncertain." },
  { q: "Which private medical college can I get with a low aggregate?", a: `Private colleges close much lower and fall with each list as seats move. In UHS's ${latestPrivate.name} private list (${latestPrivate.date}) the lowest college, ${lowPrivate.name}, closed at ${lowPrivate.merit.toFixed(2)}%.` },
  { q: "Can I use the predictor for NUMS or Sindh?", a: "Not yet. NUMS counts its own test and Sindh fills public seats by district, so neither has one closing merit per college that a single aggregate can be compared with. See the Sindh merit list by district." },
  { q: "What if my FSc result is not out yet?", a: "Enter your FSc Part 1 marks doubled, out of 1,100 or 1,200 as your board marks it. Universities use the final FSc result when they make the lists." },
];

export default function Predictor() {
  const trail = [{ name: "Home", href: "/" }, { name: "MDCAT", href: "/mdcat" }, { name: "College predictor", href: "/mdcat/college-predictor" }];
  return (
    <Shell trail={trail} plain={false}>
      <div className="tl">
        <ToolHero kicker="MBBS and BDS · Punjab and KPK" title="Which college" accent="can I get?" left="calculator" right="target"
          sub={<>Enter MDCAT, FSc and matric. See <b>every college your aggregate reaches</b>.</>} />

        <CollegePredictor groups={groups} weights={w} total={mdcat.mcqs} />

        <section className="tl-sec">
          <ToolHead title="Questions" />
          <div className="pub-faq">
            {faqs.map((f) => <details key={f.q} open><summary>{f.q}</summary><p>{f.a}</p></details>)}
          </div>
          <p className="tl-note">From the <a href="/mdcat/merit-list/uhs">UHS</a>, <a href="/mdcat/merit-list/uhs-private">UHS private</a>, <a href="/mdcat/merit-list/kmu">KMU</a> and <a href="/mdcat/merit-list/bds">BDS</a> merit lists. Working the other way, from a college to the MDCAT score it needs: <a href="/mdcat/marks-needed">marks needed calculator</a>.</p>
        </section>
      </div>
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(faqData(faqs))} />
    </Shell>
  );
}
