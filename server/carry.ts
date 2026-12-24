import publicIds from "../lib/public-ids.json";
import { body, json, str } from "./http";
import { rateLimit } from "./ratelimit";
import { requireSession } from "./session";

/* Answers a visitor gave on the free public pages before signing up (or while signed out), brought into the account
   as finished practice sets, so their progress starts from what they have already done (lib/carry.ts sends them).
   Only questions whose answers those pages already show are taken, so nothing here opens a question early. */

type Ctx = { db: D1Database; request: Request };

const DAY = 24 * 60 * 60 * 1000;
const OLDEST = 60 * DAY;
const SETS = 10;
const ANSWERS = 250;
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/;

const open = new Set(publicIds as string[]);
export const isPublic = (id: string) => open.has(id);

export type CarrySet = { id: string; title: string; at: number; answers: [string, number][] };

/* What was sent, less anything that isn't a set of answers to public questions. */
export function readSets(raw: unknown, now: number): CarrySet[] {
  if (!Array.isArray(raw)) return [];
  const seen = new Set<string>();
  return raw.slice(0, SETS).flatMap((x): CarrySet[] => {
    const s = (x ?? {}) as Record<string, unknown>;
    if (typeof s.id !== "string" || !UUID.test(s.id) || seen.has(s.id) || !s.answers || typeof s.answers !== "object") return [];
    seen.add(s.id);
    const answers = Object.entries(s.answers as Record<string, unknown>)
      .filter((a): a is [string, number] => open.has(a[0]) && Number.isInteger(a[1]) && (a[1] as number) >= 0 && (a[1] as number) <= 4)
      .slice(0, ANSWERS);
    if (!answers.length) return [];
    const at = Number.isFinite(s.at) ? Math.min(now, Math.max(now - OLDEST, Math.round(s.at as number))) : now;
    return [{ id: s.id, title: str(s.title, 100) || "Free practice", at, answers }];
  });
}

export const carryRoutes: Record<string, (c: Ctx) => Promise<Response>> = {
  "POST /api/study/carry": async (c) => {
    const me = await requireSession(c.db, c.request);
    await rateLimit(c.db, `carry:${me.user_id}`, 30, DAY);
    const sets = readSets((await body(c.request)).sets, Date.now());
    let added = 0;
    for (const s of sets) {
      const list = JSON.stringify(s.answers);
      // The set's id was made in the browser, so sending it twice (two tabs, a lost reply) adds it once, and an id
      // that belongs to anyone else's test touches nothing: the answers go in only with the attempt made here.
      const taken = await c.db.prepare("SELECT 1 FROM attempts WHERE id = ?").bind(s.id).first();
      if (taken) continue;
      const res = await c.db.batch([
        c.db.prepare(`INSERT INTO attempts (id, user_id, kind, mode, title, question_ids, started_at, finished_at, seconds, score, total)
          SELECT ?1, ?2, 'practice', 'tutor', ?3, json_group_array(s.id), ?4, ?4, NULL, sum(CASE WHEN json_extract(j.value, '$[1]') = s.answer THEN 1 ELSE 0 END), count(*)
          FROM json_each(?5) j JOIN served s ON s.id = json_extract(j.value, '$[0]') HAVING count(*) > 0`).bind(s.id, me.user_id, s.title, s.at, list),
        c.db.prepare(`INSERT INTO answers (attempt_id, idx, user_id, question_id, answer, checked, counted_at)
          SELECT ?1, row_number() OVER (ORDER BY j.key) - 1, ?2, s.id, json_extract(j.value, '$[1]'), 1, ?3
          FROM json_each(?4) j JOIN served s ON s.id = json_extract(j.value, '$[0]')`).bind(s.id, me.user_id, s.at, list),
      ]);
      added += res[1]!.meta.changes;
    }
    return json({ added });
  },
};
