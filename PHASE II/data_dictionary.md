# Data dictionary: SafeRoad Kigali (logical design)

Oracle data types and sizes are left out on purpose; they are added in Phase IV. Key: PK primary key, FK foreign key. **Required** means the column cannot be empty. **Unique** means no two rows can share the value.

Columns marked *to confirm* hold codes whose meaning is not in the raw file; confirm them in Patel et al. (2016) before Phase IV.

## TIME_BAND

Time of day when the crash happened.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| time_band_id | PK | Identifier of the time band | Yes | Yes |
| time_band_name |  | Dawn, Day or Night | Yes | Yes |

## ROAD_TYPE

Surface of the road.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| road_type_id | PK | Identifier of the road type | Yes | Yes |
| road_type_name |  | Asphalt or Soil | Yes | Yes |

## ROAD_CONDITION

State of the road surface.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| road_condition_id | PK | Identifier of the road condition | Yes | Yes |
| road_condition_name |  | Dry or Wet or Damaged | Yes | Yes |

## WEATHER_CONDITION

Weather when the crash happened.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| weather_id | PK | Identifier of the weather condition | Yes | Yes |
| weather_name |  | Clear or Unclear | Yes | Yes |

## CRASH_TYPE

Kind of crash.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| crash_type_id | PK | Identifier of the crash type | Yes | Yes |
| crash_type_name |  | Collision or runover | Yes | Yes |

## VEHICLE_TYPE

Type of vehicle or road user involved.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| vehicle_type_id | PK | Identifier of the vehicle type | Yes | Yes |
| vehicle_type_name |  | car, truck, bus, motorcycle, bicycle or pedestrian | Yes | Yes |
| vehicle_category |  | Motorised vehicle, Non-motorised or Pedestrian | Yes | No |

## CRASH

One reported crash and its circumstances.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| crash_id | PK | Identifier of the crash (row number in the raw file; generated for new crashes) | Yes | Yes |
| outcome |  | Crash outcome code, 0 or 1 (meaning to confirm in the source paper) | No | No |
| day_crash |  | Day of the week as a code, 1 to 7 (meaning to confirm) | No | No |
| time_band_id | FK | Time band of the crash (to TIME_BAND) | No | No |
| road_type_id | FK | Road type (to ROAD_TYPE) | No | No |
| road_condition_id | FK | Road condition (to ROAD_CONDITION) | No | No |
| weather_id | FK | Weather condition (to WEATHER_CONDITION) | No | No |
| visibility |  | Visibility level, 1 to 3 (meaning to confirm) | No | No |
| crash_type_id | FK | Type of crash (to CRASH_TYPE) | No | No |
| entered_by |  | User who recorded the crash; empty for historical loaded rows | No | No |
| created_at |  | Date and time the record was created in the database | Yes | No |

## CRASH_PARTY

Vehicles or road users involved in a crash.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| crash_id | PK, FK | Crash the party belongs to (to CRASH) | Yes | No |
| party_no | PK | Order of the party in the crash: 1 or 2 | Yes | No |
| vehicle_type_id | FK | Vehicle or road user type (to VEHICLE_TYPE) | Yes | No |

## CRASH_PERSON

Person recorded in a crash (anonymous).

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| crash_id | PK, FK | Crash the person belongs to (to CRASH) | Yes | No |
| person_no | PK | Order of the person within the crash | Yes | No |
| gender |  | male or female | No | No |
| age |  | Age in years | No | No |

## PATTERN_ALERT

Alert for a high-risk pattern (time band plus road type).

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| alert_id | PK | Identifier of the alert | Yes | Yes |
| time_band_id | FK | Time band of the risk pattern (to TIME_BAND) | Yes | No |
| road_type_id | FK | Road type of the risk pattern (to ROAD_TYPE) | Yes | No |
| severe_count |  | Number of severe crashes that triggered the alert | Yes | No |
| threshold |  | Threshold that was in force when the alert was raised | Yes | No |
| status |  | OPEN or CLOSED | Yes | No |
| created_at |  | When the alert was raised | Yes | No |
| closed_at |  | When the alert was closed; empty while OPEN | No | No |

## ENFORCEMENT_ACTION

Police response to an alert.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| action_id | PK | Identifier of the police action | Yes | Yes |
| alert_id | FK | Alert the action responds to (to PATTERN_ALERT) | Yes | No |
| action_type |  | Patrol, checkpoint, signage or awareness campaign | Yes | No |
| action_date |  | Date the action took place | Yes | No |
| notes |  | Free-text notes | No | No |
| recorded_by |  | User who recorded the action | Yes | No |

## AUDIT_LOG

History of changes and denied actions.

| Column | Key | Meaning | Required | Unique |
|---|---|---|---|---|
| log_id | PK | Identifier of the log entry | Yes | Yes |
| table_name |  | Table that was touched | Yes | No |
| action |  | INSERT, UPDATE, DELETE or DENIED | Yes | No |
| changed_by |  | Database user | Yes | No |
| changed_at |  | Date and time of the action | Yes | No |
| details |  | What happened, or why the action was denied | No | No |

## Relationships (cardinality and optionality)

| Parent (one side) | Child (many side) | Reading |
|---|---|---|
| TIME_BAND | CRASH | A crash has zero or one time band; a time band has zero or many crashes (blank values exist in the raw data) |
| ROAD_TYPE | CRASH | Same: zero or one road type per crash |
| ROAD_CONDITION | CRASH | Same: zero or one road condition per crash |
| WEATHER_CONDITION | CRASH | Same: zero or one weather value per crash |
| CRASH_TYPE | CRASH | Same: zero or one crash type per crash |
| CRASH | CRASH_PARTY | A crash has zero or many parties (some raw records have no vehicle); a party belongs to exactly one crash |
| CRASH | CRASH_PERSON | A crash has zero or many persons; a person belongs to exactly one crash |
| VEHICLE_TYPE | CRASH_PARTY | A party has exactly one vehicle type; a vehicle type has zero or many parties |
| TIME_BAND | PATTERN_ALERT | An alert has exactly one time band; a time band has zero or many alerts |
| ROAD_TYPE | PATTERN_ALERT | An alert has exactly one road type; a road type has zero or many alerts |
| PATTERN_ALERT | ENFORCEMENT_ACTION | An action responds to exactly one alert; an alert has zero or many actions |

AUDIT_LOG has no foreign keys: it is written by triggers and procedures and stands alone.
