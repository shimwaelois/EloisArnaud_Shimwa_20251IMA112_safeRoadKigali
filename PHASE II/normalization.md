# Phase II: Normalization (UNF to 3NF)

**Project:** SafeRoad Kigali (risk-pattern version)  
**Raw file:** `data/raw/hotspot_epi_rwanda_data_cleaned.csv`, 2,588 records, never edited  
**Row key:** the raw file has no key, so each record gets a `crash_id` equal to its row number in the file (first data row = 1).

Blank cells below are missing values in the raw file. Nothing has been fixed. Values are shown as they appear in the raw file.

## 0. Entities identified

| Entity | Why it exists |
|---|---|
| CRASH | One reported crash and its circumstances |
| CRASH_PARTY | The vehicles or road users in a crash. `type_vehicle` and `type_vehicle2` are a repeating group, so they become a child table |
| CRASH_PERSON | The person recorded in the crash (gender, age). A crash can have more than one person, so it is a child table |
| TIME_BAND, ROAD_TYPE, ROAD_CONDITION, WEATHER_CONDITION, CRASH_TYPE | Lookup tables for repeated category values |
| VEHICLE_TYPE | Lookup table with a vehicle category attribute |
| PATTERN_ALERT, ENFORCEMENT_ACTION, AUDIT_LOG | System tables for the alert, police response and audit features; they have no raw data behind them |

There is no many-to-many relationship in this data, so no junction table is needed. The design has 12 related tables, 9 of them from the raw data.

## 1. UNF (unnormalised form)

One raw record is one row with the vehicles in repeated columns `type_vehicle` and `type_vehicle2`, which is a **repeating group**.

| crash_id | outcome | day_crash | hour_crash | road_type | road_condition | weather_condition | visibility | type_vehicle | type_vehicle2 | gender | crash_type | age |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 0 | 5 | Day | Asphalt |  | Clear | 1 | truck | car | male | collision | 27.822222 |
| 2 | 0 | 6 | Day | Asphalt | Dry | Clear | 1 | truck | car | male | collision |  |
| 3 | 0 | 3 | Night | Asphalt | Dry | Clear | 2 | bus | truck | male | collision | 50.183333 |
| 6 | 0 | 3 | Night | Asphalt | Dry | Clear | 1 | car |  | male | collision | 41.005556 |
| 107 | 1 | 2 | Day | Asphalt | Wet or Damaged | Clear | 3 | car | pedestrian | male | collision | 30.691667 |

**Problem:** a crash may involve two vehicles in two columns (a repeating group), and a third vehicle would need a new column.

## 2. 1NF

**Dependency removed: repeating group.** `type_vehicle` and `type_vehicle2` become one row per vehicle, so every column holds a single value. Key: (`crash_id`, `party_no`). Where `type_vehicle2` is blank, the raw file does not say whether a second party existed, so no second row is created (to be confirmed).

| crash_id | party_no | vehicle_type | outcome | day_crash | hour_crash | road_type | road_condition | weather_condition | visibility | gender | crash_type | age |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | truck | 0 | 5 | Day | Asphalt |  | Clear | 1 | male | collision | 27.822222 |
| 1 | 2 | car | 0 | 5 | Day | Asphalt |  | Clear | 1 | male | collision | 27.822222 |
| 2 | 1 | truck | 0 | 6 | Day | Asphalt | Dry | Clear | 1 | male | collision |  |
| 2 | 2 | car | 0 | 6 | Day | Asphalt | Dry | Clear | 1 | male | collision |  |
| 3 | 1 | bus | 0 | 3 | Night | Asphalt | Dry | Clear | 2 | male | collision | 50.183333 |
| 3 | 2 | truck | 0 | 3 | Night | Asphalt | Dry | Clear | 2 | male | collision | 50.183333 |
| 6 | 1 | car | 0 | 3 | Night | Asphalt | Dry | Clear | 1 | male | collision | 41.005556 |
| 107 | 1 | car | 1 | 2 | Day | Asphalt | Wet or Damaged | Clear | 3 | male | collision | 30.691667 |
| 107 | 2 | pedestrian | 1 | 2 | Day | Asphalt | Wet or Damaged | Clear | 3 | male | collision | 30.691667 |

## 3. 2NF

**Dependency removed: partial dependency.** With the key (`crash_id`, `party_no`), the crash circumstances, `gender` and `age` depend only on `crash_id`, so they move out. Only `vehicle_type` depends on the whole key. `gender` and `age` describe the person recorded in the crash, so they go to their own child table (to be confirmed in the source paper).

**CRASH** (key `crash_id`)

| crash_id | outcome | day_crash | hour_crash | road_type | road_condition | weather_condition | visibility | crash_type |
|---|---|---|---|---|---|---|---|---|
| 1 | 0 | 5 | Day | Asphalt |  | Clear | 1 | collision |
| 2 | 0 | 6 | Day | Asphalt | Dry | Clear | 1 | collision |
| 3 | 0 | 3 | Night | Asphalt | Dry | Clear | 2 | collision |
| 6 | 0 | 3 | Night | Asphalt | Dry | Clear | 1 | collision |
| 107 | 1 | 2 | Day | Asphalt | Wet or Damaged | Clear | 3 | collision |

**CRASH_PARTY** (key `crash_id`, `party_no`)

| crash_id | party_no | vehicle_type |
|---|---|---|
| 1 | 1 | truck |
| 1 | 2 | car |
| 2 | 1 | truck |
| 2 | 2 | car |
| 3 | 1 | bus |
| 3 | 2 | truck |
| 6 | 1 | car |
| 107 | 1 | car |
| 107 | 2 | pedestrian |

**CRASH_PERSON** (key `crash_id`, `person_no`; one person per crash in this data)

| crash_id | person_no | gender | age |
|---|---|---|---|
| 1 | 1 | male | 27.822222 |
| 2 | 1 | male |  |
| 3 | 1 | male | 50.183333 |
| 6 | 1 | male | 41.005556 |
| 107 | 1 | male | 30.691667 |

## 4. 3NF

**Dependencies removed: transitive dependencies.** Descriptive values depend on a code or category rather than directly on the key (for example `crash_id` determines the vehicle type, and the vehicle type determines its category), so each moves to a lookup table, referenced by a foreign key.

- `vehicle_type` determines `vehicle_category`, so VEHICLE_TYPE holds the category once.
- `hour_crash`, `road_type`, `road_condition`, `weather_condition` and `crash_type` are repeated text categories. Each moves to its own lookup table so every value is stored once, spelled once and enforced by a foreign key. These lookups carry no extra attributes yet, so this is a data-integrity step rather than a strict 3NF violation; I say so openly.
- `outcome`, `day_crash` and `visibility` are numeric codes whose meaning is not in the file. They stay as columns with CHECK constraints until the meaning is confirmed in the source paper.

**Lookup tables (real values from the file)**

TIME_BAND

| time_band_id | time_band_name |
|---|---|
| 1 | Dawn |
| 2 | Day |
| 3 | Night |

ROAD_TYPE

| road_type_id | road_type_name |
|---|---|
| 1 | Asphalt |
| 2 | Soil |

ROAD_CONDITION

| road_condition_id | road_condition_name |
|---|---|
| 1 | Dry |
| 2 | Wet or Damaged |

WEATHER_CONDITION

| weather_id | weather_name |
|---|---|
| 1 | Clear |
| 2 | Unclear |

CRASH_TYPE

| crash_type_id | crash_type_name |
|---|---|
| 1 | collision |
| 2 | runover |

VEHICLE_TYPE

| vehicle_type_id | vehicle_type_name | vehicle_category |
|---|---|---|
| 1 | bicycle | Non-motorised |
| 2 | bus | Motorised vehicle |
| 3 | car | Motorised vehicle |
| 4 | motorcycle | Motorised vehicle |
| 5 | pedestrian | Pedestrian (not a vehicle) |
| 6 | truck | Motorised vehicle |

**CRASH after 3NF** (foreign keys replace text)

| crash_id | outcome | day_crash | time_band_id | road_type_id | road_condition_id | weather_id | visibility | crash_type_id |
|---|---|---|---|---|---|---|---|---|
| 1 | 0 | 5 | 2 | 1 |  | 1 | 1 | 1 |
| 2 | 0 | 6 | 2 | 1 | 1 | 1 | 1 | 1 |
| 3 | 0 | 3 | 3 | 1 | 1 | 1 | 2 | 1 |
| 6 | 0 | 3 | 3 | 1 | 1 | 1 | 1 | 1 |
| 107 | 1 | 2 | 2 | 1 | 2 | 1 | 3 | 1 |

**CRASH_PARTY after 3NF**

| crash_id | party_no | vehicle_type_id |
|---|---|---|
| 1 | 1 | 6 |
| 1 | 2 | 3 |
| 2 | 1 | 6 |
| 2 | 2 | 3 |
| 3 | 1 | 2 |
| 3 | 2 | 6 |
| 6 | 1 | 3 |
| 107 | 1 | 3 |
| 107 | 2 | 5 |

**CRASH_PERSON** is unchanged: `gender` (male or female) is enforced with a CHECK constraint and `age` stays a number.

## 5. Field mapping and Phase IV cleaning checklist

| Raw field | Target table.column | Conversion or note |
|---|---|---|
| (none: generated) | CRASH.crash_id | Generated key (row number); the raw file has none |
| outcome | CRASH.outcome | Decimal (0.0 or 1.0) to whole number; 54 blanks stay NULL; meaning to confirm |
| day_crash | CRASH.day_crash | Decimal to whole number 1 to 7; 12 blanks stay NULL; meaning of 1 to 7 to confirm |
| hour_crash | CRASH.time_band_id | Text to lookup id; 9 blanks stay NULL |
| road_type | CRASH.road_type_id | Text to lookup id; 117 blanks stay NULL |
| road_condition | CRASH.road_condition_id | Text to lookup id; 533 blanks stay NULL |
| weather_condition | CRASH.weather_id | Text to lookup id; 700 blanks stay NULL |
| visibility | CRASH.visibility | Decimal to whole number 1 to 3; 333 blanks stay NULL; meaning to confirm |
| crash_type | CRASH.crash_type_id | Text to lookup id; 27 blanks stay NULL |
| type_vehicle | CRASH_PARTY.vehicle_type_id (party_no 1) | Text to lookup id; 30 blanks |
| type_vehicle2 | CRASH_PARTY.vehicle_type_id (party_no 2) | Text to lookup id; no row where blank (338) |
| gender | CRASH_PERSON.gender | Keep male or female; 80 blanks stay NULL |
| age | CRASH_PERSON.age | Decimal years to whole number; 3 impossible ages (above 100) set to NULL and logged; 115 blanks stay NULL |

No raw field is dropped. Also remove the 58 duplicate rows and the 1 empty row before loading.
