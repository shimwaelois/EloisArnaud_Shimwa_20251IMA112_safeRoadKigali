
-- Name: Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group: D
-- Project: SafeRoad Kigali
-- Phase IV: Index Creation

-- Foreign Key Indexes

CREATE INDEX idx_crash_time_band
ON CRASH(time_band_id)
TABLESPACE SAFEROAD_IDX;

CREATE INDEX idx_crash_road_type
ON CRASH(road_type_id)
TABLESPACE SAFEROAD_IDX;

CREATE INDEX idx_crash_road_condition
ON CRASH(road_condition_id)
TABLESPACE SAFEROAD_IDX;

CREATE INDEX idx_crash_weather
ON CRASH(weather_id)
TABLESPACE SAFEROAD_IDX;

CREATE INDEX idx_crash_crash_type
ON CRASH(crash_type_id)
TABLESPACE SAFEROAD_IDX;

CREATE INDEX idx_party_vehicle
ON CRASH_PARTY(vehicle_type_id)
TABLESPACE SAFEROAD_IDX;

CREATE INDEX idx_alert_time_band
ON PATTERN_ALERT(time_band_id)
TABLESPACE SAFEROAD_IDX;

CREATE INDEX idx_alert_road_type
ON PATTERN_ALERT(road_type_id)
TABLESPACE SAFEROAD_IDX;

CREATE INDEX idx_action_alert
ON ENFORCEMENT_ACTION(alert_id)
TABLESPACE SAFEROAD_IDX;

-- Composite Index

CREATE INDEX idx_crash_time_road
ON CRASH(time_band_id, road_type_id)
TABLESPACE SAFEROAD_IDX;

-- Unique Index

CREATE UNIQUE INDEX idx_unique_vehicle_name
ON VEHICLE_TYPE(vehicle_type_name)
TABLESPACE SAFEROAD_IDX;
