"use client";

import { useState } from "react";
import Logo from "@/components/Logo";
import { B } from "./data";
import I, { Google } from "./I";

/* One door for everyone: type your email and we work out whether to sign you in or make your account.
   The example treats any address with "new" in it as a new account. */
export default function SignIn() {
  const [email, setEmail] = useState("");
  const [step, setStep] = useState<"email" | "password">("email");
  const fresh = /new/i.test(email);
  const ok = /^\S+@\S+\.\S+$/.test(email);

  return (
    <div className="si10">
      <div className="si10-top"><Logo href={B} size={22} /></div>
      <main className="si10-box">
        {step === "email" ? (
          <form key="email" onSubmit={(e) => { e.preventDefault(); if (ok) setStep("password"); }}>
            <h1>Welcome</h1>
            <p className="si10-sub">Sign in or make a free account.</p>
            <a className="b10 b10-line si10-g" href={`${B}/start`}><Google />Continue with Google</a>
            <div className="si10-or"><span>or</span></div>
            <label className="f10">
              <span>Email</span>
              <input type="email" autoComplete="email" value={email} onChange={(e) => setEmail(e.target.value)} placeholder="you@example.com" autoFocus />
            </label>
            <button className="b10 b10-blue si10-go" type="submit" disabled={!ok}>Continue</button>
          </form>
        ) : (
          <form key="password" onSubmit={(e) => { e.preventDefault(); location.href = fresh ? `${B}/start` : `${B}/home`; }}>
            <button type="button" className="si10-back" onClick={() => setStep("email")}><I n="back" size={16} />{email}</button>
            <h1>{fresh ? "Make your account" : "Welcome back"}</h1>
            <p className="si10-sub">{fresh ? "Choose a password to finish." : "Enter your password."}</p>
            {fresh && (
              <label className="f10"><span>Your name</span><input autoComplete="name" placeholder="Full name" autoFocus /></label>
            )}
            <label className="f10">
              <span>Password</span>
              <input type="password" autoComplete={fresh ? "new-password" : "current-password"} placeholder={fresh ? "At least 8 characters" : ""} autoFocus={!fresh} />
            </label>
            <button className="b10 b10-blue si10-go" type="submit">{fresh ? "Create account" : "Sign in"}</button>
            {!fresh && <a className="si10-link" href="/forgot-password">Forgot password?</a>}
          </form>
        )}
      </main>
      <p className="si10-legal">By continuing you agree to the <a href="/terms">terms</a> and <a href="/privacy">privacy policy</a>.</p>
    </div>
  );
}
