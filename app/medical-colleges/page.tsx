import CollegeLists from "@/components/public/CollegeLists";
import { collegePages } from "@/lib/college-pages";
import { pageMeta } from "@/lib/public-meta";
import "../landing-new.css";
import "../public.css";

const gov = collegePages.filter((c) => c.kind === "public").length;
export const metadata = pageMeta({
  title: "Medical Colleges in Pakistan 2026: List, Merit and Top 10",
  description: `All ${collegePages.length} MBBS colleges in Pakistan on PMDC's list, ${gov} government and ${collegePages.length - gov} private: the top 10 by 2026 closing merit, then every college by province and city.`,
  path: "/medical-colleges",
  updated: "2026-12-10",
});

export default function AllColleges() {
  return <CollegeLists />;
}
