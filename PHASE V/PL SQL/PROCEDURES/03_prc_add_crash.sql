-- ============================================================
-- Name:       Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group:      D
-- Project:    SafeRoad Kigali
-- Procedure:  Add a new crash record
-- ============================================================

CREATE OR REPLACE PROCEDURE prc_add_crash (
    p_crash_id          IN OUT NUMBER,
    p_outcome           IN NUMBER,
    p_day_crash         IN NUMBER,
    p_time_band_id      IN NUMBER,
    p_road_type_id      IN NUMBER,
    p_road_condition_id IN NUMBER,
    p_weather_id        IN NUMBER,
    p_visibility        IN NUMBER,
    p_crash_type_id     IN NUMBER,
    p_entered_by        IN VARCHAR2,
    p_message           OUT VARCHAR2
)
IS
BEGIN
    SAVEPOINT add_crash_start;

    IF p_crash_id IS NULL THEN
        p_crash_id := seq_crash_id.NEXTVAL;
    END IF;

    IF p_outcome IS NOT NULL AND p_outcome NOT IN (0, 1) THEN
        RAISE_APPLICATION_ERROR(-20040, 'Outcome must be 0 or 1.');
    END IF;

    IF p_day_crash IS NOT NULL AND p_day_crash NOT BETWEEN 1 AND 7 THEN
        RAISE_APPLICATION_ERROR(-20041, 'Day must be between 1 and 7.');
    END IF;

    IF p_visibility IS NOT NULL AND p_visibility NOT BETWEEN 1 AND 3 THEN
        RAISE_APPLICATION_ERROR(-20042, 'Visibility must be between 1 and 3.');
    END IF;

    INSERT INTO "CRASH" (
        CRASH_ID, OUTCOME, DAY_CRASH, TIME_BAND_ID,
        ROAD_TYPE_ID, ROAD_CONDITION_ID, WEATHER_ID,
        VISIBILITY, CRASH_TYPE_ID, ENTERED_BY, CREATED_AT
    )
    VALUES (
        p_crash_id, p_outcome, p_day_crash, p_time_band_id,
        p_road_type_id, p_road_condition_id, p_weather_id,
        p_visibility, p_crash_type_id, p_entered_by, SYSTIMESTAMP
    );

    p_message := 'Crash record added successfully.';

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        ROLLBACK TO add_crash_start;
        p_message := 'A crash record with this ID already exists.';

    WHEN OTHERS THEN
        ROLLBACK TO add_crash_start;

        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            p_message := SQLERRM;
        ELSE
            p_message := 'Unable to add crash record: ' || SQLERRM;
        END IF;
END prc_add_crash;
/