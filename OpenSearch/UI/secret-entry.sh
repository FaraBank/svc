#!/bin/bash
set -euo pipefail

. /usr/local/lib/read-secret.sh

OPENSEARCH_PASSWORD="$(read_secret /run/secrets/opensearch_password)"
export OPENSEARCH_PASSWORD

exec /usr/share/opensearch-dashboards/opensearch-dashboards-docker-entrypoint.sh "$@"
