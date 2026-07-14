#!/bin/bash
set -e

###############################################################################
# 1. CREATE ROLES + DATABASES
###############################################################################

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL

-- ---------------------------------------------------------------------------
-- Roles
-- ---------------------------------------------------------------------------
CREATE USER fb_owner
WITH LOGIN PASSWORD '$POSTGRES_FB_OWNER_PASSWORD'
NOSUPERUSER NOCREATEDB;

CREATE USER fb_ddl_flyway
WITH LOGIN PASSWORD '$POSTGRES_FB_DDL_FLYWAY_PASSWORD'
NOSUPERUSER NOCREATEDB;

CREATE USER fb_dml_api
WITH LOGIN PASSWORD '$POSTGRES_FB_DML_API_PASSWORD'
NOSUPERUSER NOCREATEDB;

-- ---------------------------------------------------------------------------
-- Database
-- ---------------------------------------------------------------------------
CREATE DATABASE fb OWNER fb_owner;

-- Flyway needs ability to create schemas
GRANT CONNECT, CREATE ON DATABASE fb TO fb_ddl_flyway;

-- API only connects
GRANT CONNECT ON DATABASE fb TO fb_dml_api;

EOSQL

###############################################################################
# 2. CONFIGURE FB DATABASE
###############################################################################

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "fb" <<-EOSQL

-- ---------------------------------------------------------------------------
-- IMPORTANT: public schema must be usable by Flyway
-- ---------------------------------------------------------------------------
ALTER SCHEMA public OWNER TO fb_owner;

GRANT USAGE, CREATE ON SCHEMA public TO fb_ddl_flyway;
GRANT USAGE ON SCHEMA public TO fb_dml_api;

-- ---------------------------------------------------------------------------
-- Existing objects (if any exist at init time)
-- ---------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA public
TO fb_dml_api;

GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA public
TO fb_dml_api;

-- ---------------------------------------------------------------------------
-- Default privileges (CRITICAL)
-- ---------------------------------------------------------------------------
-- Objects created by Flyway
ALTER DEFAULT PRIVILEGES FOR ROLE fb_ddl_flyway
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO fb_dml_api;

ALTER DEFAULT PRIVILEGES FOR ROLE fb_ddl_flyway
GRANT USAGE, SELECT ON SEQUENCES TO fb_dml_api;

-- Objects created by owner (if any migrations run under owner)
ALTER DEFAULT PRIVILEGES FOR ROLE fb_owner
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO fb_dml_api;

ALTER DEFAULT PRIVILEGES FOR ROLE fb_owner
GRANT USAGE, SELECT ON SEQUENCES TO fb_dml_api;

EOSQL

###############################################################################
# 3. KEYCLOAK DB
###############################################################################

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL

CREATE USER kc_owner
WITH LOGIN PASSWORD '$POSTGRES_KC_OWNER_PASSWORD'
NOSUPERUSER NOCREATEDB;

CREATE DATABASE kc OWNER kc_owner;

GRANT CONNECT ON DATABASE kc TO kc_owner;

EOSQL