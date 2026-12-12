
CREATE OR REPLACE FUNCTION fn_severe_count (
    p_time_band_id IN NUMBER,
    p_road_type_id IN NUMBER,
    p_severe_outcome IN NUMBER
)
RETURN NUMBER
IS
    v_severe_count NUMBER;
BEGIN
    IF p_time_band_id IS NULL
       OR p_road_type_id IS NULL
       OR p_severe_outcome IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20010,
            'Time band, road type, and outcome code are required.'
        );
    END IF;

    SELECT COUNT(*)
    INTO v_severe_count
    FROM "CRASH"
    WHERE TIME_BAND_ID = p_time_band_id
      AND ROAD_TYPE_ID = p_road_type_id
      AND OUTCOME = p_severe_outcome;

    RETURN v_severe_count;

EXCEPTION
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20011,
            'Invalid input supplied for severe crash count.'
        );

    WHEN OTHERS THEN
        IF SQLCODE <= -20000 AND SQLCODE >= -20999 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20012,
                'Unable to count severe crashes: ' || SQLERRM
            );
        END IF;
END fn_severe_count;
/
