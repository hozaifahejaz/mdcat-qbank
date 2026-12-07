"use client";

import { useEffect, useState } from "react";
import { api } from "@/lib/api";
import { HOME_AFTER_SIGN_IN, friendlyError } from "@/lib/auth";
import AuthFrame from "@/components/auth/AuthFrame";
import AfterSignIn from "@/components/auth/AfterSignIn";

/* The reset link brings a one-hour token; here the student chooses the new password, which also
   signs out every other session. */
export default function ResetPassword() {
  const [token, setToken] = useState<string | null>(null);
  const [password, setPassword] = useState("");
  const [confirm, setConfirm] = useState("");
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");
  const [expired, setExpired] = useState(false);
  const [missing, setMissing] = useState(false);
  const [done, setDone] = useState(false);
  // Arriving from a confirmation link opened in another browser: the password is being chosen for the first time.
  const [first, setFirst] = useState(false);

  useEffect(() => {
    const q = new URLSearchParams(window.location.search);
    const t = q.get("token") ?? "";
    setFirst(q.get("first") === "1");
    setToken(t);
    if (!t) setMissing(true);
  }, []);

  async function submit(e: React.FormEvent) {
    e.preventDefault();
    if (busy) return;
    if (password.length < 8) return setError("Use at least 8 characters.");
    if (password !== confirm) return setError("The two passwords don't match.");
    setBusy(true); setError("");
    try {
      await api("/api/auth/reset", { body: { token, password } });
      setDone(true);
    } catch (err) {
      setError(friendlyError(err));
      if ((err as { code?: string }).code === "link_expired") setExpired(true);
      setBusy(false);
    }
  }

  if (done) return <AuthFrame><AfterSignIn next={HOME_AFTER_SIGN_IN} /></AuthFrame>;

  return (
    <AuthFrame>
      <div className="card auth-card">
        <div>
          <h1>{first ? "Choose your password" : "Choose a new password"}</h1>
          <p className="lede">{first ? "Your email is confirmed. Choose a password of at least 8 characters to finish." : "At least 8 characters. This signs you out everywhere else."}</p>
        </div>
        {missing ? (
          <>
            <p className="note info">Open the reset link from your email to choose a new password here. No email? Ask for a new link.</p>
            <a className="pill pill-dark block" href="/forgot-password">Send me a reset link</a>
          </>
        ) : expired ? (
          <>
            <p className="note bad" role="alert">This reset link has expired or was already used. Request a new one.</p>
            <a className="pill pill-dark block" href="/forgot-password">Send a new link</a>
          </>
        ) : (
          <form className="stack" onSubmit={submit} noValidate>
            <label className="field">
              <span>New password</span>
              <input className="input" type="password" autoComplete="new-password" value={password} onChange={(e) => setPassword(e.target.value)} required minLength={8} />
            </label>
            <label className="field">
              <span>Type it again</span>
              <input className="input" type="password" autoComplete="new-password" value={confirm} onChange={(e) => setConfirm(e.target.value)} required minLength={8} />
            </label>
            {error && <p className="note bad" role="alert">{error}</p>}
            <button className="pill pill-dark block" disabled={busy || !token || !password}>{busy ? "Saving…" : "Save and continue"}</button>
          </form>
        )}
      </div>
    </AuthFrame>
  );
}
