import CollegeLists from "@/components/public/CollegeLists";
import { collegePages } from "@/lib/college-pages";
import { pageMeta } from "@/lib/public-meta";
import "../../landing-new.css";
import "../../public.css";

const n = collegePages.filter((c) => c.kind === "private").length;
export const metadata = pageMeta({
  title: "Private Medical Colleges in Pakistan: List, Merit and Seats",
  description: `All ${n} private MBBS colleges in Pakistan by province, with MBBS seats, teaching hospitals and the 2026 closing merit of Punjab's private colleges.`,
  path: "/medical-colleges/private",
  updated: "2026-12-10",
});

export default function Private() {
  return <CollegeLists sector="private" />;
}
