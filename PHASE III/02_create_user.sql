-- ============================================================
-- Name:       Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group:      D
-- Project:    SafeRoad Kigali (Road Crash Risk-Pattern Alert and Police Response System)
-- Script:     02_create_user.sql  (Task 2: PDB admin user)
-- Run as:     SYS AS SYSDBA
-- ============================================================

ALTER SESSION SET CONTAINER = fri_20251ima112_elois_sr_db;
SHOW CON_NAME;

-- Lab-only convention: password = first name. Never do this on a real system.
CREATE USER elois_admin IDENTIFIED BY elois;
GRANT DBA TO elois_admin;

-- Remove the temporary bootstrap user created with the PDB
DROP USER pdb_boot CASCADE;

-- Test the connection (SQL*Plus or SQL Developer connection):
--   CONNECT elois_admin/elois@//localhost:1521/fri_20251ima112_elois_sr_db
--   SHOW USER;
--   SHOW CON_NAME;
-- Take a screenshot of this connection.
