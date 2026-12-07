-- Five options. Doctor exams (FCPS Part 1, PGET) have five options a question, A to E; everything else keeps four.
-- The options are already a JSON array of any length, but questions.answer is limited to 0..3 by a CHECK made in
-- migrations/0002, and SQLite can't change a CHECK without rebuilding the table. Rebuilding questions would cascade
-- deletes into bank_questions and the other tables that point at it, so instead a question whose key is E (index 4)
-- keeps answer = 0 and answer_key = 4. Every reader takes COALESCE(answer_key, answer) (server/admin.ts KEY_SQL).
ALTER TABLE questions ADD COLUMN answer_key INTEGER CHECK (answer_key IS NULL OR answer_key BETWEEN 0 AND 4);

-- served and bank_served, word for word as in 0131, except that the key reads answer_key first.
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
  CASE WHEN q.live_copy IS NULL THEN COALESCE(q.answer_key, q.answer) ELSE json_extract(q.live_copy, '$.answer') END AS answer,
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
