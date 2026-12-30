#!/bin/sh
# Entrypoint of the API image. Builds the connection strings from the Docker
# secrets, so passwords are never stored in the image or in compose.yml.
set -e
. /usr/local/lib/read-secret.sh

dml_pwd="$(read_secret /run/secrets/pg_fab_dml_api_password)"
export NHibernateExtendedConfig__ConnectionString="Server=pgdb;Port=5432;Database=fab;uid=fab_dml_api;pwd=${dml_pwd}"

# The API applies its own migrations at startup, as the DDL user.
ddl_pwd="$(read_secret /run/secrets/pg_fab_ddl_fw_password)"
export MigrationConfig__ConnectionString="Server=pgdb;Port=5432;Database=fab;uid=fab_ddl_fw;pwd=${ddl_pwd}"

exec "$@"
