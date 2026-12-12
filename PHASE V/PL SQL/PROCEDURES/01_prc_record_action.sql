
-- ============================================================
-- Name:       Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group:      D
-- Project:    SafeRoad Kigali
-- Procedure:  prc_record_action
-- Purpose:    Record a police enforcement action
-- ============================================================

CREATE OR REPLACE PROCEDURE prc_record_action (
    p_alert_id    IN  ENFORCEMENT_ACTION.ALERT_ID%TYPE,
    p_action_type IN  ENFORCEMENT_ACTION.ACTION_TYPE%TYPE,
    p_notes       IN  ENFORCEMENT_ACTION.NOTES%TYPE,
    p_recorded_by IN  ENFORCEMENT_ACTION.RECORDED_BY%TYPE,
    p_action_id   OUT ENFORCEMENT_ACTION.ACTION_ID%TYPE,
    p_message     OUT VARCHAR2
)
IS
    v_alert_status PATTERN_ALERT.STATUS%TYPE;
BEGIN
    SAVEPOINT action_start;

    p_action_id := NULL;

    IF p_alert_id IS NULL OR p_action_type IS NULL
       OR p_recorded_by IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20020,
            'Alert ID, action type, and officer name are required.'
        );
    END IF;

    SELECT STATUS
    INTO v_alert_status
    FROM PATTERN_ALERT
    WHERE ALERT_ID = p_alert_id;

    IF v_alert_status <> 'OPEN' THEN
        RAISE_APPLICATION_ERROR(
            -20021,
            'An enforcement action can only be recorded for an OPEN alert.'
        );
    END IF;

    p_action_id := seq_action_id.NEXTVAL;

    INSERT INTO ENFORCEMENT_ACTION (
        ACTION_ID,
        ALERT_ID,
        ACTION_TYPE,
        ACTION_DATE,
        NOTES,
        RECORDED_BY
    )
    VALUES (
        p_action_id,
        p_alert_id,
        p_action_type,
        SYSDATE,
        p_notes,
        p_recorded_by
    );

    p_message := 'Enforcement action recorded successfully.';

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK TO action_start;
        p_action_id := NULL;
        p_message := 'No alert exists with the supplied ID.';

    WHEN OTHERS THEN
        ROLLBACK TO action_start;
        p_action_id := NULL;

        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            p_message := SQLERRM;
        ELSE
            p_message := 'Unable to record enforcement action: ' || SQLERRM;
        END IF;
END prc_record_action;
/
