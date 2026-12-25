"use client";

import { Markhor } from "@/components/Logo";
import type { TrackId } from "@/lib/catalogue";
import { trackPages } from "@/lib/track-pages";
import { useArea } from "@/components/experiment4/ExamState";
import { startHref } from "@/lib/exams";
import { tracks } from "@/lib/catalogue";

/* With only one area on the site (lib/on-site.ts) there is no other area to price apart from it. */
const single = tracks.length < 2;
import { prices } from "@/lib/site";

/* Pricing for landing experiment 8, taken from experiment 7: the three plans (Free, 1 month, then 3 months as the one to pick),
   priced for the one area picked in the hero. No area chips here (Huzaifa 2026-11-21): to see another area's prices,
   pick it in the hero. */

const rs = (n: number) => n.toLocaleString("en-GB");
const Check = () => (
  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12.5l4.5 4.5L19 7.5" /></svg>
);

/* soon: on the live landing an area with no open test shows a "coming soon" card in place of its plans. */
export default function Pricing({ payments, soon = false }: { payments: boolean; soon?: boolean }) {
  const { area, fixed } = useArea();
  const id = area.id as TrackId;
  const page = trackPages[id];
  const { month, three } = page.price;
  const save = Math.round((1 - three / (month * 3)) * 100);
  const later = soon && !area.exams.some((e) => e.live);
  return (
    <section id="pricing" className="x3-sec">
      <div className="x3-wrap">
        <div className="x3-head">
          <h2>Pricing</h2>
        </div>
        {later ? (
          <div className="x3-card x8-later" key={id}>
            <span className="x8-soonbadge">Coming soon</span>
            <h3>{area.name} opens soon.</h3>
            <p>{fixed ? "Its prices will show here when it opens. You'll pay only for the tests you sit." : "Its prices will show here when it opens. Pre-medical is open now, with 7 days free, then 100 questions free."}</p>
            <a className="x3-btn x3-blue" href={startHref(id)}>Start free</a>
          </div>
        ) : (
          <div className="x3-plans x8-plans" key={id}>
            <div className="x3-card plan">
              <h3>Free</h3>
              <p>Try it first.</p>
              <div className="price"><small>Rs </small>0</div>
              <a className="x3-btn x3-blue" href={startHref(id)}>Start free</a>
              <ul>
                <li><Check />7 days of full access</li>
                <li><Check />Then 100 free questions</li>
                <li><Check />Every answer explained</li>
              </ul>
            </div>
            <div className="x3-card plan">
              <h3>1 month</h3>
              <p>A last push before the paper.</p>
              <div className="price"><small>Rs </small>{rs(month)}</div>
              <a className="x3-btn x3-blue" href={startHref(id, "/checkout?plan=monthly")}>Get 1 month</a>
              <ul>
                <li><Check />Every bank and mock</li>
                <li><Check />30 days of full access</li>
                <li><Check />Renew for {prices.renewOff}% less, before or after it ends</li>
              </ul>
            </div>
            <div className="x3-card plan best">
              <span className="bolt" aria-hidden="true"><Markhor height={22} /></span>
              <h3>3 months</h3>
              <p>Time to cover the whole syllabus.</p>
              <div className="price"><small>Rs </small>{rs(three)}</div>
              <span className="early">Rs {rs(Math.round(three / 3))} a month{save > 0 ? `, ${save}% less than monthly` : ""}</span>
              <a className="x3-btn x3-white" href={startHref(id, "/checkout?plan=season")}>Get 3 months</a>
              <ul>
                {page.perks.map((p) => <li key={p}><Check />{p}</li>)}
                <li><Check />Renew for {prices.renewOff}% less, before or after it ends</li>
              </ul>
            </div>
          </div>
        )}
        {!later && (!payments || !single) && <p className="x3-note">{payments ? "" : "Payments open soon. The free questions are open now."}{single ? "" : `${payments ? "" : " "}Each area is priced on its own, so you never pay for exams you won't sit.`}</p>}
      </div>
    </section>
  );
}
