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
  const [inside, setInside] = useState(false);
  useEffect(() => { setInside(!!lastUser()); }, []);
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
            <Plans href={{ free: "/signup", month: buy("monthly"), three: buy("season") }} />
          </div>
        </section>
      </main>
      <PublicFooter />
    </div>
  );
}
