CREATE TABLE studio_settings (
  id TEXT PRIMARY KEY CHECK (id = 'default'),
  brand_name TEXT NOT NULL DEFAULT 'Studio UGC',
  accent_color TEXT NOT NULL DEFAULT '#dfff4f',
  hero_title TEXT NOT NULL DEFAULT 'Video UGC produk, siap dalam beberapa minit.',
  hero_description TEXT NOT NULL DEFAULT 'Muat naik gambar produk, pilih gaya dan biarkan studio menjana video jualan anda.',
  cta_label TEXT NOT NULL DEFAULT 'Mula jana video',
  support_whatsapp TEXT NOT NULL DEFAULT '',
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO studio_settings (id) VALUES ('default');

CREATE TABLE email_settings (
  id TEXT PRIMARY KEY CHECK (id = 'default'),
  encrypted_api_key TEXT,
  from_name TEXT NOT NULL DEFAULT 'Studio UGC',
  from_email TEXT NOT NULL DEFAULT '',
  reply_to TEXT NOT NULL DEFAULT '',
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO email_settings (id) VALUES ('default');

CREATE TABLE password_reset_tokens (
  token_hash TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  expires_at TEXT NOT NULL,
  used_at TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_password_reset_user ON password_reset_tokens(user_id, created_at DESC);
CREATE INDEX idx_password_reset_expiry ON password_reset_tokens(expires_at);

CREATE TABLE auth_attempts (
  attempt_key TEXT PRIMARY KEY,
  attempt_type TEXT NOT NULL CHECK (attempt_type IN ('login', 'reset')),
  attempt_count INTEGER NOT NULL DEFAULT 0,
  window_started_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  locked_until TEXT,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_auth_attempts_updated ON auth_attempts(updated_at);
