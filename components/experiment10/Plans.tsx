"use client";

import { useEffect, useState } from "react";
import Logo from "@/components/Logo";
import { B, price } from "./data";
import I from "./I";

/* Paying on one screen: the plan, how to pay, and the total beside them. */
const PLANS = [
  { id: "monthly", name: "1 month", price: price.monthly, note: "30 days" },
  { id: "season", name: "3 months", price: price.three, note: "90 days · Rs. 666 a month", best: true },
];
const METHODS = [
  { id: "jazzcash", name: "JazzCash", mark: "JC", c: "#d7262f" },
  { id: "easypaisa", name: "Easypaisa", mark: "ep", c: "#1ba94c" },
  { id: "card", name: "Debit or credit card", icon: "card" },
  { id: "transfer", name: "Bank transfer or Raast", icon: "book" },
];

export default function Plans() {
  const [plan, setPlan] = useState("season");
  const [method, setMethod] = useState("jazzcash");
  const [paid, setPaid] = useState(false);
  useEffect(() => {
    const p = new URLSearchParams(location.search).get("plan");
    if (p === "monthly" || p === "season") setPlan(p);
  }, []);
  const chosen = PLANS.find((p) => p.id === plan)!;

  return (
    <div className="pl10">
      <header className="pl10-top">
        <a className="pl10-back" href={`${B}/home`}><I n="back" size={18} />Back</a>
        <Logo href={`${B}/home`} size={22} />
        <span />
      </header>

      {paid ? (
        <main className="pl10-done">
          <div className="st10-badge"><I n="check" size={30} w={2.6} /></div>
          <h1>You&apos;re in</h1>
          <p className="st10-sub">The whole bank, every mock and every past paper are open for {chosen.note.split(" ·")[0]}. A receipt is on its way to your email.</p>
          <a className="b10 b10-blue b10-big" href={`${B}/home`}>Start practicing<I n="arrow" size={18} w={2.2} /></a>
        </main>
      ) : (
        <main className="pl10-body">
          <div className="pl10-main">
            <h1>Open the whole bank</h1>
            <p className="st10-sub">PMDC MDCAT, with NUMS and AKU included. No automatic charges.</p>

            <p className="bd10-label">Plan</p>
            <div className="pl10-plans" role="radiogroup" aria-label="Plan">
              {PLANS.map((p) => (
                <button key={p.id} type="button" role="radio" aria-checked={plan === p.id} className={plan === p.id ? "pl10-plan on" : "pl10-plan"} onClick={() => setPlan(p.id)}>
                  <span className="pl10-radio" />
                  <span className="pl10-pname"><b>{p.name}</b><small>{p.note}</small></span>
                  {p.best && <em>Best value</em>}
                  <span className="pl10-pprice">Rs. {p.price}</span>
                </button>
              ))}
            </div>

            <p className="bd10-label">Pay with</p>
            <div className="pl10-methods" role="radiogroup" aria-label="Pay with">
              {METHODS.map((m) => (
                <button key={m.id} type="button" role="radio" aria-checked={method === m.id} className={method === m.id ? "pl10-m on" : "pl10-m"} onClick={() => setMethod(m.id)}>
                  <span className="pl10-radio" />
                  <span className="pl10-mark" style={m.c ? { color: m.c } : undefined}>{m.mark ? <b>{m.mark}</b> : <I n={m.icon!} size={18} />}</span>
                  <span>{m.name}</span>
                </button>
              ))}
            </div>
          </div>

          <aside className="pl10-sum">
            <div className="c10">
              <p className="pl10-line"><span>PMDC MDCAT · {chosen.name}</span><b>Rs. {chosen.price}</b></p>
              <p className="pl10-line mute"><span>NUMS and AKU banks</span><b>Included</b></p>
              <hr />
              <p className="pl10-line total"><span>Total</span><b>Rs. {chosen.price}</b></p>
              <button type="button" className="b10 b10-blue b10-big pl10-pay" onClick={() => { setPaid(true); window.scrollTo(0, 0); }}>Pay Rs. {chosen.price}</button>
              <p className="pl10-small">Renew later for 25% less. Questions? <a href="/contact">Contact us</a>.</p>
            </div>
          </aside>
        </main>
      )}
    </div>
  );
}
