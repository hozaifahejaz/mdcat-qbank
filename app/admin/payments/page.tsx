import type { Metadata } from "next";
import { PaymentsPage } from "@/components/admin/pages";
import { site } from "@/lib/site";

export const metadata: Metadata = { title: `Payments · Admin · ${site.name}`, robots: { index: false } };

export default function Page() {
  return <PaymentsPage />;
}
