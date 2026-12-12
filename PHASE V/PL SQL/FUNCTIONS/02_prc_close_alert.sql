-- ============================================================
-- Name:       Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group:      D
-- Project:    SafeRoad Kigali
-- Procedure:  Close an OPEN alert after enforcement action
-- ============================================================

CREATE OR REPLACE PROCEDURE prc_close_alert (
    p_alert_id IN PATTERN_ALERT.ALERT_ID%TYPE,
    p_message  OUT VARCHAR2
)
IS
    v_status PATTERN_ALERT.STATUS%TYPE;
    v_action_count NUMBER;
BEGIN
    SAVEPOINT close_alert_start;

    IF p_alert_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20030, 'Alert ID is required.');
    END IF;

    SELECT STATUS
    INTO v_status
    FROM PATTERN_ALERT
    WHERE ALERT_ID = p_alert_id
    FOR UPDATE;

    IF v_status = 'CLOSED' THEN
        RAISE_APPLICATION_ERROR(-20031, 'This alert is already closed.');
    END IF;

    SELECT COUNT(*)
    INTO v_action_count
    FROM ENFORCEMENT_ACTION
    WHERE ALERT_ID = p_alert_id;

    IF v_action_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20032, 'Record an enforcement action before closing this alert.');
    END IF;

    UPDATE PATTERN_ALERT
    SET STATUS = 'CLOSED',
        CLOSED_AT = SYSTIMESTAMP
    WHERE ALERT_ID = p_alert_id;

    p_message := 'Alert closed successfully.';

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK TO close_alert_start;
        p_message := 'No alert exists with the supplied ID.';

    WHEN OTHERS THEN
        ROLLBACK TO close_alert_start;

        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            p_message := SQLERRM;
        ELSE
            p_message := 'Unable to close alert: ' || SQLERRM;
        END IF;
END prc_close_alert;
/