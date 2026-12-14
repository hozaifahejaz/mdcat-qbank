"use client";
import { useEffect } from "react";

/* On a page with a live part (a calculator, the mock test), the contents list is filled only once React has taken over
   the page, so the server's HTML and the first render still match. The work itself is Shell.tsx's TOC script. */
export default function BookToc() {
  useEffect(() => {
    const run = (window as unknown as { __bkToc?: (root: Element | null) => void }).__bkToc;
    run?.(document.querySelector(".bk"));
  }, []);
  return null;
}
