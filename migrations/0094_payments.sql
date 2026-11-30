-- Card payments through Whop (server/pay.ts). One row per paid Whop payment, keyed by Whop's payment id, so the same
-- payment reported twice (the return page and the webhook) opens the plan only once.
CREATE TABLE IF NOT EXISTS payments (
  id TEXT PRIMARY KEY,                 -- Whop payment id, pay_...
  user_id TEXT NOT NULL,
  plan TEXT NOT NULL CHECK (plan IN ('season', 'monthly')),
  amount INTEGER NOT NULL,             -- rupees
  currency TEXT NOT NULL DEFAULT 'pkr',
  method TEXT NOT NULL DEFAULT 'card',
  status TEXT NOT NULL DEFAULT 'paid' CHECK (status IN ('paid', 'refunded')),
  created_at INTEGER NOT NULL,
  granted_at INTEGER,                  -- when the plan was opened for it
  refunded_at INTEGER
);
CREATE INDEX IF NOT EXISTS payments_user ON payments (user_id, created_at);
