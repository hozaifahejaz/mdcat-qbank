"use client";

import { useEffect, useRef, useState } from "react";
import AppShell from "@/components/app/AppShell";
import PayLogo, { type Brand } from "@/components/app/PayLogo";
import { formatPhone } from "@/lib/auth";
import { getTransferInfo, isRenewal, type Method, methodNames, money, paidItemsFor, payConfig, type PlanId, plansFor, renewOff, renewPrice, sendTransfer, shrinkPicture, startCardPayment, type TransferInfo, type Via, vias } from "@/lib/billing";
import { friendlyError } from "@/lib/auth";
import { site, supportHref } from "@/lib/site";
import type { AccountUser } from "@/lib/user";

export default function CheckoutScreen() {
  return <AppShell title="Checkout">{(user) => <Checkout user={user} />}</AppShell>;
}

const methods: { id: Method; hint: string; brands: Brand[] }[] = [
  { id: "card", hint: "Visa or Mastercard, opens straight away", brands: ["visa", "mastercard"] },
  { id: "transfer", hint: "Send from any bank app or wallet, then upload the screenshot", brands: ["raast", "jazzcash", "easypaisa"] },
];


const icon = {
  tick: <path d="m5 12.5 4.5 4.5L19 7.5" />,
  lock: <><rect x="5" y="11" width="14" height="10" rx="2.5" /><path d="M8 11V8a4 4 0 0 1 8 0v3" /></>,
  bolt: <path d="M13 3 5 13.5h6L10 21l8-10.5h-6z" />,
  receipt: <><path d="M6 3h12v18l-3-2-3 2-3-2-3 2z" /><path d="M9 8h6M9 12h6" /></>,
  up: <><path d="M12 16V5M7.5 9.5 12 5l4.5 4.5" /><path d="M5 19h14" /></>,
};
const Icon = ({ d, size = 16 }: { d: keyof typeof icon; size?: number }) => (
  <svg width={size} height={size} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">{icon[d]}</svg>
);

/* One line of the bank account with a button that copies it. */
function CopyRow({ label, value }: { label: string; value: string }) {
  const [done, setDone] = useState(false);
  if (!value) return null;
  const copy = () => navigator.clipboard?.writeText(value).then(() => { setDone(true); setTimeout(() => setDone(false), 1600); }, () => {});
  return (
    <div className="bank-row">
      <dt>{label}</dt>
      <dd>{value}</dd>
      <button type="button" className="dpill light small" onClick={copy} aria-label={`Copy ${label.toLowerCase()}`}>{done ? "Copied" : "Copy"}</button>
    </div>
  );
}

/* /checkout?plan=season|monthly (3 months or 1 month) — the order and the ways to pay. A card is paid on Whop's
   payment page (server/pay.ts) and opens the plan at once. A transfer goes to our bank account from any bank app,
   Raast, JazzCash or Easypaisa: the student uploads the screenshot here and the plan opens when an admin approves it
   on /admin/payments. Each way shows only when it is switched on. */
function Checkout({ user }: { user: AccountUser }) {
  // Doctors pay per exam (lib/prices.ts); everyone else the pre-medical prices.
  const plans = plansFor(user);
  const included = paidItemsFor(user);
  const [planId, setPlanId] = useState<PlanId>("season");
  const [ways, setWays] = useState<{ card: boolean; transfer: boolean; failed?: boolean } | null>(null);
  const [method, setMethod] = useState<Method>("card");
  const [info, setInfo] = useState<TransferInfo | null>(null);
  const [via, setVia] = useState<Via>("bank");
  const [reference, setReference] = useState("");
  const [proof, setProof] = useState("");
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");
  const file = useRef<HTMLInputElement>(null);

  useEffect(() => {
    const p = new URLSearchParams(window.location.search).get("plan");
    if (p === "monthly" || p === "season") setPlanId(p);
    load();
  }, []); // eslint-disable-line react-hooks/exhaustive-deps
  function load(fresh = false) {
    setWays(null);
    setError("");
    payConfig(fresh).then((c) => {
      setWays(c);
      if (!c.card && c.transfer) setMethod("transfer");
      if (c.transfer) getTransferInfo().then(setInfo, (e) => setError(friendlyError(e)));
    });
  }

  const plan = plans[planId];
  // Buying while a paid plan is running, or after one has ended, is a renewal, at the renewal discount.
  const renewing = isRenewal(user);
  const total = renewing ? renewPrice(plan.price) : plan.price;
  const lifetime = user.plan !== "free" && !user.planExpiresAt;
  const open = !!ways && (ways.card || ways.transfer);
  const shown = methods.filter((m) => ways?.[m.id]);

  async function payCard() {
    setBusy(true);
    setError("");
    try {
      window.location.href = await startCardPayment(planId);
    } catch (e) {
      setError(e instanceof Error ? e.message : "The payment page couldn't be opened. Please try again.");
      setBusy(false);
    }
  }

  async function pick(e: React.ChangeEvent<HTMLInputElement>) {
    const f = e.target.files?.[0];
    if (!f) return;
    setError("");
    if (f.type === "application/pdf") { setProof(""); setError("A PDF can't be added here. Please take a screenshot of the receipt and add that."); return; }
    try {
      setProof(await shrinkPicture(f));
    } catch (err) {
      setProof("");
      setError(err instanceof Error ? err.message : "That picture couldn't be read. Please try another.");
    }
  }

  async function send() {
    if (!proof) { setError("Add the screenshot of your payment first."); return; }
    setBusy(true);
    setError("");
    try {
      await sendTransfer({ plan: planId, via, reference, proof });
      window.location.href = "/account/billing?sent=1";
    } catch (e) {
      setError(friendlyError(e));
      setBusy(false);
    }
  }

  if (lifetime) {
    return (
      <div className="dgrid checkout">
        <section className="hello page-head"><div><h1>Checkout</h1></div></section>
        <section className="dcard panel">
          <p>Your account already has full access, so there is nothing to buy.</p>
          <div><a className="dpill dark" href="/practice">Create a test</a></div>
        </section>
      </div>
    );
  }

  return (
    <div className="dgrid checkout">
      <section className="hello page-head">
        <div>
          <a className="link back" href="/pricing">← Plans</a>
          <h1>Checkout</h1>
        </div>
      </section>
      {ways?.failed && (
        <div className="note-bad" role="alert">
          We couldn&apos;t load the ways to pay. Check your connection and try again.{" "}
          <button type="button" className="link" onClick={() => load(true)}>Try again</button>
        </div>
      )}
      {!!info?.waiting && (
        <p className="note-good" role="status">We are already checking a payment from you. Your plan opens as soon as it is approved, so there is no need to pay again. <a className="link" href="/account/billing">See your plan</a></p>
      )}
      {ways && !ways.failed && !open && (
        <p className="demo"><i /><span>Payments are paused for a short while. <a className="link" href={supportHref}>Message support</a> and we&apos;ll open your plan by hand.</span></p>
      )}

      <div className="cols">
        {(!ways || open) && <section className="dcard panel" aria-labelledby="pay-h">
          {/* On phones the order card comes last, so the plan is picked here first. */}
          <div className="plan-top seg" role="radiogroup" aria-label="Plan">
            {(Object.keys(plans) as PlanId[]).map((id) => (
              <button key={id} type="button" role="radio" aria-checked={planId === id} onClick={() => setPlanId(id)}>
                <span className="seg-row"><b>{plans[id].name}</b></span>
                <span>{money(renewing ? renewPrice(plans[id].price) : plans[id].price)} {plans[id].per}</span>
              </button>
            ))}
          </div>
          <h2 id="pay-h" className="panel-title">How would you like to pay?</h2>
          {!ways && <div className="sk" style={{ height: 160 }} />}
          <div className="paylist" role="radiogroup" aria-labelledby="pay-h">
            {shown.map((m) => {
              const on = method === m.id;
              return (
                <div key={m.id} className={`payopt${on ? " on" : ""}`}>
                  <button type="button" role="radio" aria-checked={on} onClick={() => { setMethod(m.id); setError(""); }}>
                    <span className="dot" aria-hidden="true" />
                    <span className="payopt-t">
                      <b>{methodNames[m.id]}</b>
                      <span className="muted">{m.hint}</span>
                    </span>
                    <span className="payopt-logos">{m.brands.map((b) => <PayLogo key={b} brand={b} size="sm" />)}</span>
                  </button>

                  {on && m.id === "card" && (
                    <div className="paybody">
                      <p className="note-warn">Turn on <b>online payments</b> and <b>international payments</b> for your card in your bank app first. Most Pakistani debit cards are blocked from both until you do.</p>
                    </div>
                  )}

                  {on && m.id === "transfer" && (
                    <div className="paybody">
                      <ol className="paynum">
                        <li>
                          <b>Send {money(info?.amounts[planId] ?? total)} to this account</b>
                          <span className="muted small">From any bank app or Raast. In JazzCash or Easypaisa, choose &ldquo;Bank transfer&rdquo;.</span>
                          {info ? (
                            <dl className="bank">
                              <CopyRow label="Bank" value={info.account.bank} />
                              <CopyRow label="Account title" value={info.account.title} />
                              <CopyRow label="Account number" value={info.account.number} />
                              <CopyRow label="IBAN" value={info.account.iban} />
                            </dl>
                          ) : <div className="sk" style={{ height: 150 }} />}
                        </li>
                        <li>
                          <b>Upload the screenshot</b>
                          <span className="muted small">The screen your app shows after the payment, with the amount and time. A screenshot or photo, not a PDF: if your bank sent a PDF receipt, take a screenshot of it.</span>
                          <input ref={file} id="proof-file" type="file" accept="image/*" className="sr" onChange={pick} />
                          {proof ? (
                            <div className="proof">
                              {/* eslint-disable-next-line @next/next/no-img-element */}
                              <img src={proof} alt="Your payment screenshot" />
                              <button type="button" className="dpill light small" onClick={() => file.current?.click()}>Change picture</button>
                            </div>
                          ) : (
                            <button type="button" className="drop" onClick={() => file.current?.click()}><Icon d="up" size={20} />Choose a screenshot</button>
                          )}
                        </li>
                        <li>
                          <b>Tell us how you sent it</b>
                          <div className="chips" role="group" aria-label="Sent with">
                            {vias.map((v) => <button key={v.id} type="button" aria-pressed={via === v.id} className="chip" onClick={() => setVia(v.id)}>{v.name}</button>)}
                          </div>
                          <label className="fld">
                            <span>Transaction ID or sender name (optional)</span>
                            <input id="proof-ref" value={reference} maxLength={80} onChange={(e) => setReference(e.target.value)} />
                          </label>
                        </li>
                      </ol>
                    </div>
                  )}
                </div>
              );
            })}
          </div>
        </section>}

        <aside className="dcard panel summary" aria-labelledby="sum-h">
          <h2 id="sum-h" className="panel-title">Your order</h2>
          <div className="seg" role="radiogroup" aria-label="Plan">
            {(Object.keys(plans) as PlanId[]).map((id) => (
              <button key={id} type="button" role="radio" aria-checked={planId === id} onClick={() => setPlanId(id)}>
                <span className="seg-row">
                  <b>{plans[id].name}</b>
                  {id === "season" && <span className="tag-plain">Best value</span>}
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
          {open && method === "card" && ways?.card && (
            <div className="sum-pay">
              <button type="button" className="dpill dark block" disabled={busy} onClick={payCard}>{busy ? "Opening payment page…" : `Pay ${money(total)} by card`}</button>
              <p className="muted small">You pay on a secure payment page. We never see your card details. Your plan opens the moment the payment clears.</p>
            </div>
          )}
          {open && method === "transfer" && ways?.transfer && (
            <div className="sum-pay">
              <button type="button" className="dpill dark block" disabled={busy || !info} onClick={send}>{busy ? "Sending…" : `I've sent ${money(info?.amounts[planId] ?? total)}`}</button>
              <p className="muted small">We check every payment by hand. Your plan opens as soon as yours is approved, usually within a few hours.</p>
            </div>
          )}
          {error && <p className="note-bad" role="alert">{error}</p>}
          <p className="muted small">
            By paying you agree to the <a className="link" href="/terms">terms</a> and <a className="link" href="/refunds">refund policy</a>.
          </p>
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
