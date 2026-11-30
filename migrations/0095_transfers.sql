-- Payments sent straight to our bank account (bank app, Raast, JazzCash or Easypaisa), in server/pay.ts. The student
-- uploads a screenshot of the transfer; an admin approves it on /admin/payments and the plan opens. An approved
-- transfer also gets a row in payments (same id) so it shows with the card receipts and counts once.
CREATE TABLE IF NOT EXISTS transfers (
  id TEXT PRIMARY KEY,                 -- tr_...
  user_id TEXT NOT NULL,
  plan TEXT NOT NULL CHECK (plan IN ('season', 'monthly')),
  amount INTEGER NOT NULL,             -- rupees the student was asked to send
  via TEXT NOT NULL CHECK (via IN ('bank', 'raast', 'jazzcash', 'easypaisa')),
  reference TEXT NOT NULL DEFAULT '',  -- the transaction id or sender name the student typed
  proof TEXT NOT NULL,                 -- the screenshot, a small JPEG as a data: address
  status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected')),
  note TEXT NOT NULL DEFAULT '',       -- why it was not accepted
  created_at INTEGER NOT NULL,
  decided_at INTEGER,
  decided_by TEXT
);
CREATE INDEX IF NOT EXISTS transfers_status ON transfers (status, created_at);
CREATE INDEX IF NOT EXISTS transfers_user ON transfers (user_id, created_at);
