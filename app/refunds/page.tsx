import type { Metadata } from "next";
import { plainMeta } from "@/lib/public-meta";
import LegalPage from "@/components/LegalPage";
import { site } from "@/lib/site";
import "@/app/auth.css";
import "@/app/dashboard.css";
import "@/app/app.css";
import "@/app/landing-new.css";
import "@/app/public.css";

export const metadata: Metadata = plainMeta("Refunds", "A full refund within 7 days of paying if you have opened fewer than 100 questions, plus double charges and plans that never opened. How to ask.", "/refunds");

export default function Page() {
  return (
    <LegalPage title="Refund policy" updated="25 December 2026">
      <p>We want you to be sure before you pay, which is why every new account gets 7 days of full access free, with no card, before you decide. The free week costs nothing, so there is nothing to refund for it. If a paid plan still isn&apos;t right for you, here is when you can get your money back.</p>

      <h2>When you can get a refund</h2>
      <ul>
        <li><b>Within 7 days:</b> a full refund if you ask within 7 days of paying and have opened fewer than 100 questions since paying.</li>
        <li><b>Paid twice:</b> if you were charged twice for the same plan, we refund the extra payment in full.</li>
        <li><b>Paid but no access:</b> if your payment went through but your plan didn&apos;t unlock and we can&apos;t fix it, we refund you in full.</li>
      </ul>

      <h2>When we can&apos;t refund</h2>
      <ul>
        <li>After 7 days, or once you&apos;ve opened 100 or more questions since paying.</li>
        <li>If the account was closed for breaking our <a href="/terms">Terms</a>, such as sharing content or the account.</li>
      </ul>

      <h2>How to ask</h2>
      <p><a href="/contact?topic=payment">Send us a message</a> (topic: Payments and plans) from the email on your account, with the date you paid and how you paid. We answer on your ticket page.</p>
      <p>Approved refunds go back to the card or account you paid from within 14 working days: to your card for a card payment, or to the bank, JazzCash or Easypaisa account you sent a transfer from. Your plan ends when the refund is made.</p>
    </LegalPage>
  );
}
