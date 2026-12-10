import CollegeLists from "@/components/public/CollegeLists";
import { collegePages } from "@/lib/college-pages";
import { pageMeta } from "@/lib/public-meta";
import "../../landing-new.css";
import "../../public.css";

const n = collegePages.filter((c) => c.kind === "public").length;
export const metadata = pageMeta({
  title: "Government Medical Colleges in Pakistan: Full List and Merit",
  description: `All ${n} government MBBS colleges in Pakistan by province, ranked by 2026 closing merit where published, with teaching hospitals and who admits to each.`,
  path: "/medical-colleges/government",
  updated: "2026-12-10",
});

export default function Government() {
  return <CollegeLists sector="public" />;
}
