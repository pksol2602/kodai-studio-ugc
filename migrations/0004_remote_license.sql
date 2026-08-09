ALTER TABLE license_activation ADD COLUMN encrypted_license_key TEXT;
ALTER TABLE license_activation ADD COLUMN installation_id TEXT;
ALTER TABLE license_activation ADD COLUMN markas_license_id TEXT;
ALTER TABLE license_activation ADD COLUMN remote_managed INTEGER NOT NULL DEFAULT 0 CHECK(remote_managed IN (0,1));
ALTER TABLE license_activation ADD COLUMN last_checked_at TEXT;
