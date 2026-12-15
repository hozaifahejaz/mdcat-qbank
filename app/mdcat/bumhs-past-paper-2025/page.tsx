import PaperPage, { paperMeta } from "@/components/public/PaperPage";
import { boards } from "@/lib/public";
import "../../landing-new.css";
import "../../public.css";

const p = boards.find((x) => x.body === "BUMHS" && x.year === 2025)!;

export const metadata = paperMeta(p);

export default function Paper() {
  return <PaperPage p={p} note="Each province sets its own MDCAT paper on the same PMDC syllabus, and this is the paper sat in Balochistan in 2025, set by Bolan University of Medical and Health Sciences, Quetta (Blue booklet). The questions are rewritten in our own words, and the explanations are our own working. We checked our answers against the key BUMHS issued, and where a question or its key was wrong or unclear we rebuilt it so it has one right answer." />;
}
