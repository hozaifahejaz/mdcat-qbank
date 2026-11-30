"use client";

import { useState } from "react";
import I from "./I";

/* The message form: email, what it's about, the message. Sent shows a thank-you in place. */
const TOPICS = ["My account", "Paying", "A question in the bank", "Something else"];

export default function Contact() {
  const [topic, setTopic] = useState(TOPICS[0]);
  const [sent, setSent] = useState(false);
  if (sent) {
    return (
      <div className="c10 ct10-done">
        <div className="st10-badge"><I n="check" size={28} w={2.6} /></div>
        <h2>Message sent</h2>
        <p>We usually reply within one working day.</p>
      </div>
    );
  }
  return (
    <form className="c10 ct10-form" onSubmit={(e) => { e.preventDefault(); setSent(true); }}>
      <label className="f10"><span>Your email</span><input type="email" required autoComplete="email" placeholder="you@example.com" /></label>
      <div className="f10">
        <span>About</span>
        <div className="ct10-topics">
          {TOPICS.map((t) => <button key={t} type="button" className={t === topic ? "on" : ""} aria-pressed={t === topic} onClick={() => setTopic(t)}>{t}</button>)}
        </div>
      </div>
      <label className="f10"><span>Message</span><textarea required rows={5} placeholder="How can we help?" /></label>
      <button className="b10 b10-blue b10-big" type="submit">Send message</button>
    </form>
  );
}
