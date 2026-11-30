-- Reminder emails before a paid plan ends. Plans never renew by themselves, so one email goes out three days before
-- the end. reminders records each one so it is sent once; jobs holds when the daily look last ran.
CREATE TABLE IF NOT EXISTS reminders (
  user_id TEXT NOT NULL,
  expires_at INTEGER NOT NULL,
  sent_at INTEGER NOT NULL,
  PRIMARY KEY (user_id, expires_at)
);
CREATE TABLE IF NOT EXISTS jobs (name TEXT PRIMARY KEY, ran_at INTEGER NOT NULL);
INSERT OR IGNORE INTO jobs (name, ran_at) VALUES ('remind', 0);
