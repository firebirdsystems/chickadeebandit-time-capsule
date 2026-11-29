-- Index every column that holds a hub file id.
--
-- Under `file_acls.read: "rows"` a file opens for a member who can read a row
-- naming it, so every photo, thumbnail and download that is not the caller's
-- own upload looks its id up in these columns. Without an index each lookup
-- read the whole table.
CREATE INDEX IF NOT EXISTS app_time_capsule__attachments_file_ref_idx
  ON app_time_capsule__attachments (file_ref);
