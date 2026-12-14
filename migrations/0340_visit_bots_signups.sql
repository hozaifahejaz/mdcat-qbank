-- Visitors page, round three (server/visits.ts).
--
-- Bots that run a full browser were being counted as people: on most days since early December about half the
-- "visitors" were one-page views from Beijing and from desktop Linux machines around the world, with no site sending
-- them. Each view now carries the reason it looks like a bot ('' for a person), and those views are left out of every
-- number and only counted as kept out. The provider's name (PTCL, Jazz, Zong and so on) is kept with each view too.
ALTER TABLE page_views ADD COLUMN bot TEXT NOT NULL DEFAULT '';
ALTER TABLE page_views ADD COLUMN net TEXT NOT NULL DEFAULT '';

-- Bot visitors kept out, and accounts made, per finished day.
ALTER TABLE visit_days ADD COLUMN bots INTEGER NOT NULL DEFAULT 0;
ALTER TABLE visit_days ADD COLUMN signups INTEGER NOT NULL DEFAULT 0;

-- A new account tied to the visitor who made it that day (the same day-salted visitor as page_views, nothing more), so
-- the Visitors page can say which sources and first pages lead to sign-ups. Kept as long as the raw views.
CREATE TABLE IF NOT EXISTS visit_goals (
  day TEXT NOT NULL,
  visitor TEXT NOT NULL,
  goal TEXT NOT NULL,                      -- 'signup'
  created_at INTEGER NOT NULL,
  PRIMARY KEY (day, visitor, goal)
) WITHOUT ROWID;

-- The raw views still held (the last eight days) are marked where the pattern is plain: views from China that no site
-- sent, and desktop Linux views from outside Pakistan that no site sent. The finished days among them are then summed
-- again on the next visit, with bots left out, each visitor's source and first page worked out from their own views.
UPDATE page_views SET bot = 'pattern'
  WHERE bot = '' AND referrer = '' AND (country = 'CN' OR (os = 'Linux' AND device = 'desktop' AND country NOT IN ('PK', '')));
DELETE FROM visit_stats WHERE day IN (SELECT DISTINCT day FROM page_views);
DELETE FROM visit_days WHERE day IN (SELECT DISTINCT day FROM page_views);
