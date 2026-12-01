-- الحظر: عنوان IP أو جهاز (معرّف المستخدم)، وآخر عنوان IP لكل شخص
CREATE TABLE IF NOT EXISTS bans (
  value TEXT PRIMARY KEY,       -- 'ip:<عنوان>' أو 'uid:<معرّف>'
  kind TEXT NOT NULL,           -- ip | uid
  user_id TEXT,                 -- الشخص المرتبط (إن وُجد)
  name TEXT,                    -- اسمه وقت الحظر (يبقى حتى لو حُذفت بياناته)
  reason TEXT,
  created INTEGER NOT NULL
);
ALTER TABLE users ADD COLUMN last_ip TEXT;
