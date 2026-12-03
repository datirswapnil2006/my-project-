#!/usr/bin/env bash
set -euo pipefail

echo "[1/4] Installing PostgreSQL..."
sudo apt-get update -y
sudo apt-get install -y postgresql postgresql-contrib
sudo systemctl enable --now postgresql

echo "[2/4] Hardening pg_hba.conf..."
HBA_FILE=$(sudo -u postgres psql -t -P format=unaligned -c 'SHOW hba_file;')
sudo sed -i 's/^\(local\s\+all\s\+all\s\+\)peer/\1scram-sha-256/' "$HBA_FILE"
sudo sed -i 's/^\(host\s\+all\s\+all\s\+127\.0\.0\.1\/32\s\+\)md5/\1scram-sha-256/' "$HBA_FILE"
sudo sed -i 's/^\(host\s\+all\s\+all\s\+::1\/128\s\+\)md5/\1scram-sha-256/' "$HBA_FILE"
sudo systemctl reload postgresql

echo "[3/4] Staging CSV and executing setup.sql..."
cp ./employees.csv /tmp/employees.csv
chmod 644 /tmp/employees.csv
sudo -u postgres psql -f ./setup.sql

echo "[4/4] Verifying imported data..."
sudo -u postgres psql -d company_db -c "SELECT * FROM employees;"
