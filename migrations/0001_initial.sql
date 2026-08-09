PRAGMA foreign_keys = ON;

CREATE TABLE app_config (
  key TEXT PRIMARY KEY,
  encrypted_value TEXT NOT NULL,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE license_activation (
  id TEXT PRIMARY KEY,
  license_fingerprint TEXT NOT NULL UNIQUE,
  owner_email TEXT NOT NULL,
  activated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE COLLATE NOCASE,
  password_hash TEXT NOT NULL,
  password_salt TEXT NOT NULL,
  role TEXT NOT NULL CHECK (role IN ('owner', 'user')),
  credit_balance INTEGER NOT NULL DEFAULT 0 CHECK (credit_balance >= 0),
  is_active INTEGER NOT NULL DEFAULT 1 CHECK (is_active IN (0, 1)),
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE sessions (
  token_hash TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  expires_at TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_sessions_user_id ON sessions(user_id);
CREATE INDEX idx_sessions_expires_at ON sessions(expires_at);

CREATE TABLE projects (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  duration INTEGER NOT NULL CHECK (duration IN (10, 20)),
  product_description TEXT NOT NULL DEFAULT '',
  audience TEXT NOT NULL DEFAULT 'Pengguna Malaysia',
  tone TEXT NOT NULL DEFAULT 'natural',
  status TEXT NOT NULL CHECK (status IN ('draft', 'planning', 'generating', 'complete', 'failed')),
  product_object_key TEXT,
  talent_object_key TEXT,
  plan_json TEXT,
  public_error_code TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_projects_user_created ON projects(user_id, created_at DESC);

CREATE TABLE video_jobs (
  id TEXT PRIMARY KEY,
  project_id TEXT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
  scene_number INTEGER NOT NULL CHECK (scene_number IN (1, 2)),
  external_task_id TEXT UNIQUE,
  status TEXT NOT NULL CHECK (status IN ('created', 'submitted', 'generating', 'complete', 'failed')),
  output_object_key TEXT,
  credits_reserved INTEGER NOT NULL DEFAULT 0,
  provider_credits_used REAL,
  last_checked_at TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, scene_number)
);

CREATE INDEX idx_video_jobs_status ON video_jobs(status, updated_at);

CREATE TABLE credit_ledger (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  amount INTEGER NOT NULL,
  entry_type TEXT NOT NULL CHECK (entry_type IN ('topup', 'reserve', 'refund', 'adjustment')),
  reference_id TEXT NOT NULL,
  note TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id, entry_type, reference_id)
);

CREATE INDEX idx_credit_ledger_user_created ON credit_ledger(user_id, created_at DESC);
