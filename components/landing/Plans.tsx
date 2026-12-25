import PayLogo from "@/components/app/PayLogo";
import { prices, site } from "@/lib/site";
import { trackPages } from "@/lib/track-pages";

/* The three plans in one joined block (3 months raised in blue) with every way to pay under it. Used by the home page
   and the MDCAT, NUMS and AKU pages; styles are .hm-plans in app/home.css. `href` gives each plan's sign-up link, so an
   exam page can send its visitor in with that exam already picked. */
const page = trackPages.medical;
const rs = (n: number) => n.toLocaleString("en-GB");
const save = Math.round((1 - page.price.three / (page.price.month * 3)) * 100);
const ways = ["visa", "mastercard", "raast", "jazzcash", "easypaisa"] as const;

const Check = () => (
  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12.5l4.5 4.5L19 7.5" /></svg>
);

/* plan: the plan of a student who is signed in (pricing page), so their own plan is named and the buttons go straight
   on instead of through sign-up. */
/* `level`: the plan names' heading level, h2 where the plans sit straight under the page's h1 (/pricing). */
export default function Plans({ href, plan, level = "h3" }: { href: { free: string; month: string; three: string }; plan?: string | null; level?: "h2" | "h3" }) {
  const H = level;
  const yours = (p: string) => (plan === p || (p === "free" && plan === "trial")) && <small className="hm-yours">Your plan</small>;
  return (
    <>
      <div className="hm-plans">
        <div className="hm-plan">
          <H>Free{yours("free")}</H>
          <div className="hm-price"><small>Rs</small>0</div>
          <p>Try it first.</p>
          <a className="x3-btn hm-ghost" href={href.free}>{plan ? "Open the app" : "Start free"}</a>
          <ul>
            <li><Check />7 days of full access</li>
            <li><Check />Then 100 free questions</li>
            <li><Check />One mini mock</li>
            <li><Check />Every answer explained</li>
          </ul>
        </div>
        <div className="hm-plan">
          <H>1 month{yours("monthly")}</H>
          <div className="hm-price"><small>Rs</small>{rs(page.price.month)}</div>
          <p>A last push before the paper.</p>
          <a className="x3-btn x3-dark" href={href.month}>{plan === "monthly" ? "Renew 1 month" : "Get 1 month"}</a>
          <ul>
            <li><Check />Every bank and mock</li>
            <li><Check />30 days of full access</li>
            <li><Check />Renew for {prices.renewOff}% less</li>
          </ul>
        </div>
        <div className="hm-plan best">
          <H>3 months{yours("season")}</H>
          <div className="hm-price"><small>Rs</small>{rs(page.price.three)}</div>
          <p>Rs {rs(Math.round(page.price.three / 3))} a month{save > 0 ? `, ${save}% less` : ""}.</p>
          <a className="x3-btn x3-blue" href={href.three}>{plan === "season" ? "Renew 3 months" : "Get 3 months"}</a>
          <ul>
            {page.perks.map((p) => <li key={p}><Check />{p}</li>)}
          </ul>
        </div>
      </div>
      {site.payments ? (
        <div className="hm-ways">
          <p>Pay by card or bank transfer (from any bank app, Raast, JazzCash or Easypaisa)</p>
          <div>{ways.map((b) => <PayLogo key={b} brand={b} />)}</div>
        </div>
      ) : <p className="hm-pay">Payments open soon. The free questions are open now.</p>}
    </>
  );
}
