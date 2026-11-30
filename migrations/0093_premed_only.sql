-- Pre-medical only (Huzaifa 2026-11-30): the live database keeps FSc, MDCAT, NUMS and AKU, nothing else.
--
-- A full copy of the database as it was before this ran is in the D1 database mdcat-qbank-archive (made 2026-11-30),
-- and every question removed here was added by a migration in this folder (0070-0072, 0080-0084, 0100 and 0101), so any of it can come back.
--
-- Removed:
-- * the bank listings of every bank that isn't pre-medical: the engineering banks (eng1, eng2, ecat, net), the LAT
--   bank (lat) and the Army intelligence tests (amc). Questions those banks share with pre-medical stay, since they
--   are still in the MDCAT, NUMS, AKU or FSc banks.
-- * the questions that were only in those banks: off the MDCAT syllabus (mdcat = 0) and in no FSc, NUMS or AKU bank.
--   These are the LAT subjects, FSc Maths and the engineering-only English and intelligence questions.
-- * staff test attempts that used those questions (no student ever saw them; their banks were staff-only).

CREATE TABLE premed_gone AS
SELECT id FROM questions
WHERE mdcat = 0
  AND id NOT IN (SELECT question_id FROM bank_questions WHERE bank IN ('fsc1', 'fsc2', 'nums', 'aku'));

CREATE TABLE premed_gone_attempts AS
SELECT DISTINCT attempt_id AS id FROM answers WHERE question_id IN (SELECT id FROM premed_gone);

DELETE FROM answers WHERE attempt_id IN (SELECT id FROM premed_gone_attempts);
DELETE FROM attempts WHERE id IN (SELECT id FROM premed_gone_attempts);
DELETE FROM bookmarks WHERE question_id IN (SELECT id FROM premed_gone);
DELETE FROM reports WHERE question_id IN (SELECT id FROM premed_gone);
DELETE FROM pack_questions WHERE question_id IN (SELECT id FROM premed_gone);

DELETE FROM bank_questions WHERE bank NOT IN ('fsc1', 'fsc2', 'nums', 'aku');
DELETE FROM questions WHERE id IN (SELECT id FROM premed_gone);
DELETE FROM mock_sets WHERE bank NOT IN ('mdcat', 'nums', 'aku', 'fsc1', 'fsc2');

DROP TABLE premed_gone_attempts;
DROP TABLE premed_gone;
