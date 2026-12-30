#!/bin/sh
set -e
. /usr/local/lib/read-secret.sh

KC_DB_PASSWORD="$(read_secret /run/secrets/pg_kc_owner_password)"
KC_BOOTSTRAP_ADMIN_PASSWORD="$(read_secret /run/secrets/kc_admin_password)"
export KC_DB_PASSWORD KC_BOOTSTRAP_ADMIN_PASSWORD

exec /opt/keycloak/bin/kc.sh "$@"
