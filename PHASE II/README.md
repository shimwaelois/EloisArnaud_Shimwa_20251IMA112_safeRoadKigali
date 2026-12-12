# SafeRoad Kigali: Road Crash Risk-Pattern Alert and Police Response System

**Student:** Shimwa Elois Arnaud | **ID:** 20251IMA112 | **Group:** D
**Course:** INSY 8311, Database Development with PL/SQL | **Instructor:** Eric Maniraguha
**Domain:** Public safety and security (road safety and traffic policing) | **Database:** Oracle Database 21c

## Problem statement
Road traffic crashes are a serious public safety problem. In Kigali, police data show high rates of crash injuries, especially for young men, pedestrians and motorcycle users. Crash records sit in separate reports and spreadsheets, and Rwanda lacks a comprehensive crash data system. Dangerous patterns (for example severe crashes at night on a certain road type) are noticed late, police action is not tracked, and invalid entries can enter the records unchecked.

## Solution in two sentences
SafeRoad Kigali is an Oracle PL/SQL database that records each crash and automatically raises a pattern alert when severe crashes in a risk pattern (time band plus road type) reach a threshold. It requires a recorded police action before an alert can be closed, and it logs every denied action in an audit log.

## Objectives
**Main objective:** Build an Oracle database with PL/SQL that records road crashes in Kigali, detects high-risk crash patterns automatically, and tracks the police response to each one.

1. Normalize real Kigali Traffic Police crash data into 3NF tables.
2. Count severe crashes per risk pattern and raise an alert at a set threshold.
3. Require a recorded police action before an alert can be closed.
4. Block invalid records and log every denied action.
5. Present crashes and alerts in an Oracle APEX dashboard and form.

## Data source
- **Dataset:** RW Police data 2013, Kigali Traffic Police crash reports (2,588 records, 12 columns, no names or IDs; no dates or locations in the file)
- **Link:** https://figshare.com/articles/New_draft_item/2058630
- **Licence:** [confirm on the figshare page]
- **Raw file and dataset card:** `data/raw/` and `data/dataset_card.md`
- **Limitation:** the data is from 2013, so it demonstrates the method, not the current situation.

## Innovation
Analytics dashboard plus user interface in **Oracle APEX**, connected live to the database: charts of crashes by time band, road type, vehicle type and outcome, a list of open alerts, and a form that calls the PL/SQL procedures. Business rules stay in PL/SQL.

## Planned tables (12)
Core: CRASH, CRASH_PARTY, CRASH_PERSON. Lookups: TIME_BAND, ROAD_TYPE, ROAD_CONDITION, WEATHER_CONDITION, CRASH_TYPE, VEHICLE_TYPE. System: PATTERN_ALERT, ENFORCEMENT_ACTION, AUDIT_LOG.

## Planned PL/SQL features
| Type | Name | Where it is used |
|---|---|---|
| Function | fn_severe_count | Counts severe crashes in a pattern |
| Procedure | prc_add_crash | Saves a crash and creates a pattern alert at the threshold |
| Procedure | prc_record_action, prc_close_alert | Records a police action; closes an alert |
| Cursor | prc_open_alerts_report | Lists every open alert |
| Trigger | trg_validate_crash | Blocks invalid values and logs the attempt |
| Trigger | trg_close_alert_rule | Blocks closing an alert with no police action and logs the attempt |
| Package | pkg_saferoad | Holds the above, with custom exceptions |

## Phase I – Business Process Modeling
- **Process:** [one or two sentences about your process]
- **Tool used:** [draw.io, Lucidchart or Canva]
- **Published diagram link:** [paste your published link]
- **Explanation:** [link to docs/business_process/business_process_explanation.pdf]

## Phase II – Data Sourcing, Normalization and Logical Design
- Dataset card with quality counts: `data/dataset_card.md`
- Normalization UNF to 3NF with real rows and field mapping: `docs/design/normalization.md`
- Logical ERD (crow's-foot): `docs/design/erd.png`
- Data dictionary: `docs/design/data_dictionary.md`

## Repository structure
```
data/raw/            raw file, never edited
data/                dataset_card.md
docs/research/       research log
docs/proposal/       2-page proposal
docs/presentation/   slides
docs/business_process/  Phase I files
docs/design/         Phase II files
```

## References (APA)
- Oracle. (n.d.). PL/SQL triggers. In *Oracle Database PL/SQL language reference* (19c). https://docs.oracle.com/en/database/oracle/oracle-database/19/lnpls/plsql-triggers.html
- Patel, A., Krebs, E., Andrade, L., Rulisa, S., Vissoci, J. R. N., & Staton, C. A. (2016). The epidemiology of road traffic injury hotspots in Kigali, Rwanda from police data. *BMC Public Health, 16*, 697. https://doi.org/10.1186/s12889-016-3359-4
- Patel, A., Krebs, E., Andrade, L., Rulisa, S., Vissoci, J. R. N., & Staton, C. A. (2016). *RW Police data 2013* [Data set]. figshare. https://figshare.com/articles/New_draft_item/2058630
- University of Rwanda, African Centre of Excellence in Data Science. (n.d.). *ACEDS, CMU launch an automatic Road Traffic Crashes Data Management System project*. https://aceds.ur.ac.rw/node/176
- Wang, D., Krebs, E., Vissoci, J. R. N., de Andrade, L., Rulisa, S., & Staton, C. A. (2020). Built environment analysis for road traffic crash hotspots in Kigali, Rwanda. *Frontiers in Sustainable Cities, 2*, 17. https://doi.org/10.3389/frsc.2020.00017
- World Health Organization. (2023). *Global status report on road safety 2023*. https://www.who.int/publications/i/item/9789240086517
