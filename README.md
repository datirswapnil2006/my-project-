# PostgreSQL Deployment & Security Hardening

Automated scripts and SQL definitions to deploy PostgreSQL on Ubuntu 22.04 (`jammy`), enforce `scram-sha-256` password authentication, configure role-based access control, and import sample CSV data.

## Project Files

- `deploy.sh` — Idempotent bash script that installs PostgreSQL, updates `pg_hba.conf`, stages the CSV, and runs `setup.sql`.
- `setup.sql` — SQL script that creates `admin_user` and `limited_user`, initializes `company_db` and the `employees` table, grants read-only access, and runs `COPY`.
- `employees.csv` — Sample employee dataset loaded into `company_db`.
