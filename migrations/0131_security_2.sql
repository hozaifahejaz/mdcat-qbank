-- Reports and hiding. Three open reports hide a question from new tests until a reviewer closes them. Each account now
-- has a small number of reports that count towards hiding at one time (server/study.ts); the rest are still saved and
-- shown to reviewers, but hide nothing. So a few accounts can no longer take large parts of the bank down.
ALTER TABLE reports ADD COLUMN counts INTEGER NOT NULL DEFAULT 1;

-- served and bank_served, word for word as before, except that open_reports only counts reports that count.
DROP VIEW IF EXISTS bank_served;
DROP VIEW IF EXISTS served;
CREATE VIEW served AS
SELECT
  q.id, q.subject, q.free, q.paper,
  CASE WHEN q.live_copy IS NULL THEN q.chapter ELSE json_extract(q.live_copy, '$.chapter') END AS chapter,
  CASE WHEN q.live_copy IS NULL THEN q.topic ELSE json_extract(q.live_copy, '$.topic') END AS topic,
  CASE WHEN q.live_copy IS NULL THEN q.difficulty ELSE json_extract(q.live_copy, '$.difficulty') END AS difficulty,
  CASE WHEN q.live_copy IS NULL THEN q.source ELSE json_extract(q.live_copy, '$.source') END AS source,
  CASE WHEN q.live_copy IS NULL THEN q.stem ELSE json_extract(q.live_copy, '$.stem') END AS stem,
  CASE WHEN q.live_copy IS NULL THEN q.options ELSE json_extract(q.live_copy, '$.options') END AS options,
  CASE WHEN q.live_copy IS NULL THEN q.answer ELSE json_extract(q.live_copy, '$.answer') END AS answer,
  CASE WHEN q.live_copy IS NULL THEN q.why ELSE json_extract(q.live_copy, '$.why') END AS why,
  CASE WHEN q.live_copy IS NULL THEN q.wrong ELSE json_extract(q.live_copy, '$.wrong') END AS wrong,
  (SELECT count(*) FROM reports r WHERE r.question_id = q.id AND r.status = 'open' AND r.counts = 1) AS open_reports,
  q.figure
FROM questions q
WHERE q.stage IN ('beta', 'live') OR q.live_copy IS NOT NULL;

CREATE VIEW bank_served AS
SELECT 'mdcat' AS bank, s.id, s.subject, s.chapter, s.topic, s.free, s.open_reports FROM served s
WHERE s.id NOT IN (SELECT id FROM questions WHERE mdcat = 0)
UNION ALL
SELECT b.bank, s.id, b.subject, b.chapter, s.topic, s.free, s.open_reports
FROM bank_questions b JOIN served s ON s.id = b.question_id;

-- The second step when staff sign in with a password: a 6-digit code sent to the account's email (server/routes.ts).
-- One row per account, replaced by each new code; only the code's hash is kept.
CREATE TABLE signin_codes (
  user_id TEXT PRIMARY KEY REFERENCES users (id) ON DELETE CASCADE,
  code_hash TEXT NOT NULL,
  expires_at INTEGER NOT NULL,
  tries INTEGER NOT NULL DEFAULT 0
);
