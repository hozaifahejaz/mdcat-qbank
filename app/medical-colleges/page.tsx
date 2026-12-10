import CollegeLists from "@/components/public/CollegeLists";
import { collegePages } from "@/lib/college-pages";
import { pageMeta } from "@/lib/public-meta";
import "../landing-new.css";
import "../public.css";

const gov = collegePages.filter((c) => c.kind === "public").length;
export const metadata = pageMeta({
  title: "Medical Colleges in Pakistan: All Government and Private",
  description: `All ${collegePages.length} MBBS colleges in Pakistan on PMDC's list, ${gov} government and ${collegePages.length - gov} private, by province and city, with closing merit, teaching hospitals and seats.`,
  path: "/medical-colleges",
  updated: "2026-12-10",
});

export default function AllColleges() {
  return <CollegeLists />;
}
