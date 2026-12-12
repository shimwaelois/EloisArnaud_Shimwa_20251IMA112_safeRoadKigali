
-- ============================================================
-- Name:       Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group:      D
-- Project:    SafeRoad Kigali
-- Function:   fn_get_alert_status
-- Purpose:    Retrieve the status of an alert
-- ============================================================

CREATE OR REPLACE FUNCTION fn_get_alert_status (
    p_alert_id IN PATTERN_ALERT.ALERT_ID%TYPE
)
RETURN PATTERN_ALERT.STATUS%TYPE
IS
    v_status PATTERN_ALERT.STATUS%TYPE;
BEGIN
    IF p_alert_id IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20004,
            'Alert ID cannot be NULL.'
        );
    END IF;

    SELECT STATUS
    INTO v_status
    FROM PATTERN_ALERT
    WHERE ALERT_ID = p_alert_id;

    RETURN v_status;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20005,
            'No alert found with the supplied ID.'
        );

    WHEN TOO_MANY_ROWS THEN
        RAISE_APPLICATION_ERROR(
            -20006,
            'Multiple alerts found for this ID.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20007,
            'Unable to retrieve alert status: ' || SQLERRM
        );
END fn_get_alert_status;
/
