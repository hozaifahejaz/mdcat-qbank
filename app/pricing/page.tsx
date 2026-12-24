import type { Metadata } from "next";
import { plainMeta } from "@/lib/public-meta";
import PricingScreen from "@/components/screens/PricingScreen";
import { plans } from "@/lib/billing";
import { abs, ld } from "@/lib/public";
import { site } from "@/lib/site";
import "@/app/landing-new.css";
import "@/app/landing-hero.css";
import "@/app/landing-areas.css";
import "@/app/home.css";

export const metadata: Metadata = plainMeta("Pricing", "Start free with 7 days of full access, then 100 questions. A 1-month or 3-month plan opens the full MDCAT, NUMS and AKU question bank, mocks and past papers. One payment.", "/pricing");

/* The plans in the form search engines read, so the price can show beside the result. */
const offers = {
  "@context": "https://schema.org",
  "@type": "Product",
  name: `${site.name} question bank`,
  description: "Full access to the MDCAT, NUMS and AKU question banks, timed mocks and past papers for 1 month or 3 months, as one payment with no automatic charges.",
  brand: { "@type": "Brand", name: site.name },
  image: abs("/og/home.jpg"),
  offers: [plans.season, plans.monthly].map((p) => ({
    "@type": "Offer", name: p.name, price: String(p.price), priceCurrency: "PKR", url: abs("/pricing"),
    availability: site.payments ? "https://schema.org/InStock" : "https://schema.org/PreOrder",
  })),
};

export default function Page() {
  return (
    <>
      <PricingScreen />
      <script type="application/ld+json" dangerouslySetInnerHTML={ld(offers)} />
    </>
  );
}
