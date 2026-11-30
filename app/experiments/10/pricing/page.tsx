import I from "@/components/experiment10/I";
import { Bar, End, Faq, Foot, Head, Prices } from "@/components/experiment10/Public";
import { prices } from "@/lib/site";

/* Experiment 10, pricing: three prices, what every plan has, how to pay, and the money questions. */
const INCLUDES = [
  { icon: "book", t: "The whole bank", d: "Every chapter of every subject." },
  { icon: "clock", t: "Full mocks", d: "The real length, mix and clock." },
  { icon: "paper", t: "Past papers", d: "Rewritten in our own words." },
  { icon: "redo", t: "Your mistakes", d: "Saved to try again later." },
  { icon: "target", t: "Three tests", d: "PMDC MDCAT, NUMS and AKU." },
  { icon: "progress", t: "Your progress", d: "Marks by subject and chapter." },
];
const faqs = [
  { q: "How do I pay?", a: "JazzCash, Easypaisa, a debit or credit card, or a bank transfer." },
  { q: "Will I be charged again automatically?", a: `No. Every plan is one payment. When it ends you can renew for ${prices.renewOff}% less, or not.` },
  { q: "Can I try before I pay?", a: "Yes. 100 questions and one mini mock are free, with no card needed." },
  { q: "Can I get a refund?", a: "Yes, within the terms of the refund policy. Write to us and we'll sort it out." },
];

export default function Pricing() {
  return (
    <div className="l10">
      <Bar at="pricing" />
      <main>
        <Head title="Simple pricing" lead="One price for MDCAT, NUMS and AKU together. Nothing renews by itself." />
        <section className="s10 s10-tight">
          <div className="w10"><Prices /></div>
        </section>

        <section className="s10">
          <div className="w10">
            <h2 className="h10">Every paid plan has</h2>
            <ul className="inc10">
              {INCLUDES.map((x) => (
                <li key={x.t}><span><I n={x.icon} size={20} /></span><div><b>{x.t}</b><small>{x.d}</small></div></li>
              ))}
            </ul>
            <div className="pay10">
              <small>Pay with</small>
              <span style={{ color: "#d7262f" }}><b>JC</b>JazzCash</span>
              <span style={{ color: "#1ba94c" }}><b>ep</b>Easypaisa</span>
              <span><I n="card" size={16} />Card</span>
              <span><I n="book" size={16} />Bank transfer</span>
            </div>
          </div>
        </section>

        <Faq items={faqs} />
        <End />
      </main>
      <Foot />
    </div>
  );
}
