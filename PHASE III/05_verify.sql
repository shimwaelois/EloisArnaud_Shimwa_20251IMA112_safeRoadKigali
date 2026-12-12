-- ============================================================
-- Name:       Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group:      D
-- Project:    SafeRoad Kigali (Road Crash Risk-Pattern Alert and Police Response System)
-- Script:     05_verify.sql  (Task 6: verification)
-- Run as:     elois_admin connected to fri_20251ima112_elois_sr_db
--             (Part B); Part A needs SYS in the root container.
-- ============================================================
SET LINESIZE 200 PAGESIZE 100
COLUMN name FORMAT A32
COLUMN file_name FORMAT A60
COLUMN tablespace_name FORMAT A16
SPOOL 05_verify_output.txt

SELECT TO_CHAR(SYSDATE,'YYYY-MM-DD HH24:MI:SS') AS run_at FROM dual;
SHOW USER;
SHOW CON_NAME;

-- 1. The PDB exists and is open
SELECT con_id, name, open_mode FROM v$pdbs;

-- 1b. Saved state (run as SYS in the root container, Part A)
-- SELECT con_name, state FROM dba_pdb_saved_states;

-- 2. Admin user: default and temporary tablespaces
SELECT username, default_tablespace, temporary_tablespace
FROM   dba_users WHERE username = 'ELOIS_ADMIN';

-- 2b. Quotas
SELECT tablespace_name, max_bytes FROM dba_ts_quotas WHERE username = 'ELOIS_ADMIN';

-- 3. Tablespaces: size, autoextend, next, maximum size
SELECT tablespace_name, ROUND(bytes/1048576) AS size_mb, autoextensible,
       ROUND(increment_by * (SELECT TO_NUMBER(value) FROM v$parameter WHERE name = 'db_block_size') / 1048576) AS next_mb,
       ROUND(maxbytes/1048576) AS max_mb
FROM   dba_data_files
WHERE  tablespace_name IN ('SAFEROAD_DATA','SAFEROAD_IDX')
UNION ALL
SELECT tablespace_name, ROUND(bytes/1048576), autoextensible,
       ROUND(increment_by * (SELECT TO_NUMBER(value) FROM v$parameter WHERE name = 'db_block_size') / 1048576),
       ROUND(maxbytes/1048576)
FROM   dba_temp_files
WHERE  tablespace_name = 'SAFEROAD_TEMP';

-- 4. Archive log mode of the database
SELECT name, log_mode FROM v$database;

SPOOL OFF
