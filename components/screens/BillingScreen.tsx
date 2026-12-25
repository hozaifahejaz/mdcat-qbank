"use client";

import { useEffect, useState } from "react";
import AppShell, { AccountTabs, PageHead } from "@/components/app/AppShell";
import { confirmPayment, getReceipts, isRenewal, money, paidWith, payConfig, plansFor, type Receipt, renewOff, renewPrice } from "@/lib/billing";
import { day, fullDay, planNames } from "@/lib/format";
import { site, supportHref } from "@/lib/site";
import { type AccountUser, forgetUser } from "@/lib/user";

export default function BillingScreen() {
  return <AppShell active="/account/billing">{(user) => <Billing user={user} />}</AppShell>;
}

const statusNames: Record<Receipt["status"], { word: string; cls: string }> = {
  paid: { word: "Paid", cls: "good" },
  pending: { word: "Checking", cls: "warn" },
  refunded: { word: "Refunded", cls: "" },
  rejected: { word: "Not accepted", cls: "bad" },
};

/* After paying, Whop sends the student back here with ?payment=pay_...&status=... */
type Back = "checking" | "paid" | "waiting" | "failed" | "sent";
const backWords: Record<Back, string> = {
  checking: "Checking your payment…",
  paid: "Payment received. Your plan is open.",
  waiting: "Your payment is still going through. Your plan opens as soon as it does, usually within a few minutes.",
  failed: "The payment didn't go through, so nothing was charged. You can try again from checkout.",
  sent: "Thank you. We have your screenshot and will check the payment. Your plan opens as soon as it is approved, usually within a few hours.",
};

/* /account/billing — the plan and every payment. */
function Billing({ user }: { user: AccountUser }) {
  const plans = plansFor(user);
  const [receipts, setReceipts] = useState<Receipt[] | null>(null);
  const [card, setCard] = useState(false);
  const [back, setBack] = useState<Back | null>(null);
  useEffect(() => { getReceipts(user).then(setReceipts); }, [user]);
  useEffect(() => { payConfig().then((c) => setCard(c.card || c.transfer)); }, []);

  useEffect(() => {
    const q = new URLSearchParams(window.location.search);
    const payment = q.get("payment");
    if (q.get("sent")) { window.history.replaceState(null, "", window.location.pathname); setBack("sent"); return; }
    if (!payment) return;
    window.history.replaceState(null, "", window.location.pathname);
    if (q.get("status") === "failed" || q.get("status") === "canceled") { setBack("failed"); return; }
    setBack("checking");
    // Ask now, then every few seconds for about a minute, so a payment that clears slowly opens the plan by itself.
    let tries = 0;
    let timer: ReturnType<typeof setTimeout>;
    const ask = () => confirmPayment(payment).then(({ paid }) => paid, () => false).then((paid) => {
      if (paid) {
        // The plan changed: draw the page again with the account as it is now.
        forgetUser();
        window.location.reload();
        return;
      }
      setBack("waiting");
      if (++tries < 12) timer = setTimeout(ask, 5000);
    });
    ask();
    return () => clearTimeout(timer);
  }, []);
  const open = site.payments || card;

  const trial = user.plan === "trial";
  const paid = user.plan !== "free" && !trial;
  // A transfer waiting for its check: nothing more to buy until it is decided, so the student can't pay twice.
  const checking = receipts?.find((r) => r.status === "pending");
  const ended = !paid && !trial && user.endedPlan && user.planEndedAt ? { plan: user.endedPlan, at: user.planEndedAt } : null;
  const renewing = isRenewal(user);
  const cost = (id: "season" | "monthly") => (renewing ? renewPrice(plans[id].price) : plans[id].price);
  return (
    <div className="dgrid">
      <PageHead title="Plan and billing" />
      <AccountTabs active="/account/billing" />
      {back && <p className={back === "failed" ? "note-bad" : "note-good"} role="status">{backWords[back]}</p>}
      {!back && checking && (
        <p className="note-good" role="status">
          Your payment sent on {day(checking.date)} is being checked. Your plan opens as soon as it is approved, usually within a few hours.
        </p>
      )}

      <div className="cols even">
        <section className={`dcard panel plan${paid ? "" : " free"}`} aria-labelledby="plan-h">
          <div className="panel-h">
            <h2 id="plan-h">Your plan</h2>
            <span className={`badge ${paid ? "good" : checking ? "warn" : ""}`}>{paid ? "Active" : checking ? "Checking payment" : trial ? "Trial" : ended ? "Ended" : "Free"}</span>
          </div>
          <p className="plan-name">{ended ? `${planNames[ended.plan]} ended` : planNames[user.plan]}</p>
          <p className="muted">
            {paid
              ? (user.planExpiresAt ? <>Full access until <b>{fullDay(user.planExpiresAt)}</b>. Nothing is charged automatically.</> : "Every question bank, mock and past paper, with no end date.")
              : checking ? <>We are checking your payment of <b>{money(checking.amount)}</b>. Your plan opens as soon as it is approved, so there is nothing more to pay.</>
              : trial && user.planExpiresAt ? <>Full access until <b>{fullDay(user.planExpiresAt)}</b>. After that you keep 100 free questions, and your answers and progress stay.</>
              : ended ? <>Your plan ended on <b>{fullDay(ended.at)}</b>. Your answers and progress are kept, and 100 free questions stay open. Renewing costs {renewOff}% less.</>
              : "100 free questions, one mini mock and every answer explained."}
          </p>
          <div className="hello-ctas">
            {/* Lifetime access (no end date) has nothing to buy, and a payment being checked needs nothing more. */}
            {!paid && !checking && <a className="dpill dark" href="/checkout?plan=season">{renewing ? "Renew 3 months" : "Get 3 months"} · {money(cost("season"))}</a>}
            {!paid && !checking && <a className="dpill light" href="/checkout?plan=monthly">1 month · {money(cost("monthly"))}</a>}
            {paid && renewing && user.planExpiresAt && <a className="dpill dark" href={`/checkout?plan=${user.plan}`}>Renew · {money(cost(user.plan as "season" | "monthly"))}</a>}
          </div>
        </section>

        {open && <section className="dcard panel" aria-labelledby="help-h">
          <h2 id="help-h" className="panel-title">Paid but not showing?</h2>
          <p className="muted">Card payments open your plan straight away. A bank transfer opens it once we have checked your screenshot, usually within a few hours. If yours is taking longer, message us.</p>
          <a className="link" href={site.whatsapp ? supportHref : "/contact?topic=payment"}>Message support</a>
        </section>}
      </div>

      {(open || !!receipts?.length) && <section className="dcard panel" aria-labelledby="rc-h">
        <div className="panel-h"><h2 id="rc-h">Receipts</h2></div>
        {receipts && !receipts.length ? (
          <p className="muted">No payments yet.</p>
        ) : (
          <div className="table-scroll">
            <table className="recent rcpts">
              <thead>
                <tr><th scope="col">Receipt</th><th scope="col">Item</th><th scope="col">Paid with</th><th scope="col">Date</th><th scope="col" className="num">Amount</th><th scope="col">Status</th><th scope="col"><span className="sr">Download</span></th></tr>
              </thead>
              <tbody>
                {(receipts ?? []).map((r) => (
                  <tr key={r.id}>
                    <th scope="row">MP-{r.id.replace(/[^a-z0-9]/gi, "").slice(-6).toUpperCase()}</th>
                    <td>{r.item}</td>
                    <td>{paidWith[r.method] ?? r.method}</td>
                    <td>{day(r.date)}</td>
                    <td className="num"><b>{money(r.amount)}</b></td>
                    <td><span className={`acc ${statusNames[r.status].cls}`}>{statusNames[r.status].word}</span>{r.note && <span className="muted small"> {r.note}</span>}</td>
                    <td className="num">{r.status === "paid" && <button type="button" className="link" onClick={() => window.print()}>Print</button>}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}
      </section>}
    </div>
  );
}
