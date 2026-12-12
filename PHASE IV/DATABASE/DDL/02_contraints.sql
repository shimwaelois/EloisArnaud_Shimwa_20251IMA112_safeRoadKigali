
-- Name: Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group: D
-- Project: SafeRoad Kigali
-- Phase IV: Primary Key Constraints

ALTER TABLE TIME_BAND
ADD CONSTRAINT pk_time_band PRIMARY KEY (time_band_id);

ALTER TABLE ROAD_TYPE
ADD CONSTRAINT pk_road_type PRIMARY KEY (road_type_id);

ALTER TABLE ROAD_CONDITION
ADD CONSTRAINT pk_road_condition PRIMARY KEY (road_condition_id);

ALTER TABLE WEATHER_CONDITION
ADD CONSTRAINT pk_weather_condition PRIMARY KEY (weather_id);

ALTER TABLE CRASH_TYPE
ADD CONSTRAINT pk_crash_type PRIMARY KEY (crash_type_id);

ALTER TABLE VEHICLE_TYPE
ADD CONSTRAINT pk_vehicle_type PRIMARY KEY (vehicle_type_id);

ALTER TABLE CRASH
ADD CONSTRAINT pk_crash PRIMARY KEY (crash_id);

ALTER TABLE CRASH_PARTY
ADD CONSTRAINT pk_crash_party PRIMARY KEY (crash_id, party_no);

ALTER TABLE CRASH_PERSON
ADD CONSTRAINT pk_crash_person PRIMARY KEY (crash_id, person_no);

ALTER TABLE PATTERN_ALERT
ADD CONSTRAINT pk_pattern_alert PRIMARY KEY (alert_id);

ALTER TABLE ENFORCEMENT_ACTION
ADD CONSTRAINT pk_enforcement_action PRIMARY KEY (action_id);

ALTER TABLE AUDIT_LOG
ADD CONSTRAINT pk_audit_log PRIMARY KEY (log_id);

-- Foreign Key Constraints

ALTER TABLE CRASH
ADD CONSTRAINT fk_crash_time_band
FOREIGN KEY (time_band_id)
REFERENCES TIME_BAND(time_band_id)
ON DELETE SET NULL;

ALTER TABLE CRASH
ADD CONSTRAINT fk_crash_road_type
FOREIGN KEY (road_type_id)
REFERENCES ROAD_TYPE(road_type_id)
ON DELETE SET NULL;

ALTER TABLE CRASH
ADD CONSTRAINT fk_crash_road_condition
FOREIGN KEY (road_condition_id)
REFERENCES ROAD_CONDITION(road_condition_id)
ON DELETE SET NULL;

ALTER TABLE CRASH
ADD CONSTRAINT fk_crash_weather
FOREIGN KEY (weather_id)
REFERENCES WEATHER_CONDITION(weather_id)
ON DELETE SET NULL;

ALTER TABLE CRASH
ADD CONSTRAINT fk_crash_crash_type
FOREIGN KEY (crash_type_id)
REFERENCES CRASH_TYPE(crash_type_id)
ON DELETE SET NULL;

ALTER TABLE CRASH_PARTY
ADD CONSTRAINT fk_party_crash
FOREIGN KEY (crash_id)
REFERENCES CRASH(crash_id)
ON DELETE CASCADE;

ALTER TABLE CRASH_PARTY
ADD CONSTRAINT fk_party_vehicle
FOREIGN KEY (vehicle_type_id)
REFERENCES VEHICLE_TYPE(vehicle_type_id);

ALTER TABLE CRASH_PERSON
ADD CONSTRAINT fk_person_crash
FOREIGN KEY (crash_id)
REFERENCES CRASH(crash_id)
ON DELETE CASCADE;

ALTER TABLE PATTERN_ALERT
ADD CONSTRAINT fk_alert_time_band
FOREIGN KEY (time_band_id)
REFERENCES TIME_BAND(time_band_id);

ALTER TABLE PATTERN_ALERT
ADD CONSTRAINT fk_alert_road_type
FOREIGN KEY (road_type_id)
REFERENCES ROAD_TYPE(road_type_id);

ALTER TABLE ENFORCEMENT_ACTION
ADD CONSTRAINT fk_action_alert
FOREIGN KEY (alert_id)
REFERENCES PATTERN_ALERT(alert_id);

-- Unique Constraints

ALTER TABLE TIME_BAND
ADD CONSTRAINT uq_time_band_name UNIQUE (time_band_name);

ALTER TABLE ROAD_TYPE
ADD CONSTRAINT uq_road_type_name UNIQUE (road_type_name);

ALTER TABLE ROAD_CONDITION
ADD CONSTRAINT uq_road_condition_name UNIQUE (road_condition_name);

ALTER TABLE WEATHER_CONDITION
ADD CONSTRAINT uq_weather_name UNIQUE (weather_name);

ALTER TABLE CRASH_TYPE
ADD CONSTRAINT uq_crash_type_name UNIQUE (crash_type_name);

ALTER TABLE VEHICLE_TYPE
ADD CONSTRAINT uq_vehicle_type_name UNIQUE (vehicle_type_name);

-- Check Constraints

ALTER TABLE CRASH
ADD CONSTRAINT ck_crash_outcome
CHECK (outcome IN (0, 1));

ALTER TABLE CRASH
ADD CONSTRAINT ck_crash_day
CHECK (day_crash BETWEEN 1 AND 7);

ALTER TABLE CRASH
ADD CONSTRAINT ck_crash_visibility
CHECK (visibility BETWEEN 1 AND 3);

ALTER TABLE CRASH_PARTY
ADD CONSTRAINT ck_party_no
CHECK (party_no IN (1, 2));

ALTER TABLE CRASH_PERSON
ADD CONSTRAINT ck_person_age
CHECK (age >= 0);

ALTER TABLE CRASH_PERSON
ADD CONSTRAINT ck_person_gender
CHECK (gender IN ('male', 'female'));

ALTER TABLE PATTERN_ALERT
ADD CONSTRAINT ck_alert_severe_count
CHECK (severe_count >= 0);

ALTER TABLE PATTERN_ALERT
ADD CONSTRAINT ck_alert_threshold
CHECK (threshold >= 0);

ALTER TABLE PATTERN_ALERT
ADD CONSTRAINT ck_alert_status
CHECK (status IN ('OPEN', 'CLOSED'));

ALTER TABLE ENFORCEMENT_ACTION
ADD CONSTRAINT ck_action_type
CHECK (action_type IN ('Patrol', 'checkpoint', 'signage', 'awareness campaign'));

ALTER TABLE AUDIT_LOG
ADD CONSTRAINT ck_audit_action
CHECK (action IN ('INSERT', 'UPDATE', 'DELETE', 'DENIED'));

-- NOT NULL Constraints

ALTER TABLE TIME_BAND
MODIFY (time_band_name CONSTRAINT nn_time_band_name NOT NULL);

ALTER TABLE ROAD_TYPE
MODIFY (road_type_name CONSTRAINT nn_road_type_name NOT NULL);

ALTER TABLE ROAD_CONDITION
MODIFY (road_condition_name CONSTRAINT nn_road_condition_name NOT NULL);

ALTER TABLE WEATHER_CONDITION
MODIFY (weather_name CONSTRAINT nn_weather_name NOT NULL);

ALTER TABLE CRASH_TYPE
MODIFY (crash_type_name CONSTRAINT nn_crash_type_name NOT NULL);

ALTER TABLE VEHICLE_TYPE
MODIFY (vehicle_type_name CONSTRAINT nn_vehicle_type_name NOT NULL);

ALTER TABLE CRASH
MODIFY (created_at CONSTRAINT nn_crash_created_at NOT NULL);

ALTER TABLE CRASH_PARTY
MODIFY (vehicle_type_id CONSTRAINT nn_party_vehicle_type NOT NULL);

ALTER TABLE PATTERN_ALERT
MODIFY (time_band_id CONSTRAINT nn_alert_time_band NOT NULL);

ALTER TABLE PATTERN_ALERT
MODIFY (road_type_id CONSTRAINT nn_alert_road_type NOT NULL);

ALTER TABLE PATTERN_ALERT
MODIFY (severe_count CONSTRAINT nn_alert_severe_count NOT NULL);

ALTER TABLE PATTERN_ALERT
MODIFY (threshold CONSTRAINT nn_alert_threshold NOT NULL);

ALTER TABLE PATTERN_ALERT
MODIFY (status CONSTRAINT nn_alert_status NOT NULL);

ALTER TABLE PATTERN_ALERT
MODIFY (created_at CONSTRAINT nn_alert_created_at NOT NULL);

ALTER TABLE ENFORCEMENT_ACTION
MODIFY (alert_id CONSTRAINT nn_action_alert_id NOT NULL);

ALTER TABLE ENFORCEMENT_ACTION
MODIFY (action_type CONSTRAINT nn_action_type NOT NULL);

ALTER TABLE ENFORCEMENT_ACTION
MODIFY (action_date CONSTRAINT nn_action_date NOT NULL);

ALTER TABLE ENFORCEMENT_ACTION
MODIFY (recorded_by CONSTRAINT nn_action_recorded_by NOT NULL);

ALTER TABLE AUDIT_LOG
MODIFY (table_name CONSTRAINT nn_audit_table_name NOT NULL);

ALTER TABLE AUDIT_LOG
MODIFY (action CONSTRAINT nn_audit_action NOT NULL);

ALTER TABLE AUDIT_LOG
MODIFY (changed_by CONSTRAINT nn_audit_changed_by NOT NULL);

ALTER TABLE AUDIT_LOG
MODIFY (changed_at CONSTRAINT nn_audit_changed_at NOT NULL);


