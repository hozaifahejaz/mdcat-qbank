import Contact from "@/components/experiment10/Contact";
import I from "@/components/experiment10/I";
import { B } from "@/components/experiment10/data";
import { Bar, Foot, Head } from "@/components/experiment10/Public";
import { site } from "@/lib/site";

/* Experiment 10, contact: the form, and beside it the two other ways to get an answer. */
export default function ContactPage() {
  return (
    <div className="l10">
      <Bar />
      <main>
        <Head title="Contact us" lead="Questions about your account, paying or a question in the bank? We usually reply within one working day." />
        <section className="s10 s10-tight">
          <div className="w10 ct10">
            <Contact />
            <aside className="ct10-side">
              <a className="c10 ct10-link" href={`mailto:${site.supportEmail}`}><span><I n="help" size={20} /></span><div><b>Email us</b><small>{site.supportEmail}</small></div></a>
              <a className="c10 ct10-link" href={`${B}/guides`}><span><I n="book" size={20} /></span><div><b>Read the guides</b><small>Study plans and how the tests differ</small></div></a>
              <a className="c10 ct10-link" href={`${B}/pricing`}><span><I n="card" size={20} /></span><div><b>Pricing and paying</b><small>Plans, payment methods and refunds</small></div></a>
            </aside>
          </div>
        </section>
      </main>
      <Foot />
    </div>
  );
}
