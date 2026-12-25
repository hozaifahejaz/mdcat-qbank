-- One email the day after a paid plan ends (server/remind.ts, planEnded). The column holds the plan_expires_at that was
-- written about, so a student who renews and later lets the new plan end gets one email for that end too.
ALTER TABLE users ADD COLUMN ended_mailed_at INTEGER;
