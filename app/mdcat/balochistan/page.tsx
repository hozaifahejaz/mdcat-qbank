import ProvincePage, { provinceMeta } from "@/components/public/ProvincePage";
import "../../landing-new.css";
import "../../public.css";

export const metadata = provinceMeta("balochistan");

export default function Page() {
  return <ProvincePage slug="balochistan" />;
}
