#!/bin/sh
set -e

read_secret() {
	path="$1"
	if [ ! -r "$path" ]; then
		echo "Missing secret file: $path" >&2
		exit 1
	fi
	value=$(tr -d '\r' < "$path")
	if [ -z "$value" ]; then
		echo "Secret file is empty: $path" >&2
		exit 1
	fi
	printf '%s' "$value"
}

pwd="$(read_secret /run/secrets/pg_fab_dml_api_password)"
export NHibernateExtendedConfig__ConnectionString="Server=pgdb;Port=5432;Database=fab;uid=fab_dml_api;pwd=${pwd}"

exec "$@"
