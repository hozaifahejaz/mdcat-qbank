-- The 7-day free trial (server/users.ts, startTrial). trial_ends_at: when it ends; NULL means the account never had one.
-- A new account starts its trial the first time it signs in, so an address nobody confirmed never starts one.
-- trial_mailed_at: when the "you have a free week" email went out (server/remind.ts). New sign-ups get no such email
-- (they see it in the app), so startTrial fills it in for them.
ALTER TABLE users ADD COLUMN trial_ends_at INTEGER;
ALTER TABLE users ADD COLUMN trial_mailed_at INTEGER;

-- Students who signed up before the trial existed get their week from now (Huzaifa, 25 Dec 2026), if they are on the
-- free plan and their email or phone is confirmed. Those with an email are sent the email above by the reminder job.
UPDATE users SET trial_ends_at = CAST(strftime('%s', 'now') AS INTEGER) * 1000 + 7 * 86400000
WHERE role = 'student' AND trial_ends_at IS NULL
  AND (plan = 'free' OR (plan_expires_at IS NOT NULL AND plan_expires_at <= CAST(strftime('%s', 'now') AS INTEGER) * 1000))
  AND (email_verified_at IS NOT NULL OR (email IS NULL AND phone IS NOT NULL));
