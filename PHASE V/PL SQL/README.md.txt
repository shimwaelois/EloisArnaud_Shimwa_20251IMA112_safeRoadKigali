# SafeRoad Kigali — Phase V: PL/SQL Development

**Student:** Shimwa Elois Arnaud  
**Student ID:** 20251IMA112  
**Group:** D  
**Course:** INSY 8311 — Database Development with PL/SQL

## 1. Implemented Procedures

| Procedure | Purpose |
|---|---|
| `prc_record_action` | Records a police enforcement action for an OPEN alert. |
| `prc_close_alert` | Closes an alert after an enforcement action has been recorded. |
| `prc_add_crash` | Inserts a crash and generates its ID when necessary. |
| `prc_open_alerts_report` | Reports OPEN alerts using an explicit cursor and BULK COLLECT. |

## 2. Implemented Functions

| Function | Purpose |
|---|---|
| `fn_party_count` | Counts parties involved in a crash. |
| `fn_get_alert_status` | Retrieves the status of an alert. |
| `fn_validate_age` | Validates an age value. |
| `fn_severe_count` | Counts crashes for a specified time band, road type and outcome. |

## 3. Package

`PKG_SAFEROAD` groups the four business functions. It includes a private helper procedure, `check_positive_id`, for validating positive IDs.

## 4. Cursor

`prc_open_alerts_report` uses an explicit cursor and `BULK COLLECT` to retrieve OPEN alerts.

## 5. Window Function Analytics

Four analytical queries were implemented:

1. `RANK()` — ranks road types by crash frequency.
2. `DENSE_RANK()` — ranks time bands by crash frequency.
3. `LAG()` — compares crash counts with the previous time band.
4. `SUM() OVER()` — calculates a running total of crashes.

## 6. Exception Handling

The procedures and functions include exception handling for invalid inputs, missing records and database errors. User-defined exceptions are raised using `RAISE_APPLICATION_ERROR`.

## 7. Transaction Management

Transaction tests demonstrated:

- `SAVEPOINT` to mark a transaction point.
- `ROLLBACK TO` to undo selected changes.
- `COMMIT` to save changes permanently.
- A failed insert rejected by a CHECK constraint without changing the data.

Procedures leave transaction control to the caller where appropriate.

## 8. Design Decisions

- `%TYPE` is used where appropriate to follow database column definitions.
- `IN`, `OUT` and `IN OUT` parameters are used to pass inputs and return results.
- Business rules are implemented in the database to maintain consistent validation.
- Application errors are handled with user-friendly messages.
- Window functions provide ranking, comparison and cumulative analysis.
- Naming conventions use `prc_` for procedures, `fn_` for functions and `pkg_` for packages.

## 9. Compilation and Testing

All implemented procedures, functions, the package specification and package body were verified as `VALID`.

Normal-input and invalid-input tests were performed. The cursor, package, analytics and transaction operations were also tested.

## 10. Conclusion

Phase V implemented and tested the SafeRoad Kigali PL/SQL business logic, analytical queries, package, explicit cursor and transaction controls.