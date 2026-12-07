"use client";

import { useEffect, useState } from "react";
import { api } from "@/lib/api";
import { type Entered, friendlyError, readNext, thisDevice } from "@/lib/auth";
import { getCurrentUser } from "@/lib/user";
import AuthFrame from "@/components/auth/AuthFrame";
import AfterSignIn from "@/components/auth/AfterSignIn";

/* Where Google, Apple and email links land.
   - ?verify=<token>  an email confirmation link. Confirmed here with a POST, not by the link itself, so mail
                      scanners that open links can't use it up.
   - ?error=...       sent back to /signin with the reason.
   - otherwise        Google and Apple have already signed the browser in; this runs the device check. */
export default function Callback() {
  const [next, setNext] = useState<string | null>(null);
  const [problem, setProblem] = useState("");
  const [entered, setEntered] = useState<Entered>({});

  useEffect(() => {
    const params = new URLSearchParams(window.location.search);
    const err = params.get("error");
    if (err) {
      window.location.replace(`/signin?error=${encodeURIComponent(err)}`);
      return;
    }
    const target = readNext();
    const token = params.get("verify");
    (async () => {
      if (token) {
        try {
          const res = await api<Entered & { status?: string; token?: string }>("/api/auth/verify-email", { body: { token, ...thisDevice() } });
          // Confirmed from a different browser than the one that signed up: the password is chosen here, by the inbox's owner.
          if (res.status === "set_password" && res.token) return window.location.replace(`/reset-password?first=1&token=${encodeURIComponent(res.token)}`);
          setEntered(res);
        } catch (e) {
          return setProblem(`${friendlyError(e)} If you already confirmed it, just sign in.`);
        }
        return setNext(target);
      }
      const user = await getCurrentUser();
      if (user) { setEntered({ user }); setNext(target); }
      else setProblem("Sign-in didn't complete. Please try again.");
    })();
  }, []);

  if (next) return <AuthFrame><AfterSignIn next={next} entered={entered} /></AuthFrame>;
  return (
    <AuthFrame>
      {problem ? (
        <div className="center-state">
          <div className="card state-card">
            <h1>That link didn&apos;t work</h1>
            <p className="muted">{problem}</p>
            <a className="pill pill-dark" href="/signin">Go to sign in</a>
          </div>
        </div>
      ) : (
        <div className="center-state" role="status" aria-live="polite">
          <div style={{ display: "grid", justifyItems: "center", gap: 14 }}>
            <div className="spinner" />
            <p className="muted">Signing you in…</p>
          </div>
        </div>
      )}
    </AuthFrame>
  );
}
