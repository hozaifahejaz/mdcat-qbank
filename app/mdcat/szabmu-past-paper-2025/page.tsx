import PaperPage, { paperMeta } from "@/components/public/PaperPage";
import { boards } from "@/lib/public";
import "../../landing-new.css";
import "../../public.css";

const p = boards.find((x) => x.body === "SZABMU" && x.year === 2025)!;

export const metadata = paperMeta(p);

export default function Paper() {
  return <PaperPage p={p} note="Each province sets its own MDCAT paper on the same PMDC syllabus, and this is the paper Shaheed Zulfiqar Ali Bhutto Medical University set in 2025 for Islamabad, Azad Kashmir and Gilgit-Baltistan. The questions are rewritten in our own words, and the explanations are our own working. We checked our answers against the key SZABMU issued, and where a question in the paper was unclear we made it unambiguous." />;
}
