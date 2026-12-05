"use client";

import { useEffect, useSyncExternalStore } from "react";
import { useRouter } from "next/navigation";
import { seen } from "@/lib/cache";
import { lastUser } from "@/lib/user";
import { warmCatalog, warmHistory } from "@/lib/study";
import { warmPage } from "@/lib/warm";
import { OUTSIDE } from "@/lib/paths";

/* Moves between signed-in pages without reloading the site: a click on an ordinary link swaps the page in place,
   and pointing at (or touching) a link fetches that page ahead of the click. Links stay plain <a> everywhere.
   The landing and sign-in pages have their own styles, so going to or from them is still a normal page load. */

/* The signed-in pages. Their page files are fetched in a quiet moment after the first page shows, so a click swaps the
   page at once instead of waiting on the network first (on a phone, a touch comes only a moment before the tap).
   Fetched again every few minutes while the tab is open, since the router only trusts its copies for five. */
const PAGES = ["/dashboard", "/practice", "/mocks", "/past-papers", "/progress", "/mistakes", "/history", "/test", "/review", "/account", "/account/exams", "/account/billing", "/pricing"];
const REFETCH_MS = 4 * 60 * 1000;

const idle = (f: () => void) => {
  const w = window as Window & { requestIdleCallback?: (cb: () => void, o?: { timeout: number }) => number };
  if (w.requestIdleCallback) w.requestIdleCallback(f, { timeout: 2000 });
  else setTimeout(f, 300);
};

let registered = false;
/* True once a newer copy of the site has taken over this tab (after a deploy). The code running in the tab is still the
   old one, so the next move to another page is a normal page load, which opens the new copy. */
let stale = false;

type Router = ReturnType<typeof useRouter>;
let router: Router | null = null;

function inApp(url: URL) {
  return url.origin === window.location.origin && !OUTSIDE.test(url.pathname) && !OUTSIDE.test(window.location.pathname) && !/\.[a-z0-9]+$/i.test(url.pathname);
}

/* The same page asked for again with another query (/test?id=… from the test page, a filtered admin list from that
   list): screens read their address once, when they open, so the page is opened afresh inside the frame that is
   already on screen. The layouts key the page on this count (usePageTurn), which is all it takes: no reload. */
let turn = 0;
const turned = new Set<() => void>();
const onTurn = (f: () => void) => { turned.add(f); return () => { turned.delete(f); }; };
export const usePageTurn = () => useSyncExternalStore(onTurn, () => turn, () => 0);
let shown = "";
function again(url: URL, replace = false) {
  const to = url.pathname + url.search + url.hash;
  if (replace) window.history.replaceState(null, "", to);
  else window.history.pushState(null, "", to);
  shown = window.location.pathname + window.location.search;
  window.scrollTo(0, 0);
  turn++;
  for (const f of turned) f();
}

/* For code that used to set window.location: the same move, without the reload when both ends are in the app. */
export function go(href: string, replace = false) {
  const url = new URL(href, window.location.href);
  if (stale) {
    if (replace) window.location.replace(href);
    else window.location.assign(href);
  } else if (router && inApp(url) && url.pathname === window.location.pathname) again(url, replace);
  else if (router && inApp(url)) {
    if (replace) router.replace(url.pathname + url.search + url.hash);
    else router.push(url.pathname + url.search + url.hash);
  } else if (replace) window.location.replace(href);
  else window.location.assign(href);
}

function linkOf(e: Event): { a: HTMLAnchorElement; url: URL } | null {
  const a = (e.target as Element | null)?.closest?.("a[href]") as HTMLAnchorElement | null;
  if (!a || a.target || a.hasAttribute("download") || a.getAttribute("rel")?.includes("external")) return null;
  const url = new URL(a.href, window.location.href);
  if (!inApp(url)) return null;
  // A jump within the page that is showing is the browser's own business.
  if (url.hash && url.pathname === window.location.pathname && url.search === window.location.search) return null;
  return { a, url };
}

export default function Nav() {
  const r = useRouter();
  useEffect(() => {
    router = r;
    const warm = (e: Event) => {
      const l = linkOf(e);
      if (!l || l.url.pathname + l.url.search === window.location.pathname + window.location.search) return;
      // The page itself is usually fetched already (below), in which case this costs nothing. Its numbers are fetched
      // now, unless they were a moment ago.
      r.prefetch(l.url.pathname + l.url.search);
      warmPage(l.url.pathname, l.url.search);
    };
    // Only on signed-in pages: the landing and sign-in pages don't need the app.
    let last = 0;
    const ahead = () => {
      if (OUTSIDE.test(window.location.pathname) || !lastUser() || document.visibilityState !== "visible") return;
      if (Date.now() - last < REFETCH_MS) return;
      last = Date.now();
      idle(() => {
        for (const p of PAGES) r.prefetch(p);
        // The numbers most pages open with, once a session, if this tab has never had them.
        if (seen("history", true) === undefined) warmHistory();
        if (seen("catalog:mdcat", true) === undefined) warmCatalog("mdcat");
        if (seen("dashboard", true) === undefined) warmPage("/dashboard");
        // Keeps the app's own files on this device (out/sw.js, made by scripts/build-sw.mjs), so the next visit opens
        // from the device and only the student's numbers cross the network. Signed-in pages only.
        if (!registered && "serviceWorker" in navigator) {
          registered = true;
          const had = !!navigator.serviceWorker.controller;
          navigator.serviceWorker.addEventListener("controllerchange", () => { if (had) stale = true; });
          navigator.serviceWorker.register("/sw.js").catch(() => {});
        }
      });
    };
    ahead();
    // Checked often so a tab that has only just learnt who is signed in starts soon; it does nothing until it's due.
    const timer = setInterval(ahead, 2000);
    document.addEventListener("visibilitychange", ahead);
    // A tab or installed app left open asks whether the site has changed each time it comes back into view.
    const check = () => {
      if (document.visibilityState === "visible" && registered) navigator.serviceWorker.getRegistration().then((g) => g?.update()).catch(() => {});
    };
    document.addEventListener("visibilitychange", check);
    const click = (e: MouseEvent) => {
      if (e.defaultPrevented || e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
      const l = linkOf(e);
      if (!l) return;
      // After a deploy the browser loads the page itself, so the new copy of the site shows.
      if (stale) return;
      e.preventDefault();
      if (l.url.pathname !== window.location.pathname) return r.push(l.url.pathname + l.url.search + l.url.hash);
      // The link of the page that is showing: nothing to load, back to its top. With another query, the page afresh.
      if (l.url.search === window.location.search) window.scrollTo(0, 0);
      else again(l.url);
    };
    // Back and forward between two addresses of one page: the page afresh too, since it read its address once.
    shown = window.location.pathname + window.location.search;
    const back = () => {
      const was = shown.split("?")[0];
      const now = window.location.pathname + window.location.search;
      if (now !== shown && was === window.location.pathname) { shown = now; turn++; for (const f of turned) f(); }
      shown = now;
    };
    window.addEventListener("popstate", back);
    document.addEventListener("pointerover", warm, { passive: true });
    document.addEventListener("touchstart", warm, { passive: true });
    document.addEventListener("focusin", warm);
    document.addEventListener("click", click);
    return () => {
      clearInterval(timer);
      document.removeEventListener("visibilitychange", ahead);
      document.removeEventListener("visibilitychange", check);
      document.removeEventListener("pointerover", warm);
      document.removeEventListener("touchstart", warm);
      document.removeEventListener("focusin", warm);
      document.removeEventListener("click", click);
      window.removeEventListener("popstate", back);
    };
  }, [r]);
  return null;
}
