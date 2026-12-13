# SafeRoad Kigali — Road Crash Risk-Pattern Alert and Police Response System

## Project Information

- **Student Name:** Shimwa Elois Arnaud
- **Student ID:** 20251IMA112
- **Group:** D
- **Course:** INSY 8311
- **Database:** Oracle Database 21c XE
- **PDB Name:** `FRI_20251IMA112_ELOIS_SR_DB`
- **Repository:** [SafeRoad Kigali on GitHub](https://github.com/shimwaelois/EloisArnaud_Shimwa_20251IMA112_safeRoadKigali)

---

## 1. Project Overview

SafeRoad Kigali is a road traffic crash risk-pattern alert and police response database system. It is designed to organize road crash information, support analysis of crash patterns, record enforcement actions, and maintain an audit trail of database operations.

The project uses Oracle Database 21c XE and PL/SQL to manage crash records, calculate information, identify patterns, and enforce database rules.

## 2. Problem Statement

Road traffic crashes are a serious road safety concern. Without an organized database, crash information can be difficult to manage, analyze, and use when planning police responses.

SafeRoad Kigali provides a structured database solution for storing crash information, analyzing crash patterns, managing alerts, and recording enforcement activities.

## 3. Project Objectives

- Store road traffic crash information in a relational database.
- Organize crash, vehicle, party, and person information.
- Analyze crash patterns using SQL and PL/SQL.
- Generate and manage risk-pattern alerts.
- Record enforcement actions.
- Apply database security and operational restrictions.
- Maintain audit records of allowed and denied operations.
- Provide a foundation for a future live analytics dashboard and user interface.

## 4. Dataset Description

### Dataset source

**Title:** RW Police data 2013

**Authors:** Patel, A., Krebs, E., Andrade, L., Rulisa, S., Vissoci, J. R. N., and Staton, C. A.

**Source:** [Figshare — RW Police data 2013](https://figshare.com/articles/New_draft_item/2058630)

**Related research paper:** [The epidemiology of road traffic injury hotspots in Kigali, Rwanda from police data](https://doi.org/10.1186/s12889-016-3359-4)

**Collection period:** Road traffic crash reports from 1 January to 31 December 2013.

**Download date:** Not recorded in the project documentation.

### Raw dataset file

- **File:** `data/raw/hotspot_epi_rwanda_data_cleaned.csv`
- **Format:** CSV
- **File size:** 171,527 bytes (approximately 167.5 KiB)
- **Records:** 2,588 data rows
- **Columns:** 12

The raw dataset contains information about crash outcomes, days and time bands, road and weather conditions, visibility, vehicle types, crash types, gender, and age.

### Raw dataset columns

`outcome`, `day_crash`, `hour_crash`, `road_type`, `road_condition`, `weather_condition`, `visibility`, `type_vehicle`, `type_vehicle2`, `gender`, `crash_type`, `age`.

### Licence information

The licence field on the Figshare record could not be independently verified during preparation of this documentation. The related research article states that the data made available through its repository is subject to a Creative Commons Public Domain Dedication (CC0) waiver unless otherwise stated. Users should verify the licence displayed on the specific Figshare record before redistributing the raw file.

### Data quality observations

The raw dataset was examined for:

- Duplicate records.
- Empty rows.
- Missing values.
- Impossible ages.
- Decimal values in coded fields.
- Unlabelled numeric codes.
- Repeated vehicle-type values.

The initial quality assessment identified 58 duplicate copies, one completely empty row, missing values in several columns, and three ages above 100.

**Important limitation:** The cleaned CSV used in this project does not contain crash dates, districts, locations, or geographic coordinates. Therefore, district-level and geographic hotspot analysis cannot be claimed from this file alone.

## 5. Database Design

The project uses a relational database implemented in Oracle Database 21c XE.

The database includes the following main tables:

- `CRASH`
- `CRASH_PARTY`
- `CRASH_PERSON`
- `TIME_BAND`
- `ROAD_TYPE`
- `ROAD_CONDITION`
- `WEATHER_CONDITION`
- `CRASH_TYPE`
- `VEHICLE_TYPE`
- `PATTERN_ALERT`
- `ENFORCEMENT_ACTION`
- `AUDIT_LOG`

Additional Phase VI tables support security and auditing:

- `HOLIDAYS`
- `SAFEROAD_AUDIT`

### Database records

The loaded database contains:

- 2,531 crash records.
- 4,703 crash-party records.
- 2,463 crash-person records.

These figures refer to the loaded database, not the original raw CSV record count.

### Database design documents

- [ERD image](PHASE%20IV/docs/design/erd.png)
- [ERD editable file](PHASE%20IV/docs/design/erd.drawio)
- [ERD SVG](PHASE%20IV/docs/design/erd.svg)
- [Data dictionary](PHASE%20IV/docs/design/data_dictionary.md)

## 6. Database Implementation

The database was developed using Oracle Database 21c XE.

The project includes database structures, relationships, constraints, sequences, PL/SQL programs, triggers, and audit functionality.

The working database PDB is:

`FRI_20251IMA112_ELOIS_SR_DB`

### PL/SQL procedures

The project includes:

- `prc_record_action`
- `prc_close_alert`
- `prc_add_crash`
- `prc_open_alerts_report`

### PL/SQL functions

The project includes:

- `fn_party_count`
- `fn_get_alert_status`
- `fn_validate_age`
- `fn_severe_count`

### PL/SQL package

`PKG_SAFEROAD` groups related SafeRoad business logic.

The implementation also uses explicit cursors, BULK COLLECT, and analytical functions such as `RANK`, `DENSE_RANK`, `LAG`, and `SUM OVER`.

## 7. Security, Triggers and Auditing

Phase VI implements database controls and auditing.

### Restricted-day control

The function `fn_check_restricted_day` checks whether a date is:

- A registered public holiday.
- A weekday.
- An allowed weekend.

### Database triggers

Triggers control INSERT, UPDATE, and DELETE operations on crash-related tables.

The restrictions are applied to prevent the protected operations on weekdays and registered public holidays.

### Audit logging

The project uses:

- `HOLIDAYS`
- `SAFEROAD_AUDIT`
- `prc_log_phase6`
- `trg_crash_control`

The audit mechanism records information including the database user, date and time, table, operation, result, and details of the attempt.

### Security testing

The following tests were performed:

- Allowed operations on a weekend.
- Denied INSERT operation on a registered holiday.
- Denied UPDATE operation on a registered holiday.
- Denied DELETE operation on a registered holiday.
- Verification of denied-operation audit records.
- Weekday and holiday classification tests.
- SQL injection input test using a static SQL query.

The SQL injection test confirmed that the supplied test string was treated as ordinary data rather than executable SQL.

## 8. SQL Trace and Performance Analysis

SQL Trace and TKPROF were used to examine database operations.

The project contains two transaction trace analyses:

- Transaction 1: separate queries on crash and crash-party data.
- Transaction 2: a join between crash and crash-party data.

The comparison examined parsing, execution, fetching, CPU time, elapsed time, and consistent buffer reads.

The results showed that Transaction 2 used fewer overall calls, while the main join accessed more consistent buffers than the separate-count approach.

The performance comparison is documented in the Phase VI trace folder.

## 9. Innovation

### Proposed innovation: Analytics Dashboard and Officer Interface

The proposed innovation is an Oracle Application Express (APEX) application connected directly to the SafeRoad Oracle database.

The planned application contains:

**Analytics dashboard**
- Crash statistics.
- Crash trends by available categories.
- A list of open alerts.

**Officer interface**
- A form for recording crash information.
- A form for recording enforcement actions.
- Calls to existing PL/SQL procedures.

Business rules will remain in the Oracle database rather than being duplicated in the user interface.

**Implementation status:** The APEX application and live database connection are still in progress. They are not presented as completed functionality.

## 10. Data Pipeline

The project follows this general data pipeline:

1. Obtain the original Kigali road traffic crash dataset.
2. Examine data quality and prepare the relational database design.
3. Create the Oracle database and project tables.
4. Clean, transform, and load the crash records.
5. Implement PL/SQL procedures, functions, packages, and analytical queries.
6. Apply security rules, triggers, and audit logging.
7. Develop the proposed APEX dashboard and officer interface.
8. Produce reports and risk-pattern information to support road safety analysis.

The final pipeline diagram will be included in the project documentation.

## 11. Challenges

Some of the main project challenges included:

- Handling missing and duplicate data.
- Converting raw data into relational database tables.
- Managing foreign-key relationships during data loading.
- Developing and testing PL/SQL programs.
- Implementing database triggers and audit logging.
- Comparing SQL execution performance using TKPROF.
- Preparing a live application connected to the Oracle database.

## 12. Future Improvements

Future improvements may include:

- Completing the live Oracle APEX application.
- Adding verified geographic and district information.
- Improving crash-risk analysis.
- Adding more detailed analytical reports.
- Implementing role-based access for different police officers.
- Integrating additional and more recent crash datasets.
- Improving the system's reporting and visualization features.

## 13. References

Patel, A., Krebs, E., Andrade, L., Rulisa, S., Vissoci, J. R. N., & Staton, C. A. (2016). The epidemiology of road traffic injury hotspots in Kigali, Rwanda from police data. *BMC Public Health, 16*, Article 697. https://doi.org/10.1186/s12889-016-3359-4

Patel, A., Krebs, E., Andrade, L., Rulisa, S., Vissoci, J. R. N., & Staton, C. A. (2016). *RW Police data 2013* [Data set]. Figshare. https://doi.org/10.6084/m9.figshare.2058630

Oracle Corporation. (2021). *Oracle Database 21c documentation*. https://docs.oracle.com/en/database/oracle/oracle-database/21/

---

## 14. Project Repository

All project files, SQL scripts, database documentation, testing evidence, and phase deliverables are maintained in this GitHub repository:

[SafeRoad Kigali — GitHub Repository](https://github.com/shimwaelois/EloisArnaud_Shimwa_20251IMA112_safeRoadKigali)
