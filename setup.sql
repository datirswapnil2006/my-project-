-- Create non-root superuser and restricted read-only user
DO $$ BEGIN IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'admin_user') THEN CREATE ROLE admin_user WITH LOGIN SUPERUSER CREATEDB CREATEROLE PASSWORD 'AdminPass123!'; END IF; IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'limited_user') THEN CREATE ROLE limited_user WITH LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE PASSWORD 'LimitedPass123!'; END IF; END $$;

-- Create database if it does not exist
SELECT 'CREATE DATABASE company_db OWNER admin_user'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'company_db')\gexec

\c company_db

-- Create employees table
CREATE TABLE IF NOT EXISTS employees (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50)
);

-- Grant read-only permissions to limited_user
GRANT CONNECT ON DATABASE company_db TO limited_user;
GRANT USAGE ON SCHEMA public TO limited_user;
GRANT SELECT ON TABLE employees TO limited_user;

-- Load sample CSV data
TRUNCATE TABLE employees;
COPY employees(id, name, department)
FROM '/tmp/employees.csv'
DELIMITER ','
CSV HEADER;
