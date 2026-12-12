
-- ============================================================
-- Name: Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group: D
-- Project: SafeRoad Kigali
-- Phase VI: Trigger Enforcement and Auditing
-- ============================================================

-- COMPOUND TRIGGER: CRASH

CREATE OR REPLACE TRIGGER trg_crash_control
FOR INSERT OR UPDATE OR DELETE ON "CRASH"
COMPOUND TRIGGER

    v_operation VARCHAR2(10);

    BEFORE STATEMENT IS
        v_day_status VARCHAR2(20);
    BEGIN
        IF INSERTING THEN
            v_operation := 'INSERT';
        ELSIF UPDATING THEN
            v_operation := 'UPDATE';
        ELSE
            v_operation := 'DELETE';
        END IF;

        v_day_status := fn_check_restricted_day(SYSDATE);

        IF v_day_status <> 'ALLOWED' THEN
            prc_log_phase6(
                'CRASH', v_operation, 'DENIED',
                'Blocked because today is ' || v_day_status
            );

            RAISE_APPLICATION_ERROR(
                -20110,
                'Operation denied: employees cannot modify crash records on weekdays or public holidays.'
            );
        END IF;
    END BEFORE STATEMENT;

    AFTER STATEMENT IS
    BEGIN
        prc_log_phase6(
            'CRASH', v_operation, 'ALLOWED',
            'Crash table operation completed successfully.'
        );
    END AFTER STATEMENT;

END trg_crash_control;
/

-- SIMPLE TRIGGERS: CRASH_PARTY

CREATE OR REPLACE TRIGGER trg_party_block
BEFORE INSERT OR UPDATE OR DELETE ON CRASH_PARTY
DECLARE
    v_operation VARCHAR2(10);
    v_day_status VARCHAR2(20);
BEGIN
    IF INSERTING THEN
        v_operation := 'INSERT';
    ELSIF UPDATING THEN
        v_operation := 'UPDATE';
    ELSE
        v_operation := 'DELETE';
    END IF;

    v_day_status := fn_check_restricted_day(SYSDATE);

    IF v_day_status <> 'ALLOWED' THEN
        prc_log_phase6(
            'CRASH_PARTY', v_operation, 'DENIED',
            'Blocked because today is ' || v_day_status
        );

        RAISE_APPLICATION_ERROR(
            -20111,
            'Operation denied: CRASH_PARTY cannot be modified on weekdays or public holidays.'
        );
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_party_allowed
AFTER INSERT OR UPDATE OR DELETE ON CRASH_PARTY
DECLARE
    v_operation VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_operation := 'INSERT';
    ELSIF UPDATING THEN
        v_operation := 'UPDATE';
    ELSE
        v_operation := 'DELETE';
    END IF;

    prc_log_phase6(
        'CRASH_PARTY', v_operation, 'ALLOWED',
        'CRASH_PARTY operation completed successfully.'
    );
END;
/

-- SIMPLE TRIGGERS: CRASH_PERSON

CREATE OR REPLACE TRIGGER trg_person_block
BEFORE INSERT OR UPDATE OR DELETE ON CRASH_PERSON
DECLARE
    v_operation VARCHAR2(10);
    v_day_status VARCHAR2(20);
BEGIN
    IF INSERTING THEN
        v_operation := 'INSERT';
    ELSIF UPDATING THEN
        v_operation := 'UPDATE';
    ELSE
        v_operation := 'DELETE';
    END IF;

    v_day_status := fn_check_restricted_day(SYSDATE);

    IF v_day_status <> 'ALLOWED' THEN
        prc_log_phase6(
            'CRASH_PERSON', v_operation, 'DENIED',
            'Blocked because today is ' || v_day_status
        );

        RAISE_APPLICATION_ERROR(
            -20112,
            'Operation denied: CRASH_PERSON cannot be modified on weekdays or public holidays.'
        );
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_person_allowed
AFTER INSERT OR UPDATE OR DELETE ON CRASH_PERSON
DECLARE
    v_operation VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_operation := 'INSERT';
    ELSIF UPDATING THEN
        v_operation := 'UPDATE';
    ELSE
        v_operation := 'DELETE';
    END IF;

    prc_log_phase6(
        'CRASH_PERSON', v_operation, 'ALLOWED',
        'CRASH_PERSON operation completed successfully.'
    );
END;
/
