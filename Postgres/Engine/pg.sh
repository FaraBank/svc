#!/bin/bash
set -e

###############################################################################
# 1. CREATE ROLES + DATABASES
###############################################################################

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL

-- ---------------------------------------------------------------------------
-- Roles
-- ---------------------------------------------------------------------------
CREATE ROLE fb_ddl NOLOGIN;
CREATE ROLE fb_dml NOLOGIN;

CREATE USER fb_owner WITH LOGIN PASSWORD '$PG_FB_OWNER_PWD' NOSUPERUSER NOCREATEDB;

CREATE USER fb_ddl_fw WITH LOGIN PASSWORD '$PG_FB_DDL_FW_PWD' NOSUPERUSER NOCREATEDB;
GRANT fb_ddl TO fb_ddl_fw;

CREATE USER fb_dml_api WITH LOGIN PASSWORD '$PG_FB_DML_API_PWD' NOSUPERUSER NOCREATEDB;
GRANT fb_dml TO fb_dml_api;

-- ---------------------------------------------------------------------------
-- Database
-- ---------------------------------------------------------------------------
CREATE DATABASE fb OWNER fb_owner;

-- Flyway needs ability to create schemas
GRANT CONNECT, CREATE ON DATABASE fb TO fb_ddl;

-- API only connects
GRANT CONNECT ON DATABASE fb TO fb_dml;

EOSQL

###############################################################################
# 2. CONFIGURE FB DATABASE
###############################################################################

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "fb" <<-EOSQL

-- ---------------------------------------------------------------------------
-- IMPORTANT: public schema must be usable by Flyway
-- ---------------------------------------------------------------------------
ALTER SCHEMA public OWNER TO fb_owner;

GRANT USAGE, CREATE ON SCHEMA public TO fb_ddl;
GRANT USAGE ON SCHEMA public TO fb_dml;

-- ---------------------------------------------------------------------------
-- Existing objects (if any exist at init time)
-- ---------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA public
TO fb_dml;

GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA public
TO fb_dml;

-- ---------------------------------------------------------------------------
-- Default privileges (CRITICAL)
-- ---------------------------------------------------------------------------
-- Objects created by Flyway
ALTER DEFAULT PRIVILEGES FOR ROLE fb_ddl
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO fb_dml;

ALTER DEFAULT PRIVILEGES FOR ROLE fb_ddl
GRANT USAGE, SELECT ON SEQUENCES TO fb_dml;

-- Objects created by owner (if any migrations run under owner)
ALTER DEFAULT PRIVILEGES FOR ROLE fb_ddl
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO fb_dml;

ALTER DEFAULT PRIVILEGES FOR ROLE fb_ddl
GRANT USAGE, SELECT ON SEQUENCES TO fb_dml;

EOSQL

###############################################################################
# 3. KEYCLOAK DB
###############################################################################

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL

CREATE USER kc_owner
WITH LOGIN PASSWORD '$PG_KC_OWNER_PWD'
NOSUPERUSER NOCREATEDB;

CREATE DATABASE kc OWNER kc_owner;

GRANT CONNECT ON DATABASE kc TO kc_owner;

EOSQL