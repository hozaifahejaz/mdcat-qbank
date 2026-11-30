import type { Metadata } from "next";
import { site } from "@/lib/site";
import "./exp10.css";

/* Experiment 10: the whole site rethought for simplicity, from the first visit to paying. Every screen lives under
   /experiments/10 with example data; nothing here is linked from the live site, and search engines are kept out. */
export const metadata: Metadata = { title: `Experiment 10 · ${site.name}`, robots: { index: false, follow: false } };

export default function Layout({ children }: { children: React.ReactNode }) {
  return <div className="x10">{children}</div>;
}
