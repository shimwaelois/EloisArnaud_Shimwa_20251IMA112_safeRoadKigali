
-- ============================================================
-- Name:       Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group:      D
-- Project:    SafeRoad Kigali
-- Test:       Transaction Management
-- ============================================================

SET SERVEROUTPUT ON;

-- TEST 1: SAVEPOINT AND ROLLBACK

INSERT INTO AUDIT_LOG
(LOG_ID, TABLE_NAME, ACTION, CHANGED_BY, CHANGED_AT, DETAILS)
VALUES
(9001, 'CRASH', 'INSERT', 'Phase V Test',
 SYSTIMESTAMP, 'Temporary transaction test');

SAVEPOINT test_savepoint;

INSERT INTO AUDIT_LOG
(LOG_ID, TABLE_NAME, ACTION, CHANGED_BY, CHANGED_AT, DETAILS)
VALUES
(9002, 'CRASH', 'UPDATE', 'Phase V Test',
 SYSTIMESTAMP, 'This record will be rolled back');

SELECT COUNT(*) AS BEFORE_ROLLBACK
FROM AUDIT_LOG;

ROLLBACK TO test_savepoint;

SELECT COUNT(*) AS AFTER_ROLLBACK
FROM AUDIT_LOG;

-- TEST 2: COMMIT

COMMIT;

SELECT *
FROM AUDIT_LOG
WHERE LOG_ID = 9001;

-- TEST 3: FAILED TRANSACTION

DECLARE
    v_before NUMBER;
    v_after NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_before
    FROM AUDIT_LOG WHERE LOG_ID = 9003;

    SAVEPOINT failed_test_start;

    BEGIN
        INSERT INTO AUDIT_LOG
        (LOG_ID, TABLE_NAME, ACTION, CHANGED_BY, CHANGED_AT, DETAILS)
        VALUES
        (9003, 'CRASH', 'INVALID', 'Phase V Test',
         SYSTIMESTAMP, 'Invalid transaction test');

    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Expected error: ' || SQLERRM);
            ROLLBACK TO failed_test_start;
    END;

    SELECT COUNT(*) INTO v_after
    FROM AUDIT_LOG WHERE LOG_ID = 9003;

    DBMS_OUTPUT.PUT_LINE('Before: ' || v_before);
    DBMS_OUTPUT.PUT_LINE('After: ' || v_after);
END;
/

-- TEST CLEANUP

DELETE FROM AUDIT_LOG WHERE LOG_ID = 9001;
COMMIT;
