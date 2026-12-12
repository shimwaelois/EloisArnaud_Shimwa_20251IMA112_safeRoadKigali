# Phase III: how to run the scripts

PDB name: `fri_20251ima112_elois_sr_db` (27 characters). Admin user: `elois_admin`, password `elois` (lab convention only). EM Express HTTPS port: **5512** (last two digits of ID 112 are 12).

| Order | Script | Connect as | Container |
|---|---|---|---|
| 1 | 01_create_pdb.sql | SYS AS SYSDBA | root (CDB$ROOT) |
| 2 | 02_create_user.sql | SYS AS SYSDBA | switches to your PDB |
| 3 | 03_tablespaces.sql | SYS AS SYSDBA | your PDB |
| 4 | 04_archive_log.sql | SYS AS SYSDBA | root (CDB$ROOT) |
| 5 | 05_verify.sql | elois_admin | your PDB |

The seed and destination paths in scripts 01 and 03 have been filled using your Oracle query result. Before running script 01, make sure the destination folder exists: `D:\ORCL\ORADATA\XE\FRI_20251IMA112_ELOIS_SR_DB\`.

## Task 5: EM Express (run as SYS, inside your PDB)
```sql
ALTER SESSION SET CONTAINER = fri_20251ima112_elois_sr_db;
EXEC DBMS_XDB_CONFIG.SETHTTPSPORT(5512);
SELECT DBMS_XDB_CONFIG.GETHTTPSPORT FROM dual;
```
Then open https://localhost:5512/em, log in as `elois_admin` with the container name left empty or set to your PDB name, and screenshot the page showing your PDB name, your username and the Storage / Tablespaces page. If it does not open, check the listener and the XDB dispatcher; if EM Express is unavailable, use SQL Developer's DBA panel instead.

## Screenshots (save in screenshots/, each showing the PDB name, date and time)
1. `SHOW CON_NAME` and `SELECT ... FROM v$pdbs` showing the PDB open
2. Connection as elois_admin (`SHOW USER`)
3. Tablespace query output (size, autoextend, next, maximum)
4. Admin user default and temporary tablespaces
5. Archive log mode output
6. EM Express: PDB name, username, tablespaces page
