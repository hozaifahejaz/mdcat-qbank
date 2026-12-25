import { uuid } from "./crypto";
import { noteSignup } from "./visits";
import type { OAuthProfile, Provider } from "./oauth";
import { LEGACY, cleanExams } from "../lib/exams";

export type UserRow = {
  id: string; name: string; email: string | null; email_verified_at: number | null; phone: string | null;
  password_hash: string | null; plan: string; plan_expires_at: number | null; role: string;
  /* The area and exams the account chose (lib/exams.ts). Missing altogether when the columns couldn't be read. */
  area?: string | null; exams?: string | null;
  /* Set while an admin is testing the site as a student (testing() below). */
  test?: string | null;
  /* When the free trial ends (startTrial below). NULL: never had one. Missing when the column couldn't be read. */
  trial_ends_at?: number | null;
};

const BASE_COLUMNS = "id, name, email, email_verified_at, phone, password_hash, plan, plan_expires_at, role";

/* The area and exams columns arrive with migration 0064. The site is deployed whether or not a migration went
   through, so if they turn out not to be there, every query that names them is run again without them, and they are
   left out for the next minute. An account read that way counts as it did before exams were chosen. */
let plainUntil = 0;
const withExams = () => Date.now() >= plainUntil;
export const userColumns = () => (withExams() ? `${BASE_COLUMNS}, area, exams, test, trial_ends_at` : BASE_COLUMNS);
/* The same two columns for a query that joins users under another name (the session lookup). */
export const examColumns = (prefix = "") => (withExams() ? `, ${prefix}area, ${prefix}exams, ${prefix}test, ${prefix}trial_ends_at` : "");
export async function tolerant<T>(run: () => Promise<T>): Promise<T> {
  try {
    return await run();
  } catch (e) {
    if (!withExams() || !/no such column/i.test(String((e as Error)?.message ?? e))) throw e;
    plainUntil = Date.now() + 60_000;
    return run();
  }
}

const userBy = (db: D1Database, column: "id" | "email" | "phone", value: string) =>
  tolerant(() => db.prepare(`SELECT ${userColumns()} FROM users WHERE ${column} = ?`).bind(value).first<UserRow>());
export const userById = (db: D1Database, id: string) => userBy(db, "id", id);
export const userByEmail = (db: D1Database, email: string) => userBy(db, "email", email);
export const userByPhone = (db: D1Database, phone: string) => userBy(db, "phone", phone);

/* Testing as a student (the admin panel's "Test as a student", server/admin.ts): while an admin's account has a test
   set, the site treats it as a student on that plan with those exams, so every student screen can be checked without
   making a new account each time. `exams` empty is a student who has just signed up and not changed anything yet. Only an
   admin's account can be in a test, and only what students see changes: the admin panel and device rules do not. */
export type Test = { plan: "free" | "paid"; area: string | null; exams: string[] };
type Tested = { role: string; test?: string | null };
export function testing(u: Tested): Test | null {
  if (u.role !== "admin" || !u.test) return null;
  try {
    const t = JSON.parse(u.test) as Partial<Test>;
    const exams = cleanExams(t.area, t.exams, true);
    return { plan: t.plan === "free" ? "free" : "paid", area: exams.length ? t.area! : null, exams };
  } catch {
    return null;
  }
}
/* Staff see every bank and skip the limits students have, except while testing as a student. */
export const actsAsStaff = (u: Tested) => u.role !== "student" && !testing(u);

/* An account's area and exams as a list. An account that has not chosen (a new sign-up, or one read without the
   columns) is on all of pre-medical; the student can narrow it under Account, My exams. */
export function chosen(u: { area?: string | null; exams?: string | null; role?: string; test?: string | null }): { area: string | null; exams: string[] } {
  const t = u.role ? testing({ role: u.role, test: u.test }) : null;
  const legacy = { area: LEGACY.area as string, exams: [...LEGACY.exams] };
  if (t) return t.exams.length ? { area: t.area, exams: t.exams } : legacy;
  if (u.area === undefined) return legacy;
  const exams = cleanExams(u.area, u.exams);
  return exams.length ? { area: u.area, exams } : legacy;
}

/* from: the sign-up's own request, when a visitor made the account on the site (not an admin adding one), so the
   Visitors page can tell where sign-ups came from (server/visits.ts). */
export async function createUser(db: D1Database, fields: { name?: string; email?: string | null; emailVerified?: boolean; phone?: string | null; passwordHash?: string | null }, from?: Request): Promise<string> {
  const id = uuid();
  const now = Date.now();
  await db
    .prepare("INSERT INTO users (id, name, email, email_verified_at, phone, password_hash, created_at) VALUES (?, ?, ?, ?, ?, ?, ?)")
    .bind(id, fields.name ?? "", fields.email ?? null, fields.emailVerified ? now : null, fields.phone ?? null, fields.passwordHash ?? null, now)
    .run();
  if (from) await noteSignup(db, from);
  return id;
}

/* Who a Google or Apple sign-in belongs to: the linked account, else the account with the same verified email,
   else a new one. If that email belongs to an account nobody has confirmed yet, its password is dropped before
   linking, so someone who signed up with another person's address can't keep a way in. */
export async function userForOAuth(db: D1Database, provider: Provider, p: OAuthProfile, from?: Request): Promise<string> {
  const linked = await db.prepare("SELECT user_id FROM identities WHERE provider = ? AND subject = ?").bind(provider, p.subject).first<{ user_id: string }>();
  if (linked) return linked.user_id;

  const now = Date.now();
  let userId: string | null = null;
  if (p.email && p.emailVerified) {
    const existing = await userByEmail(db, p.email);
    if (existing) {
      userId = existing.id;
      // An account nobody confirmed may have been made by someone else: end whatever sessions it has.
      if (!existing.email_verified_at) {
        await db.batch([
          db.prepare("DELETE FROM sessions WHERE user_id = ?").bind(userId),
          db.prepare("UPDATE users SET active_session_id = NULL, active_device_id = NULL WHERE id = ?").bind(userId),
        ]);
      }
      await db
        .prepare(
          `UPDATE users SET
             password_hash = CASE WHEN email_verified_at IS NULL THEN NULL ELSE password_hash END,
             email_verified_at = coalesce(email_verified_at, ?),
             name = CASE WHEN name = '' THEN ? ELSE name END
           WHERE id = ?`,
        )
        .bind(now, p.name, userId)
        .run();
    }
  }
  if (!userId) {
    const emailFree = p.email && p.emailVerified && !(await userByEmail(db, p.email));
    userId = await createUser(db, { name: p.name, email: emailFree ? p.email : null, emailVerified: Boolean(emailFree) }, from);
  }
  await db.prepare("INSERT INTO identities (provider, subject, user_id, email, created_at) VALUES (?, ?, ?, ?, ?)").bind(provider, p.subject, userId, p.email, now).run();
  return userId;
}

/* Admin accounts always have everything, with no end date, whatever the plan column says. */
export const hasLifetimeAccess = (u: Pick<UserRow, "role">) => u.role === "admin";

/* The free trial: a new account gets everything a paid plan opens for its first 7 days, from the first time it signs in
   (so an email address nobody confirmed never starts one). Once per account: trial_ends_at stays set after it ends.
   Students who signed up before the trial existed got theirs in migration 0370. The plan column is left alone: the
   trial is its own end date. */
export const TRIAL_DAYS = 7;
/* One Gmail inbox has many spellings: dots in the name and anything after a + reach the same inbox, and so does
   googlemail.com. The trial goes once per inbox, so an address is compared in this plain form. For other domains only
   the +part is dropped. Written in SQL so the check runs inside the update. */
const canonical = (col: string) => {
  const at = `instr(${col}, '@')`;
  const local = `substr(${col}, 1, ${at} - 1)`;
  const domain = `lower(substr(${col}, ${at} + 1))`;
  const bare = `CASE WHEN instr(${local}, '+') > 0 THEN substr(${local}, 1, instr(${local}, '+') - 1) ELSE ${local} END`;
  return `(CASE WHEN ${col} IS NULL OR ${at} = 0 THEN NULL
            WHEN ${domain} IN ('gmail.com', 'googlemail.com') THEN lower(replace(${bare}, '.', '')) || '@gmail.com'
            ELSE lower(${bare}) || '@' || ${domain} END)`;
};

export async function startTrial(db: D1Database, userId: string, now = Date.now()): Promise<boolean> {
  try {
    const r = await db
      .prepare(`UPDATE users SET trial_ends_at = ?1, trial_mailed_at = ?2 WHERE id = ?3 AND trial_ends_at IS NULL
                AND role = 'student' AND plan = 'free'
                AND NOT EXISTS (SELECT 1 FROM users o WHERE o.id != users.id AND o.trial_ends_at IS NOT NULL
                                AND ${canonical("o.email")} = ${canonical("users.email")})`)
      .bind(now + TRIAL_DAYS * 86_400_000, now, userId)
      .run();
    return r.meta.changes > 0;
  } catch {
    return false; // the column isn't there yet (its migration didn't go through): no trial, everything else works
  }
}
const onTrial = (u: { trial_ends_at?: number | null }, now: number) => !!u.trial_ends_at && u.trial_ends_at > now;

/* The plan in force now: a paid plan whose end date has passed counts as free. "trial" is a free account in its trial:
   it opens what a paid plan opens, but it is not a paid plan (no renewal price, no renewal reminder). */
export const effectivePlan = (u: Pick<UserRow, "plan" | "plan_expires_at" | "role" | "test" | "trial_ends_at">, now = Date.now()) =>
  testing(u) ? (testing(u)!.plan === "free" ? "free" : "bundle") :
  hasLifetimeAccess(u) ? "bundle" :
  u.plan !== "free" && (u.plan_expires_at === null || u.plan_expires_at > now) ? u.plan :
  onTrial(u, now) ? "trial" : "free";

/* A paid plan (1 month or 3 months) that has run out, while the account is not on another one. */
const endedPlan = (u: Pick<UserRow, "plan" | "plan_expires_at" | "role" | "test" | "trial_ends_at">, now = Date.now()) =>
  !testing(u) && (u.plan === "season" || u.plan === "monthly") && u.plan_expires_at !== null && u.plan_expires_at <= now && effectivePlan(u, now) === "free";

/* The account as the pages see it (matches StudentUser in lib/user.ts, plus sign-in methods). */
export async function publicUser(db: D1Database, u: UserRow, linked?: { provider: string }[]) {
  const results = linked ?? (await db.prepare("SELECT provider FROM identities WHERE user_id = ?").bind(u.id).all<{ provider: string }>()).results;
  const methods = [
    ...(u.password_hash ? ["email"] : []),
    ...(u.phone ? ["phone"] : []),
    ...new Set(results.map((r) => r.provider)),
  ];
  return {
    id: u.id,
    name: u.name,
    email: u.email ?? undefined,
    phone: u.phone ?? undefined,
    plan: effectivePlan(u),
    role: u.role,
    planExpiresAt: effectivePlan(u) === "trial" ? new Date(u.trial_ends_at!).toISOString()
      : u.plan_expires_at && !hasLifetimeAccess(u) && effectivePlan(u) !== "free" ? new Date(u.plan_expires_at).toISOString() : undefined,
    /* A paid plan that has ended: which one and when. Buying again is then a renewal (server/pay.ts, priceFor). */
    ...(endedPlan(u) ? { endedPlan: u.plan as "season" | "monthly", planEndedAt: new Date(u.plan_expires_at!).toISOString() } : {}),
    methods,
    ...chosen(u),
    ...(testing(u) ? { testing: true } : {}),
  };
}

/* The same, read in one trip to the database. Null when the account is gone. */
export async function publicUserById(db: D1Database, id: string) {
  const [user, linked] = await tolerant(() => db.batch([
    db.prepare(`SELECT ${userColumns()} FROM users WHERE id = ?`).bind(id),
    db.prepare("SELECT provider FROM identities WHERE user_id = ?").bind(id),
  ]));
  const u = user!.results[0] as UserRow | undefined;
  return u ? publicUser(db, u, linked!.results as { provider: string }[]) : null;
}
