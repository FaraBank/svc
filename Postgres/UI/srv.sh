#!/bin/sh
set -e

. /usr/local/lib/read-secret.sh

pgpass_escape() {
	printf '%s' "$1" | sed 's/\\/\\\\/g; s/:/\\:/g'
}

mkdir -p /var/lib/pgadmin
passfile=/var/lib/pgadmin/.pgpass
: > "$passfile"
printf '%s\n' "pgdb:5432:*:pg:$(pgpass_escape "$(read_secret /run/secrets/pg_password)")" >> "$passfile"
printf '%s\n' "pgdb:5432:*:fab_owner:$(pgpass_escape "$(read_secret /run/secrets/pg_fab_owner_password)")" >> "$passfile"
printf '%s\n' "pgdb:5432:*:fab_ddl_fw:$(pgpass_escape "$(read_secret /run/secrets/pg_fab_ddl_fw_password)")" >> "$passfile"
printf '%s\n' "pgdb:5432:*:fab_dml_api:$(pgpass_escape "$(read_secret /run/secrets/pg_fab_dml_api_password)")" >> "$passfile"
printf '%s\n' "pgdb:5432:*:kc_owner:$(pgpass_escape "$(read_secret /run/secrets/pg_kc_owner_password)")" >> "$passfile"
chmod 600 "$passfile"

exec /entrypoint.sh
