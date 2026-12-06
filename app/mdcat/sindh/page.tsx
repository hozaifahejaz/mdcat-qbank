import ProvincePage, { provinceMeta } from "@/components/public/ProvincePage";
import "../../landing-new.css";
import "../../public.css";

export const metadata = provinceMeta("sindh");

export default function Page() {
  return <ProvincePage slug="sindh" />;
}
