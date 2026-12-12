
-- ============================================================
-- Name:       Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group:      D
-- Project:    SafeRoad Kigali
-- Function:   fn_validate_age
-- Purpose:    Validate a person's age
-- ============================================================

CREATE OR REPLACE FUNCTION fn_validate_age (
    p_age IN CRASH_PERSON.AGE%TYPE
)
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
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20008,
            'Invalid age value supplied.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20009,
            'Unable to validate age: ' || SQLERRM
        );
END fn_validate_age;
/
