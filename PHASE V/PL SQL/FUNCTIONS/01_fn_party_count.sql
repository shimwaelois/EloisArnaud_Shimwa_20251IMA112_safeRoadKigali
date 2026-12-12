
-- ============================================================
-- Name:       Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group:      D
-- Project:    SafeRoad Kigali
-- Function:   fn_party_count
-- Purpose:    Count parties involved in a crash
-- ============================================================

CREATE OR REPLACE FUNCTION fn_party_count (
    p_crash_id IN CRASH_PARTY.CRASH_ID%TYPE
)
RETURN NUMBER
IS
    v_party_count NUMBER;
BEGIN
    IF p_crash_id IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Crash ID cannot be NULL.'
        );
    END IF;

    SELECT COUNT(*)
    INTO v_party_count
    FROM CRASH_PARTY
    WHERE CRASH_ID = p_crash_id;

    RETURN v_party_count;

EXCEPTION
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'Invalid value supplied for crash ID.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'Unable to count crash parties: ' || SQLERRM
        );
END fn_party_count;
/
