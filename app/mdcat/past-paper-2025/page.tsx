import PaperPage, { paperMeta } from "@/components/public/PaperPage";
import { papers } from "@/lib/public";
import "../../landing-new.css";
import "../../public.css";

const p = papers.find((x) => x.year === 2025)!;

export const metadata = paperMeta(p);

export default function Paper() {
  return <PaperPage p={p} note="Each province sets its own MDCAT paper on the same PMDC syllabus, and this is the paper sat in Punjab in 2025. The questions are rewritten in our own words, and the explanations are our own working. We checked our answers against the key UHS issued, and where a question in the paper was unclear we made it unambiguous." />;
}
