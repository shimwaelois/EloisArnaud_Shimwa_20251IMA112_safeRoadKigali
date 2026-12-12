
-- Name: Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group: D
-- Project: SafeRoad Kigali
-- Phase VI: Audit Queries

-- View all allowed and denied attempts
SELECT
    AUDIT_ID,
    DB_USER,
    ACTION_DATE,
    TABLE_NAME,
    OPERATION,
    RESULT,
    DETAILS
FROM SAFEROAD_AUDIT
ORDER BY AUDIT_ID DESC;

-- Count allowed and denied attempts
SELECT RESULT, COUNT(*) AS TOTAL_ATTEMPTS
FROM SAFEROAD_AUDIT
GROUP BY RESULT;
