"use client";

import { useEffect, useState } from "react";
import AppShell from "@/components/app/AppShell";
import PayLogo, { type Brand } from "@/components/app/PayLogo";
import { formatPhone } from "@/lib/auth";
import { cardOpen, isRenewal, startCardPayment, type Method, methodNames, money, paidItems, type PlanId, plans, renewOff, renewPrice } from "@/lib/billing";
import { site, supportHref } from "@/lib/site";
import type { AccountUser } from "@/lib/user";

export default function CheckoutScreen() {
  return <AppShell title="Checkout">{(user) => <Checkout user={user} />}</AppShell>;
}

const methods: { id: Method; hint: string; brands: Brand[]; steps: string[]; note?: string }[] = [
  {
    id: "jazzcash",
    hint: "Mobile account",
    brands: ["jazzcash"],
    steps: ["Enter your JazzCash number", "Approve the request with your MPIN", "Your plan opens straight away"],
  },
  {
    id: "easypaisa",
    hint: "Mobile account",
    brands: ["easypaisa"],
    steps: ["Enter your Easypaisa number", "Approve the request in the Easypaisa app", "Your plan opens straight away"],
  },
  {
    id: "card",
    hint: "Visa, Mastercard or UnionPay",
    brands: ["visa", "mastercard", "unionpay"],
    steps: ["Enter your card on the secure payment page", "Confirm with the code your bank sends", "Your plan opens straight away"],
    note: "Your card needs online and international payments turned on. Most banking apps have a switch for this.",
  },
  {
    id: "transfer",
    hint: "Any Pakistani bank",
    brands: ["raast"],
    steps: ["Send the total to our Raast ID or IBAN", "Upload a screenshot of the transfer", "We open your plan once it's checked"],
  },
];

const included = paidItems.slice(0, 4);

const icon = {
  tick: <path d="m5 12.5 4.5 4.5L19 7.5" />,
  lock: <><rect x="5" y="11" width="14" height="10" rx="2.5" /><path d="M8 11V8a4 4 0 0 1 8 0v3" /></>,
  bolt: <path d="M13 3 5 13.5h6L10 21l8-10.5h-6z" />,
  receipt: <><path d="M6 3h12v18l-3-2-3 2-3-2-3 2z" /><path d="M9 8h6M9 12h6" /></>,
};
const Icon = ({ d, size = 16 }: { d: keyof typeof icon; size?: number }) => (
  <svg width={size} height={size} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">{icon[d]}</svg>
);

/* /checkout?plan=season|monthly (3 months or 1 month) — the order and the ways to pay. Cards are paid on Whop's payment
   page once card payments are switched on (server/pay.ts); the other ways only show how they will work until they are
   connected, and the pay button stays off for them. */
function Checkout({ user }: { user: AccountUser }) {
  const [planId, setPlanId] = useState<PlanId>("season");
  const [method, setMethod] = useState<Method>("jazzcash");
  const [card, setCard] = useState(false);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");

  useEffect(() => {
    const p = new URLSearchParams(window.location.search).get("plan");
    if (p === "monthly" || p === "season") setPlanId(p);
    cardOpen().then((on) => { setCard(on); if (on) setMethod("card"); });
  }, []);

  const open = site.payments || card;
  // Only cards can be paid here so far.
  const ready = (m: Method) => m === "card" && card;
  async function pay() {
    setBusy(true);
    setError("");
    try {
      window.location.href = await startCardPayment(planId);
    } catch (e) {
      setError(e instanceof Error ? e.message : "The payment page couldn't be opened. Please try again.");
      setBusy(false);
    }
  }

  const plan = plans[planId];
  // Buying while a paid plan is running is a renewal, at the renewal discount.
  const renewing = isRenewal(user.plan);
  const total = renewing ? renewPrice(plan.price) : plan.price;

  return (
    <div className="dgrid checkout">
      <section className="hello page-head">
        <div>
          <a className="link back" href="/pricing">← Plans</a>
          <h1>Checkout</h1>
        </div>
      </section>
      {!open && <p className="demo"><i />Payments aren&apos;t open yet. Nothing can be bought or charged.</p>}

      <div className="cols">
        <section className="dcard panel" aria-labelledby="pay-h">
          <h2 id="pay-h" className="panel-title">{open ? "How would you like to pay?" : "Ways you will be able to pay"}</h2>
          <div className="paylist" role="radiogroup" aria-labelledby="pay-h">
            {methods.map((m) => {
              const on = method === m.id;
              return (
                <div key={m.id} className={`payopt${on ? " on" : ""}`}>
                  <button type="button" role="radio" aria-checked={on} onClick={() => setMethod(m.id)}>
                    <span className="dot" aria-hidden="true" />
                    <span className="payopt-t">
                      <b>{methodNames[m.id]}</b>
                      <span className="muted">{open && !ready(m.id) ? "Opens soon" : m.hint}</span>
                    </span>
                    <span className="payopt-logos">{m.brands.map((b) => <PayLogo key={b} brand={b} />)}</span>
                  </button>
                  {on && open && ready(m.id) && (
                    <>
                      <ol className="paysteps">
                        {m.steps.map((s) => <li key={s}>{s}</li>)}
                      </ol>
                      {m.note && <p className="muted small">{m.note}</p>}
                    </>
                  )}
                </div>
              );
            })}
          </div>
          {open && <ul className="trust">
            <li><Icon d="lock" />Paid on a secure payment page. We never see your card details.</li>
            <li><Icon d="bolt" />Access opens the moment payment clears.</li>
            <li><Icon d="receipt" />Receipt in Plan and billing.</li>
          </ul>}
        </section>

        <aside className="dcard panel summary" aria-labelledby="sum-h">
          <h2 id="sum-h" className="panel-title">Your order</h2>
          <div className="seg" role="radiogroup" aria-label="Plan">
            {(Object.keys(plans) as PlanId[]).map((id) => (
              <button key={id} type="button" role="radio" aria-checked={planId === id} onClick={() => setPlanId(id)}>
                <span className="seg-row">
                  <b>{plans[id].name}</b>
                  {id === "season" && <span className="badge good">Best value</span>}
                </span>
                <span>{money(renewing ? renewPrice(plans[id].price) : plans[id].price)} {plans[id].per}</span>
              </button>
            ))}
          </div>
          <ul className="ticks small-ticks">{included.map((x) => <li key={x}><Icon d="tick" />{x}</li>)}</ul>
          <dl className="sum">
            <div><dt>{plan.name}</dt><dd>{money(plan.price)}</dd></div>
            {renewing && <div className="up"><dt>Renewal, {renewOff}% off</dt><dd>− {money(plan.price - total)}</dd></div>}
            <div className="total"><dt>Total</dt><dd>{money(total)}</dd></div>
          </dl>
          <button type="button" className="dpill dark block" disabled={!ready(method) || busy} onClick={pay}>
            {!open ? "Payments open soon" : !ready(method) ? `${methodNames[method]} opens soon` : busy ? "Opening payment page…" : `Pay ${money(total)}`}
          </button>
          {error && <p className="small" role="alert">{error}</p>}
          <p className="muted small">
            {plan.blurb}. Signed in as {user.phone ? formatPhone(user.phone) : user.email}.
          </p>
          <p className="muted small">
            Questions? <a className="link" href={supportHref}>{site.whatsapp ? "Message us on WhatsApp" : "Contact support"}</a>
          </p>
        </aside>
      </div>
    </div>
  );
}
