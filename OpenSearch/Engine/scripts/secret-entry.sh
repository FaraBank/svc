#!/bin/bash
set -euo pipefail

. /usr/local/lib/read-secret.sh

OS_EG_PWD="$(read_secret /run/secrets/opensearch_password)"
export OS_EG_PWD

/usr/local/bin/update-opensearch-password.sh
unset OS_EG_PWD

exec /usr/share/opensearch/opensearch-docker-entrypoint.sh "$@"
