
-- Name: Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group: D
-- Project: SafeRoad Kigali
-- Phase IV: Staging Table

CREATE TABLE STG_ROAD_CRASH (
    outcome VARCHAR2(50),
    day_crash VARCHAR2(50),
    hour_crash VARCHAR2(50),
    road_type VARCHAR2(50),
    road_condition VARCHAR2(50),
    weather_condition VARCHAR2(50),
    visibility VARCHAR2(50),
    type_vehicle VARCHAR2(50),
    type_vehicle2 VARCHAR2(50),
    gender VARCHAR2(50),
    crash_type VARCHAR2(50),
    age VARCHAR2(50)
) TABLESPACE SAFEROAD_DATA;
