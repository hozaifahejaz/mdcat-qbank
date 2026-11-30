import { prices, site } from "../lib/site";
import type { Env } from "./env";
import { mailConfigured, messageEmail, sendMail } from "./mail";

/* The reminder before a paid plan ends. Nothing renews by itself, so three days before the end the student gets one
   email with the date and the way to renew. There is no scheduler on Pages: the look runs behind an ordinary request,
   at most once every six hours (the jobs row), and the reminders table makes sure each plan end is written about once. */

const HOUR = 3_600_000;
const EVERY = 6 * HOUR;
const AHEAD = 3 * 24 * HOUR;
const BATCH = 20;
let looked = 0; // this worker's own memory, so most requests don't touch the database at all

export async function remind(env: Env): Promise<void> {
  const now = Date.now();
  if (now - looked < HOUR || !mailConfigured(env)) return;
  looked = now;
  try {
    const turn = await env.DB.prepare("UPDATE jobs SET ran_at = ?1 WHERE name = 'remind' AND ran_at < ?2").bind(now, now - EVERY).run();
    if (!turn.meta.changes) return;
    const { results } = await env.DB.prepare(
      `SELECT u.id, u.email, u.name, u.plan, u.plan_expires_at AS ends FROM users u
       WHERE u.plan IN ('season', 'monthly') AND u.email IS NOT NULL AND u.plan_expires_at > ?1 AND u.plan_expires_at < ?2
         AND NOT EXISTS (SELECT 1 FROM reminders r WHERE r.user_id = u.id AND r.expires_at = u.plan_expires_at)
       LIMIT ${BATCH}`,
    ).bind(now, now + AHEAD).all<{ id: string; email: string; name: string | null; plan: "season" | "monthly"; ends: number }>();
    for (const u of results) {
      const mark = await env.DB.prepare("INSERT OR IGNORE INTO reminders (user_id, expires_at, sent_at) VALUES (?, ?, ?)").bind(u.id, u.ends, now).run();
      if (!mark.meta.changes) continue;
      const date = new Date(u.ends).toLocaleDateString("en-GB", { day: "numeric", month: "long", timeZone: "Asia/Karachi" });
      const price = Math.floor((Number((u.plan === "season" ? prices.three : prices.monthly).replace(/,/g, "")) * (100 - prices.renewOff)) / 100);
      const m = messageEmail(
        `Your plan ends on ${date}`,
        `${u.name ? `Hi ${u.name.split(/\s+/)[0]},\n\n` : ""}Your ${site.name} plan ends on ${date}. Nothing is charged by itself, so your questions, mocks and past papers close on that day unless you renew.\n\nRenewing costs ${prices.renewOff}% less: Rs. ${price.toLocaleString("en-GB")}. Any days you have left are kept.`,
        "Renew my plan", `${site.url}/checkout?plan=${u.plan}`, site.name,
      );
      await sendMail(env, u.email, `Your ${site.name} plan ends on ${date}`, m.text, m.html, { replyTo: env.SUPPORT_EMAIL ?? site.supportEmail }).catch((e) => console.error("reminder email failed", e));
    }
  } catch (e) {
    console.error("reminders failed", e);
  }
}
