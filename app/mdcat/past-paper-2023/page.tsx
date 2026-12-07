import PaperPage, { paperMeta } from "@/components/public/PaperPage";
import { papers } from "@/lib/public";
import "../../landing-new.css";
import "../../public.css";

const p = papers.find((x) => x.year === 2023)!;

export const metadata = paperMeta(p);

export default function Paper() {
  return <PaperPage p={p} pattern="The paper had 200 MCQs in 3.5 hours" note="This is Paper D of the paper sat in Punjab in 2023. The copy we hold is missing its first page (Q1 to Q15), and UHS dropped three questions that repeated others, so the rest are here. The questions are rewritten in our own words, and the explanations are our own working. We checked our answers against the key UHS issued, and where a question in the paper was unclear we made it unambiguous." />;
}
