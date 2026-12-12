
-- Name: Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group: D
-- Project: SafeRoad Kigali
-- Phase IV: View Creation

-- VIEW 1: Crash Reporting View (JOIN)

CREATE OR REPLACE VIEW vw_crash_reporting AS
SELECT
    c.crash_id,
    c.outcome,
    c.day_crash,
    tb.time_band_name,
    rt.road_type_name,
    rc.road_condition_name,
    wc.weather_name,
    ct.crash_type_name,
    c.visibility,
    c.created_at
FROM CRASH c
LEFT JOIN TIME_BAND tb
    ON c.time_band_id = tb.time_band_id
LEFT JOIN ROAD_TYPE rt
    ON c.road_type_id = rt.road_type_id
LEFT JOIN ROAD_CONDITION rc
    ON c.road_condition_id = rc.road_condition_id
LEFT JOIN WEATHER_CONDITION wc
    ON c.weather_id = wc.weather_id
LEFT JOIN CRASH_TYPE ct
    ON c.crash_type_id = ct.crash_type_id;

-- VIEW 2: Crash Summary View (GROUP BY)

CREATE OR REPLACE VIEW vw_crash_summary AS
SELECT
    tb.time_band_name,
    rt.road_type_name,
    COUNT(c.crash_id) AS total_crashes
FROM CRASH c
LEFT JOIN TIME_BAND tb
    ON c.time_band_id = tb.time_band_id
LEFT JOIN ROAD_TYPE rt
    ON c.road_type_id = rt.road_type_id
GROUP BY
    tb.time_band_name,
    rt.road_type_name;

-- VIEW 3: Protected View (READ ONLY)

CREATE OR REPLACE VIEW vw_vehicle_type_readonly AS
SELECT
    vehicle_type_id,
    vehicle_type_name,
    vehicle_category
FROM VEHICLE_TYPE
WITH READ ONLY;
