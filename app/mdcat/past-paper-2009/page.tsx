import PaperPage, { paperMeta } from "@/components/public/PaperPage";
import { papers } from "@/lib/public";
import "../../landing-new.css";
import "../../public.css";

const p = papers.find((x) => x.year === 2009)!;

export const metadata = paperMeta(p);

export default function Paper() {
  return <PaperPage p={p} plain pattern="The paper had 220 MCQs in 2.5 hours, on the syllabus of that year. UHS later dropped 1 of them, which leaves 219" note="This is the paper sat in Punjab in 2009, set on the syllabus of that year, so a few topics are no longer in the MDCAT syllabus. The questions are rewritten in our own words, and the explanations are our own working. Every answer here is worked out and explained by us, not taken from a key." />;
}
