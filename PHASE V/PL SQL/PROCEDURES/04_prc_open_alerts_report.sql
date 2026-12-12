-- ============================================================
-- Name:       Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group:      D
-- Project:    SafeRoad Kigali
-- Procedure:  Report all OPEN alerts using BULK COLLECT
-- ============================================================

CREATE OR REPLACE PROCEDURE prc_open_alerts_report
IS
    CURSOR cur_open_alerts IS
        SELECT ALERT_ID, TIME_BAND_ID, ROAD_TYPE_ID,
               SEVERE_COUNT, THRESHOLD, STATUS
        FROM PATTERN_ALERT
        WHERE STATUS = 'OPEN'
        ORDER BY ALERT_ID;

    TYPE t_alert_list IS TABLE OF cur_open_alerts%ROWTYPE;
    v_alerts t_alert_list;
BEGIN
    OPEN cur_open_alerts;

    FETCH cur_open_alerts BULK COLLECT INTO v_alerts;

    CLOSE cur_open_alerts;

    DBMS_OUTPUT.PUT_LINE('OPEN ALERT REPORT');
    DBMS_OUTPUT.PUT_LINE('Total OPEN alerts: ' || v_alerts.COUNT);

    FOR i IN 1 .. v_alerts.COUNT LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Alert ID: ' || v_alerts(i).ALERT_ID ||
            ' | Time Band: ' || v_alerts(i).TIME_BAND_ID ||
            ' | Road Type: ' || v_alerts(i).ROAD_TYPE_ID ||
            ' | Severe Count: ' || v_alerts(i).SEVERE_COUNT ||
            ' | Threshold: ' || v_alerts(i).THRESHOLD
        );
    END LOOP;

EXCEPTION
    WHEN OTHERS THEN
        IF cur_open_alerts%ISOPEN THEN
            CLOSE cur_open_alerts;
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            'Unable to generate OPEN alert report: ' || SQLERRM
        );
END prc_open_alerts_report;
/