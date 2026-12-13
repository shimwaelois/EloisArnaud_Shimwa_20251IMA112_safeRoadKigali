# SafeRoad Kigali — Road Crash Risk-Pattern Alert and Police Response System

## Project Information

- **Student:** Shimwa Elois Arnaud
- **Student ID:** 20251IMA112
- **Group:** D
- **Course:** INSY 8311
- **Database:** Oracle Database 21c XE
- **PDB:** `FRI_20251IMA112_ELOIS_SR_DB`
- **GitHub Repository:** [SafeRoad Kigali](https://github.com/shimwaelois/EloisArnaud_Shimwa_20251IMA112_safeRoadKigali)

---

## 1. Project Overview

SafeRoad Kigali is a road crash risk-pattern alert and police response database system. It is designed to organize road crash information, identify important crash patterns, maintain alerts, record enforcement actions, and support road safety decision-making.

The system uses Oracle Database 21c XE and PL/SQL to manage crash records, apply business rules, generate reports, and maintain audit records.

## 2. Problem Statement

Road traffic crashes are a major road safety concern. Police crash records contain useful information about crash circumstances, vehicles, road conditions, weather, and outcomes.

However, this information needs to be properly organized and analyzed to support effective monitoring and response.

SafeRoad Kigali provides a structured database system for managing crash information and supporting the identification of risk patterns.

## 3. Project Objectives

- Store and organize road crash records.
- Maintain information about vehicles and people involved in crashes.
- Analyze crash patterns using SQL and PL/SQL.
- Manage pattern alerts and enforcement actions.
- Apply business rules to restrict certain database operations.
- Record allowed and denied database operations in audit tables.
- Support future dashboard-based monitoring through Oracle APEX.

## 4. Dataset Description

**Dataset:** RW Police data 2013

**Authors:** Patel, A., Krebs, E., Andrade, L., Rulisa, S., Vissoci, J. R. N., and Staton, C. A.

**Original source:** [Figshare — RW Police data 2013](https://figshare.com/articles/New_draft_item/2058630)

**Related research paper:** https://doi.org/10.1186/s12889-016-3359-4

**Dataset version:** Version 4, published 30 June 2016.

**Licence:** Creative Commons Attribution 4.0 International (CC BY 4.0).

**Project raw file:** `data/raw/hotspot_epi_rwanda_data_cleaned.csv`

**File format:** CSV

**File size:** 171,527 bytes (approximately 167.5 KiB).

**Raw records:** 2,588 data rows and 12 columns.

Each record represents a road traffic crash reported to Kigali Traffic Police in 2013.

The dataset contains information about crash outcomes, day and time, road type, road condition, weather, visibility, vehicles, crash type, gender, and age.

The cleaned CSV used in this project does not contain crash dates, districts, locations, or geographic coordinates. Therefore, the project does not claim to perform geographic or district-level analysis using this file.

### Data Quality Observations

The initial dataset quality assessment identified:

- 58 duplicate rows.
- 1 completely empty row.
- Missing values in several columns.
- 3 impossible age values above 100.
- Decimal values in age and coded numeric fields.
- Numeric codes that require interpretation and lookup descriptions.

These issues were considered during data preparation and database design.

The database contains 2,531 crash records, 4,703 crash-party records, and 2,463 crash-person records.

## 5. Database Design

The database was implemented using Oracle Database 21c XE.

The design separates crash information into related tables to improve organization, reduce duplication, and maintain referential integrity.

### Main Tables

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

Additional Phase VI security objects include `HOLIDAYS` and `SAFEROAD_AUDIT`.

### Database Design Documents

- ERD: `PHASE IV/docs/design/erd.png`
- Editable ERD: `PHASE IV/docs/design/erd.drawio`
- ERD vector version: `PHASE IV/docs/design/erd.svg`
- Data dictionary: `PHASE IV/docs/design/data_dictionary.md`

## 6. Business Process

The system supports the management of road crash records, analysis of crash patterns, alert management, and enforcement action recording.

The database is designed to support the following general process:

1. Crash information is recorded.
2. Crash and related party information is stored.
3. Data is analyzed to identify patterns.
4. Alerts are managed.
5. Police enforcement actions are recorded.
6. Database operations are audited.

The project documentation and initial business-process work are available in the `PHASE I` folder of this repository.

## 7. PL/SQL Development

PL/SQL was used to implement the database business logic.

### Procedures

- `prc_record_action`
- `prc_close_alert`
- `prc_add_crash`
- `prc_open_alerts_report`

### Functions

- `fn_party_count`
- `fn_get_alert_status`
- `fn_validate_age`
- `fn_severe_count`

### Package

- `PKG_SAFEROAD`

The package groups related business operations.

The project also uses explicit cursors, `BULK COLLECT`, and analytical SQL functions, including:

- `RANK`
- `DENSE_RANK`
- `LAG`
- `SUM() OVER`

These features support data processing, reporting, and crash-pattern analysis.

## 8. Security, Triggers, and Auditing

Phase VI implements database controls using Oracle triggers and PL/SQL.

The system checks whether an operation is performed on a restricted weekday or a registered public holiday.

The security implementation includes:

- A `HOLIDAYS` table for registered holidays.
- The `fn_check_restricted_day` function.
- A compound trigger on the `CRASH` table.
- Triggers protecting `CRASH_PARTY` and `CRASH_PERSON`.
- The autonomous logging procedure `prc_log_phase6`.
- The `SAFEROAD_AUDIT` table for recording database operations.

### Security Tests

The project tested:

- Allowed database operations on a weekend.
- Denied INSERT operations on a registered holiday.
- Denied UPDATE and DELETE operations on a registered holiday.
- Audit records for allowed and denied operations.
- A SQL injection-style input against a static SQL query.

The audit records include the database session username, operation, table, result, timestamp, and details.

The SQL injection test demonstrated that the supplied input was treated as data rather than executable SQL.

## 9. Performance Analysis

SQL Trace and TKPROF were used to examine database query performance.

The project compared two transactions:

- Transaction 1: separate count queries.
- Transaction 2: a join query involving crash and crash-party records.

The comparison showed that the join transaction made fewer overall nonrecursive calls, while using more consistent buffer reads.

Both transactions completed with very low execution times in the test environment.

The trace files and performance comparison are stored in `PHASE VI/TRACES`.

## 10. Innovation

The proposed innovation is an **Oracle APEX analytics dashboard and police user interface** connected to the SafeRoad Oracle database.

The planned application includes:

### Dashboard

- Crash statistics.
- Crash trends by available categories and time periods.
- A list of open alerts.

### Police Interface

- A form for recording crash information.
- A form for recording enforcement actions.
- Database operations through existing PL/SQL procedures.

The business rules will remain in the database rather than being implemented only in the user interface.

**Implementation status:** Planned and under development. A live Oracle APEX connection and working application are required before this innovation can be demonstrated as completed.

## 11. Data Pipeline

The project follows this general data pipeline:

1. **Data source:** RW Police data 2013.
2. **Data quality and design:** Data inspection, normalization, ERD, and data dictionary.
3. **Database setup:** Oracle Database 21c XE and the SafeRoad PDB.
4. **Data preparation and loading:** Preparation and loading of crash records.
5. **Business logic:** PL/SQL procedures, functions, packages, and analytical queries.
6. **Security and auditing:** Triggers, restricted-day checks, and audit records.
7. **Innovation:** Planned Oracle APEX dashboard and user interface.
8. **Results:** Reports, crash-pattern information, alerts, and enforcement records.

## 12. Challenges

Some challenges encountered during development included:

- Handling missing and duplicate dataset records.
- Converting raw dataset values into suitable database structures.
- Maintaining relationships between crash, party, and person records.
- Implementing and testing PL/SQL procedures, functions, and triggers.
- Applying database restrictions without losing audit information.
- Comparing SQL execution statistics using TKPROF.
- Preparing a live user interface connected to the Oracle database.

## 13. Future Improvements

Future development may include:

- Completing the live Oracle APEX application.
- Adding role-based access control and demonstrating restricted-user access.
- Improving crash-pattern detection.
- Integrating datasets containing reliable crash dates and geographic coordinates.
- Adding district and location-based analysis when suitable data becomes available.
- Improving dashboard reporting and alert visualization.
- Connecting the system to additional verified road safety data sources.

## 14. How to Run the Project

The project uses Oracle Database 21c XE.

1. Install and configure Oracle Database 21c XE.
2. Create or configure the project PDB: `FRI_20251IMA112_ELOIS_SR_DB`.
3. Connect to the PDB using the project database administrator account.
4. Execute the database setup and table creation scripts from the relevant phase folders.
5. Load the prepared crash dataset.
6. Execute the PL/SQL procedures, functions, and package scripts.
7. Execute the trigger and security scripts.
8. Run the test scripts and verification queries.
9. Review the audit records and TKPROF performance reports.

Use the SQL scripts and documentation provided in the `PHASE I` through `PHASE VI` folders. Execute scripts in their documented dependency order.

## 15. Repository Structure

The repository is organized by project development phase:

- `PHASE I` — Initial research and project planning.
- `PHASE II` — Dataset and database analysis.
- `PHASE III` — Database implementation and data preparation.
- `PHASE IV` — Database design and documentation.
- `PHASE V` — PL/SQL business logic.
- `PHASE VI` — Security, triggers, auditing, and performance testing.

Additional Phase VII documentation, innovation materials, pipeline diagrams, and final presentation materials are to be maintained in the repository as they are completed.

## 16. References

Patel, A., Krebs, E., Andrade, L., Rulisa, S., Vissoci, J. R. N., & Staton, C. A. (2016). The epidemiology of road traffic injury hotspots in Kigali, Rwanda from police data. *BMC Public Health, 16*, Article  kigali. https://doi.org/10.1186/s12889-016-3359-4

Patel, A., Krebs, E., Andrade, L., Rulisa, S., Vissoci, J. R. N., & Staton, C. A. (2016). *RW Police data 2013* (Version 4) [Data set]. Figshare. https://doi.org/10.6084/m9.figshare.2058630

Oracle. (2021). *Oracle Database PL/SQL Language Reference*. https://docs.oracle.com/en/database/oracle/oracle-database/21/lnpls/

Oracle. (2021). *Oracle Database SQL Language Reference*. https://docs.oracle.com/en/database/oracle/oracle-database/21/sqlrf/

---

**Project:** SafeRoad Kigali  
**Student:** Shimwa Elois Arnaud  
**Student ID:** 20251IMA112  
**Group:** D
