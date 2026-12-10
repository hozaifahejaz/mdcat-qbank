import { paperSubjectRoute } from "@/components/public/PaperSubject";
import { papers } from "@/lib/public";
import "../../../landing-new.css";
import "../../../public.css";

const r = paperSubjectRoute(papers.find((x) => x.year === 2023)!);
export const dynamicParams = false;
export const generateStaticParams = r.generateStaticParams;
export const generateMetadata = r.generateMetadata;
export default r.Page;
