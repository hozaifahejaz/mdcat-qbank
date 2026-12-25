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
const renewPrice = (plan: "season" | "monthly") => Math.floor((Number((plan === "season" ? prices.three : prices.monthly).replace(/,/g, "")) * (100 - prices.renewOff)) / 100);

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
      const price = renewPrice(u.plan);
      const m = messageEmail(
        `Your plan ends on ${date}`,
        `${u.name ? `Hi ${u.name.split(/\s+/)[0]},\n\n` : ""}Your ${site.name} plan ends on ${date}. Nothing is charged by itself, so your questions, mocks and past papers close on that day unless you renew.\n\nRenewing costs ${prices.renewOff}% less: Rs ${price.toLocaleString("en-GB")}. Any days you have left are kept.`,
        "Renew my plan", `${site.url}/checkout?plan=${u.plan}`, site.name,
      );
      await sendMail(env, u.email, `Your ${site.name} plan ends on ${date}`, m.text, m.html, { replyTo: env.SUPPORT_EMAIL ?? site.supportEmail }).catch((e) => console.error("reminder email failed", e));
    }
    await trialGiven(env, now);
    await trialReminders(env, now);
    await planEnded(env, now);
  } catch (e) {
    console.error("reminders failed", e);
  }
}

/* Students who signed up before the trial existed were given one (migration 0370) and are told so once. */
async function trialGiven(env: Env, now: number): Promise<void> {
  const { results } = await env.DB.prepare(
    `SELECT id, email, name, trial_ends_at AS ends FROM users
     WHERE trial_mailed_at IS NULL AND trial_ends_at > ?1 AND email IS NOT NULL AND email_verified_at IS NOT NULL
       AND role = 'student'
     LIMIT ${BATCH}`,
  ).bind(now).all<{ id: string; email: string; name: string | null; ends: number }>();
  for (const u of results) {
    const mark = await env.DB.prepare("UPDATE users SET trial_mailed_at = ? WHERE id = ? AND trial_mailed_at IS NULL").bind(now, u.id).run();
    if (!mark.meta.changes) continue;
    const date = new Date(u.ends).toLocaleDateString("en-GB", { day: "numeric", month: "long", timeZone: "Asia/Karachi" });
    const m = messageEmail(
      "You have 7 days of full access",
      `${u.name ? `Hi ${u.name.split(/\s+/)[0]},\n\n` : ""}We've opened everything on your ${site.name} account for free until ${date}: the full question bank, timed mocks and past papers.\n\nNo card is needed and nothing is charged. After ${date} you keep your 100 free questions and all your progress.`,
      "Start practicing", `${site.url}/dashboard`, site.name,
    );
    await sendMail(env, u.email, `7 days of full access on ${site.name}, free`, m.text, m.html, { replyTo: env.SUPPORT_EMAIL ?? site.supportEmail }).catch((e) => console.error("trial email failed", e));
  }
}

/* The free trial (server/users.ts, startTrial) gets one email two days before it ends. It is not a renewal, so it says
   nothing about the renewal price. */
const TRIAL_AHEAD = 2 * 24 * HOUR;
async function trialReminders(env: Env, now: number): Promise<void> {
  const { results } = await env.DB.prepare(
    `SELECT u.id, u.email, u.name, u.trial_ends_at AS ends FROM users u
     WHERE u.plan = 'free' AND u.role = 'student' AND u.email IS NOT NULL AND u.trial_ends_at > ?1 AND u.trial_ends_at < ?2
       AND NOT EXISTS (SELECT 1 FROM reminders r WHERE r.user_id = u.id AND r.expires_at = u.trial_ends_at)
     LIMIT ${BATCH}`,
  ).bind(now, now + TRIAL_AHEAD).all<{ id: string; email: string; name: string | null; ends: number }>();
  for (const u of results) {
    const mark = await env.DB.prepare("INSERT OR IGNORE INTO reminders (user_id, expires_at, sent_at) VALUES (?, ?, ?)").bind(u.id, u.ends, now).run();
    if (!mark.meta.changes) continue;
    const date = new Date(u.ends).toLocaleDateString("en-GB", { day: "numeric", month: "long", timeZone: "Asia/Karachi" });
    const m = messageEmail(
      `Your free trial ends on ${date}`,
      `${u.name ? `Hi ${u.name.split(/\s+/)[0]},\n\n` : ""}Your free week on ${site.name} ends on ${date}. After that you keep 100 free questions, and the full question bank, mocks and past papers close.\n\nTo keep everything open, pick a plan. Nothing is charged by itself.`,
      "See plans", `${site.url}/pricing`, site.name,
    );
    await sendMail(env, u.email, `Your ${site.name} free trial ends on ${date}`, m.text, m.html, { replyTo: env.SUPPORT_EMAIL ?? site.supportEmail }).catch((e) => console.error("trial reminder email failed", e));
  }
}

/* A paid plan that has ended gets one email within a day or so: the account stays, 100 questions stay open, and
   renewing still costs less. Plans that ended more than a week ago are left alone, so the first run after this went
   live doesn't write to students whose plans ended long ago. A student on a free week (trial) is not written to. */
const ENDED_WITHIN = 7 * 24 * HOUR;
async function planEnded(env: Env, now: number): Promise<void> {
  let rows: { id: string; email: string; name: string | null; plan: "season" | "monthly"; ends: number }[];
  try {
    rows = (await env.DB.prepare(
      `SELECT id, email, name, plan, plan_expires_at AS ends FROM users
       WHERE plan IN ('season', 'monthly') AND role = 'student' AND email IS NOT NULL
         AND plan_expires_at <= ?1 AND plan_expires_at > ?2
         AND (ended_mailed_at IS NULL OR ended_mailed_at != plan_expires_at)
         AND (trial_ends_at IS NULL OR trial_ends_at <= ?1)
       LIMIT ${BATCH}`,
    ).bind(now, now - ENDED_WITHIN).all<{ id: string; email: string; name: string | null; plan: "season" | "monthly"; ends: number }>()).results;
  } catch {
    return; // migration 0372 hasn't gone through yet
  }
  for (const u of rows) {
    const mark = await env.DB.prepare("UPDATE users SET ended_mailed_at = ?1 WHERE id = ?2 AND plan_expires_at = ?1 AND (ended_mailed_at IS NULL OR ended_mailed_at != ?1)").bind(u.ends, u.id).run();
    if (!mark.meta.changes) continue;
    const date = new Date(u.ends).toLocaleDateString("en-GB", { day: "numeric", month: "long", timeZone: "Asia/Karachi" });
    const m = messageEmail(
      `Your plan ended on ${date}`,
      `${u.name ? `Hi ${u.name.split(/\s+/)[0]},\n\n` : ""}Your ${site.name} plan ended on ${date}. Your answers, mistakes and progress are all kept, and 100 free questions stay open.\n\nRenewing still costs ${prices.renewOff}% less: Rs ${renewPrice(u.plan).toLocaleString("en-GB")}. Everything opens again the moment it is paid.`,
      "Renew my plan", `${site.url}/checkout?plan=${u.plan}`, site.name,
    );
    await sendMail(env, u.email, `Your ${site.name} plan has ended`, m.text, m.html, { replyTo: env.SUPPORT_EMAIL ?? site.supportEmail }).catch((e) => console.error("plan ended email failed", e));
  }
}
