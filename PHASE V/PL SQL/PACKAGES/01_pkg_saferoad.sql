-- ============================================================
-- Name:       Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group:      D
-- Project:    SafeRoad Kigali
-- Package:    SafeRoad business functions
-- ============================================================

CREATE OR REPLACE PACKAGE pkg_saferoad AS

    FUNCTION fn_party_count (
        p_crash_id IN NUMBER
    ) RETURN NUMBER;

    FUNCTION fn_get_alert_status (
        p_alert_id IN NUMBER
    ) RETURN VARCHAR2;

    FUNCTION fn_validate_age (
        p_age IN NUMBER
    ) RETURN VARCHAR2;

    FUNCTION fn_severe_count (
        p_time_band_id IN NUMBER,
        p_road_type_id IN NUMBER,
        p_severe_outcome IN NUMBER
    ) RETURN NUMBER;

END pkg_saferoad;
/
CREATE OR REPLACE PACKAGE BODY pkg_saferoad AS

    -- Private helper
    PROCEDURE check_positive_id(p_id IN NUMBER)
    IS
    BEGIN
        IF p_id IS NULL OR p_id <= 0 THEN
            RAISE_APPLICATION_ERROR(-20050, 'ID must be positive.');
        END IF;
    END check_positive_id;


    FUNCTION fn_party_count(p_crash_id IN NUMBER)
    RETURN NUMBER
    IS
        v_count NUMBER;
    BEGIN
        check_positive_id(p_crash_id);

        SELECT COUNT(*)
        INTO v_count
        FROM CRASH_PARTY
        WHERE CRASH_ID = p_crash_id;

        RETURN v_count;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END fn_party_count;


    FUNCTION fn_get_alert_status(p_alert_id IN NUMBER)
    RETURN VARCHAR2
    IS
        v_status PATTERN_ALERT.STATUS%TYPE;
    BEGIN
        check_positive_id(p_alert_id);

        SELECT STATUS
        INTO v_status
        FROM PATTERN_ALERT
        WHERE ALERT_ID = p_alert_id;

        RETURN v_status;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20055, 'Alert not found.');
        WHEN OTHERS THEN
            RAISE;
    END fn_get_alert_status;


    FUNCTION fn_validate_age(p_age IN NUMBER)
    RETURN VARCHAR2
    IS
    BEGIN
        IF p_age IS NULL THEN
            RETURN 'UNKNOWN';
        ELSIF p_age BETWEEN 0 AND 100 THEN
            RETURN 'VALID';
        ELSE
            RETURN 'INVALID';
        END IF;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END fn_validate_age;


    FUNCTION fn_severe_count(
        p_time_band_id IN NUMBER,
        p_road_type_id IN NUMBER,
        p_severe_outcome IN NUMBER
    ) RETURN NUMBER
    IS
        v_count NUMBER;
    BEGIN
        check_positive_id(p_time_band_id);
        check_positive_id(p_road_type_id);

        IF p_severe_outcome IS NULL OR p_severe_outcome NOT IN (0, 1) THEN
            RAISE_APPLICATION_ERROR(-20051, 'Outcome must be 0 or 1.');
        END IF;

        SELECT COUNT(*)
        INTO v_count
        FROM "CRASH"
        WHERE TIME_BAND_ID = p_time_band_id
          AND ROAD_TYPE_ID = p_road_type_id
          AND OUTCOME = p_severe_outcome;

        RETURN v_count;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END fn_severe_count;

END pkg_saferoad;
/