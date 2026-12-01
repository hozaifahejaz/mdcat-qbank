import PaperPage, { paperMeta } from "@/components/public/PaperPage";
import { papers } from "@/lib/public";
import "../../landing-new.css";
import "../../public.css";

const p = papers.find((x) => x.year === 2026)!;

export const metadata = paperMeta(p);

export default function Paper() {
  return <PaperPage p={p} note="Each province sets its own MDCAT paper on the same PMDC syllabus, and this is the paper UHS published. The questions are rewritten in our own words, and the answers and explanations are our own working, since UHS published no answer key." />;
}
