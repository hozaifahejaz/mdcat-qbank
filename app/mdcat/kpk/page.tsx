import ProvincePage, { provinceMeta } from "@/components/public/ProvincePage";
import "../../landing-new.css";
import "../../public.css";

export const metadata = provinceMeta("kpk");

export default function Page() {
  return <ProvincePage slug="kpk" />;
}
