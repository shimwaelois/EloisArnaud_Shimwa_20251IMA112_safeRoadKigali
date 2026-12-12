-- ============================================================
-- Name:       Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group:      D
-- Project:    SafeRoad Kigali (Road Crash Risk-Pattern Alert and Police Response System)
-- Script:     03_tablespaces.sql  (Task 3: tablespaces and admin defaults)
-- Run as:     SYS AS SYSDBA (or elois_admin), inside the PDB
-- ============================================================

ALTER SESSION SET CONTAINER = fri_20251ima112_elois_sr_db;

-- PDB data-file destination folder confirmed from your Oracle installation.
-- SELECT file_name FROM dba_data_files WHERE tablespace_name = 'SYSTEM';
DEFINE pdb_folder = 'D:\ORCL\ORADATA\XE\FRI_20251IMA112_ELOIS_SR_DB'
ALTER SESSION SET db_create_file_dest = '&pdb_folder';

-- Data tablespace
CREATE TABLESPACE saferoad_data
  DATAFILE SIZE 100M AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

-- Index tablespace
CREATE TABLESPACE saferoad_idx
  DATAFILE SIZE 50M AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Temporary tablespace
CREATE TEMPORARY TABLESPACE saferoad_temp
  TEMPFILE SIZE 50M AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Defaults and quotas for the admin user
ALTER USER elois_admin
  DEFAULT TABLESPACE saferoad_data
  TEMPORARY TABLESPACE saferoad_temp
  QUOTA UNLIMITED ON saferoad_data
  QUOTA UNLIMITED ON saferoad_idx;
