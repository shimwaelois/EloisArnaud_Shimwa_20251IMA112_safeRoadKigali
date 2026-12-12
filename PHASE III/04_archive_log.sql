-- ============================================================
-- Name:       Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group:      D
-- Project:    SafeRoad Kigali (Road Crash Risk-Pattern Alert and Police Response System)
-- Script:     04_archive_log.sql  (Task 4: archive logging)
-- Run as:     SYS AS SYSDBA, connected to the root container (CDB$ROOT)
-- ============================================================

-- Why ARCHIVELOG cannot be enabled for a single PDB:
-- All PDBs in a container database share one instance, one set of redo log files
-- and one control file. Archiving copies those shared redo logs, so the mode is
-- a property of the whole CDB. Changing it needs SYSDBA access and a restart
-- of the entire CDB, which would affect every PDB on the server.

-- Check and show the current mode (safe on any server)
SELECT name, log_mode FROM v$database;
-- In SQL*Plus only:
ARCHIVE LOG LIST;

-- LOCAL INSTALLATION ONLY. Do NOT run on the shared lab server.
-- Remove the leading -- from the lines below to enable ARCHIVELOG:
-- SHUTDOWN IMMEDIATE;
-- STARTUP MOUNT;
-- ALTER DATABASE ARCHIVELOG;
-- ALTER DATABASE OPEN;
-- ALTER PLUGGABLE DATABASE ALL OPEN;
-- SELECT name, log_mode FROM v$database;
