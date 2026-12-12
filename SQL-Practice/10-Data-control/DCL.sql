
-- =========================================
-- DATA CONTROL LANGUAGE (DCL)
-- File: DCL.sql
-- =========================================

-- 1. Grant SELECT permission
GRANT SELECT ON employees TO qa_user;

-- 2. Grant INSERT permission
GRANT INSERT ON employees TO qa_user;

-- 3. Grant UPDATE permission
GRANT UPDATE ON employees TO qa_user;

-- 4. Grant DELETE permission
GRANT DELETE ON employees TO qa_user;

-- 5. Grant multiple permissions
GRANT SELECT, INSERT, UPDATE
ON employees TO qa_user;

-- 6. Grant all available table privileges
GRANT ALL PRIVILEGES
ON employees TO qa_user;

-- 7. Revoke SELECT permission
REVOKE SELECT ON employees FROM qa_user;

-- 8. Revoke INSERT permission
REVOKE INSERT ON employees FROM qa_user;

-- 9. Revoke UPDATE permission
REVOKE UPDATE ON employees FROM qa_user;

-- 10. Revoke DELETE permission
REVOKE DELETE ON employees FROM qa_user;

-- 11. Revoke multiple permissions
REVOKE SELECT, INSERT
ON employees FROM qa_user;
