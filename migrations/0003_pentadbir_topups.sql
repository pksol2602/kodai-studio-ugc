CREATE TABLE topup_settings (
  id TEXT PRIMARY KEY CHECK (id = 'default'),
  manual_enabled INTEGER NOT NULL DEFAULT 1 CHECK (manual_enabled IN (0, 1)),
  whatsapp_number TEXT NOT NULL DEFAULT '',
  whatsapp_message TEXT NOT NULL DEFAULT 'Hai, saya ingin top-up {package} ({credits} kredit) dengan harga {price}.',
  auto_enabled INTEGER NOT NULL DEFAULT 0 CHECK (auto_enabled IN (0, 1)),
  gateway TEXT CHECK (gateway IN ('bayarcash', 'toyyibpay') OR gateway IS NULL),
  encrypted_gateway_config TEXT,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO topup_settings (id) VALUES ('default');

CREATE TABLE credit_packages (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  credits INTEGER NOT NULL CHECK (credits > 0),
  price_sen INTEGER NOT NULL CHECK (price_sen > 0),
  is_active INTEGER NOT NULL DEFAULT 1 CHECK (is_active IN (0, 1)),
  sort_order INTEGER NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_credit_packages_active_sort ON credit_packages(is_active, sort_order, price_sen);

CREATE TABLE topup_orders (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  package_id TEXT NOT NULL REFERENCES credit_packages(id),
  provider TEXT NOT NULL CHECK (provider IN ('bayarcash', 'toyyibpay')),
  provider_reference TEXT UNIQUE,
  amount_sen INTEGER NOT NULL CHECK (amount_sen > 0),
  credits INTEGER NOT NULL CHECK (credits > 0),
  status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'paid', 'failed', 'cancelled')),
  raw_payload TEXT NOT NULL DEFAULT '{}',
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  paid_at TEXT,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_topup_orders_user_created ON topup_orders(user_id, created_at DESC);
CREATE INDEX idx_topup_orders_status_created ON topup_orders(status, created_at);

CREATE TRIGGER grant_paid_topup_credits
AFTER UPDATE OF status ON topup_orders
WHEN OLD.status <> 'paid' AND NEW.status = 'paid'
BEGIN
  UPDATE users
  SET credit_balance = credit_balance + NEW.credits,
      updated_at = CURRENT_TIMESTAMP
  WHERE id = NEW.user_id
    AND NOT EXISTS (
      SELECT 1 FROM credit_ledger
      WHERE entry_type = 'topup' AND reference_id = NEW.id
    );

  INSERT OR IGNORE INTO credit_ledger (id, user_id, amount, entry_type, reference_id, note)
  VALUES ('topup:' || NEW.id, NEW.user_id, NEW.credits, 'topup', NEW.id, 'Top-up pembayaran automatik');
END;
