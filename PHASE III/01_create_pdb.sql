-- ============================================================
-- Name:       Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group:      D
-- Project:    SafeRoad Kigali (Road Crash Risk-Pattern Alert and Police Response System)
-- Script:     01_create_pdb.sql  (Task 1: create, open and save the PDB)
-- Run as:     SYS AS SYSDBA, connected to the root container (CDB$ROOT)
-- ============================================================

SHOW CON_NAME;

-- The name follows GroupName_StudentID_FirstName_ProjectName_DB.
-- fri_20251ima112_elois_sr_db is 27 characters (limit is 30).
SELECT LENGTH('fri_20251ima112_elois_sr_db') AS name_length FROM dual;

-- Folder of the seed files: copy the folder part of the path for FILE_NAME_CONVERT
SELECT name FROM v$datafile WHERE con_id = 2;

-- PDB admin user here is only a temporary bootstrap user (pdb_boot);
-- the real admin user elois_admin is created in 02_create_user.sql.
-- EDIT the two paths: first = seed folder from the query above, second = new folder for this PDB.
CREATE PLUGGABLE DATABASE fri_20251ima112_elois_sr_db
  ADMIN USER pdb_boot IDENTIFIED BY "Boot_Temp_123"
  FILE_NAME_CONVERT = (
    'D:\ORCL\ORADATA\XE\PDBSEED\',
    'D:\ORCL\ORADATA\XE\FRI_20251IMA112_ELOIS_SR_DB\');

-- If your instance uses Oracle Managed Files (db_create_file_dest is set), use instead:
--   CREATE PLUGGABLE DATABASE fri_20251ima112_elois_sr_db
--     ADMIN USER pdb_boot IDENTIFIED BY "Boot_Temp_123";

ALTER PLUGGABLE DATABASE fri_20251ima112_elois_sr_db OPEN;

-- Save the state so the PDB opens automatically after a restart
ALTER PLUGGABLE DATABASE fri_20251ima112_elois_sr_db SAVE STATE;

SELECT con_id, name, open_mode FROM v$pdbs;
