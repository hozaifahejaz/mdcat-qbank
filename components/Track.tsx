"use client";

import { useEffect } from "react";
import { usePathname } from "next/navigation";
import { whenShown } from "@/lib/paths";

/* Counts a page view for the admin Visitors page (server/visits.ts). Sends the path, where the visitor came from
   and any ?utm_source= or ?ref= tag; no cookie. The admin panel isn't counted, and neither is any browser the admin
   panel has been opened on (components/admin/AdminFrame.tsx marks it), so the team's own reading stays out.
   The study pages carry the same counter without the framework (scripts/build-light.mjs): keep the two alike. */
// document.referrer doesn't change on in-app navigation, so only the first view of a page load sends it. A reload or
// a step back to the page keeps the old referrer, so those don't send it again.
let first = true;

export const STAFF_MARK = "mp-staff";

export default function Track() {
  const path = usePathname();
  useEffect(() => {
    if (!path || path.startsWith("/admin")) return;
    let staff = false;
    try { staff = localStorage.getItem(STAFF_MARK) === "1"; } catch {}
    if (staff) return;
    const nav = (performance.getEntriesByType?.("navigation")[0] as PerformanceNavigationTiming | undefined)?.type;
    const fresh = first && nav !== "reload" && nav !== "back_forward";
    const q = new URLSearchParams(window.location.search);
    const data = { path, entry: fresh, referrer: fresh ? document.referrer : "", campaign: q.get("utm_source") ?? q.get("ref") ?? "", w: navigator.webdriver === true };
    // Sent once the page has settled, so the count never competes with the page's own requests.
    const send = () => fetch("/api/visit", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(data), keepalive: true, credentials: "same-origin" }).catch(() => {});
    const w = window as Window & { requestIdleCallback?: (cb: () => void, o?: { timeout: number }) => number };
    const later = () => { if (w.requestIdleCallback) w.requestIdleCallback(send, { timeout: 3000 }); else setTimeout(send, 800); };
    // A page the browser loads ahead of a click (the landing page asks it to) counts once it is actually opened.
    whenShown(later);
    first = false;
  }, [path]);
  return null;
}
