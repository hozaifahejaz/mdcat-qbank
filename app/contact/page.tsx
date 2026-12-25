import ContactForm from "@/components/support/ContactForm";
import SupportFrame from "@/components/support/SupportFrame";
import { pageMeta } from "@/lib/public-meta";
import { site } from "@/lib/site";
import { TICKET_EMAILS } from "@/lib/support";
import "@/app/auth.css";
import "@/app/dashboard.css";
import "@/app/app.css";
import "@/app/landing-new.css";
import "@/app/public.css";

export const metadata = pageMeta({
  title: "Contact Us",
  description: `Questions about your ${site.name} account, the free trial, payments or a question in the bank? Send us a message and read our answer on your ticket page.`,
  path: "/contact",
});

export default function Page() {
  return (
    <SupportFrame>
      <h1>Contact us</h1>
      <p className="lede-sm">Questions about your account, payments or a question in the bank? Send us a message and we&apos;ll reply {TICKET_EMAILS ? "by email, usually within one working day" : "on your ticket page"}.</p>
      <ContactForm />
      <hr />
      <h2>Quick answers</h2>
      <ul>
        <li><a href="/pricing">Plans, prices and the free trial</a>: what each plan opens and how the 7 free days work.</li>
        <li><a href="/refunds">Refunds</a>: when you can get your money back and how long it takes.</li>
        <li><a href="/terms">Terms</a>: devices, sharing an account and how plans end.</li>
        <li>A wrong answer or a typo in a question: press <b>Report a problem</b> under the question, so we see exactly which one.</li>
      </ul>
      <hr />
      <p className="muted small">You can also email <a href={`mailto:${site.supportEmail}`}>{site.supportEmail}</a>.</p>
    </SupportFrame>
  );
}
