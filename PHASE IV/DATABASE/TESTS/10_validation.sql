-- Name: Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group: D
-- Project: SafeRoad Kigali
-- Phase IV - Task 10: Final Validation

-- 1. Main table row counts
SELECT 'CRASH' AS table_name, COUNT(*) AS total FROM CRASH
UNION ALL
SELECT 'CRASH_PARTY', COUNT(*) FROM CRASH_PARTY
UNION ALL
SELECT 'CRASH_PERSON', COUNT(*) FROM CRASH_PERSON
UNION ALL
SELECT 'PATTERN_ALERT', COUNT(*) FROM PATTERN_ALERT
UNION ALL
SELECT 'ENFORCEMENT_ACTION', COUNT(*) FROM ENFORCEMENT_ACTION
UNION ALL
SELECT 'AUDIT_LOG', COUNT(*) FROM AUDIT_LOG;

-- 2. Check orphan crash parties
SELECT COUNT(*) AS orphan_parties
FROM CRASH_PARTY cp
WHERE NOT EXISTS (
    SELECT 1 FROM CRASH c
    WHERE c.crash_id = cp.crash_id
);

-- 3. Check orphan crash persons
SELECT COUNT(*) AS orphan_persons
FROM CRASH_PERSON p
WHERE NOT EXISTS (
    SELECT 1 FROM CRASH c
    WHERE c.crash_id = p.crash_id
);

-- 4. Check table constraint status
SELECT COUNT(*) AS invalid_table_constraints
FROM USER_CONSTRAINTS
WHERE constraint_type <> 'O'
AND (status <> 'ENABLED' OR validated <> 'VALIDATED');