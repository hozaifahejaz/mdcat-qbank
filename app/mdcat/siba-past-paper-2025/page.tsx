import PaperPage, { paperMeta } from "@/components/public/PaperPage";
import { boards } from "@/lib/public";
import "../../landing-new.css";
import "../../public.css";

const p = boards.find((x) => x.body === "SIBA" && x.year === 2025)!;

export const metadata = paperMeta(p);

export default function Paper() {
  return <PaperPage p={p} note="Each province sets its own MDCAT paper on the same PMDC syllabus, and this is the paper SIBA Testing Services (Sukkur IBA University) set in 2025 for Sindh. The questions are rewritten in our own words, and the explanations are our own working. We checked our answers against the key SIBA Testing Services issued, and where a question in the paper was unclear we made it unambiguous." />;
}
