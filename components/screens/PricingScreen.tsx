"use client";

import { useEffect, useState } from "react";
import Plans from "@/components/landing/Plans";
import { PublicFooter, PublicNav } from "@/components/public/Frame";
import { site } from "@/lib/site";
import { lastUser } from "@/lib/user";

const buy = (plan: string) => `/signup?next=${encodeURIComponent(`/checkout?plan=${plan}`)}`;

/* /pricing — public. The very same plan block as the home page's pricing section (components/landing/Plans.tsx), so
   the two can never say different things. */
export default function PricingScreen() {
  // A student who is already signed in (the account as this browser last saw it) gets a way back in, not "Sign in".
  // Signed in, the buttons go straight to the app or to checkout, and the plan the student holds is named.
  const [inside, setInside] = useState(false);
  const [plan, setPlan] = useState<string | null>(null);
  useEffect(() => {
    const u = lastUser();
    setInside(!!u);
    // The free trial is still the free plan here: it has no plan of its own to buy or renew.
    if (u) setPlan(u.plan === "trial" || (u.plan !== "free" && u.planExpiresAt && new Date(u.planExpiresAt).getTime() < Date.now()) ? "free" : u.plan);
  }, []);
  return (
    <div className="x3 x4 x8 hm">
      <PublicNav inside={inside} />
      <main>
        <section className="x3-sec hm-pricing">
          <div className="x3-wrap">
            <div className="x3-head">
              <h1>Pricing</h1>
              <p>One payment, no automatic charges.{site.payments ? "" : " Payments open soon."}</p>
            </div>
            {plan === "bundle" && <p className="hm-pay">Your account has full access, so there is nothing to buy.</p>}
            <Plans level="h2" plan={plan} href={inside ? { free: "/dashboard", month: "/checkout?plan=monthly", three: "/checkout?plan=season" } : { free: "/signup", month: buy("monthly"), three: buy("season") }} />
          </div>
        </section>
      </main>
      <PublicFooter />
    </div>
  );
}
