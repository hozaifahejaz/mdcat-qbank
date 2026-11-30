"use client";

import { useLayoutEffect } from "react";
import { go } from "@/components/Nav";

/* /welcome used to ask a new student which exams they were preparing for. Every account now starts on all of
   pre-medical (server/users.ts chosen) and can change it under Account, My exams, so this address only sends on
   anyone who still arrives here from an older link (a sign-up or email confirmation made before the change). */
const safe = (raw: string | null) => (raw && /^\/(?![\/\\])[^\s\\]*$/.test(raw) && !raw.startsWith("/welcome") ? raw : null);

export default function Page() {
  useLayoutEffect(() => {
    go(safe(new URLSearchParams(window.location.search).get("next")) ?? "/dashboard", true);
  }, []);
  return null;
}
