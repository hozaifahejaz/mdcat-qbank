import { paperSubjectRoute } from "@/components/public/PaperSubject";
import { boards } from "@/lib/public";
import "../../../landing-new.css";
import "../../../public.css";

const r = paperSubjectRoute(boards.find((x) => x.body === "SZABMU" && x.year === 2026)!);
export const dynamicParams = false;
export const generateStaticParams = r.generateStaticParams;
export const generateMetadata = r.generateMetadata;
export default r.Page;
