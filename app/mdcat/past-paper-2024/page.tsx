import PaperPage, { paperMeta } from "@/components/public/PaperPage";
import { papers } from "@/lib/public";
import "../../landing-new.css";
import "../../public.css";

const p = papers.find((x) => x.year === 2024)!;

export const metadata = paperMeta(p);

export default function Paper() {
  return <PaperPage p={p} pattern="The paper had 200 MCQs in 3.5 hours. UHS later dropped 2 of them, which leaves 198" note="Each province sets its own MDCAT paper on the same PMDC syllabus, and this is the paper sat in Punjab in 2024. The questions are rewritten in our own words, and the explanations are our own working. We checked our answers against the key UHS issued, and where a question in the paper was unclear we made it unambiguous." />;
}
