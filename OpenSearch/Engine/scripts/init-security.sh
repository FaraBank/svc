#!/bin/bash

/usr/local/bin/docker-entrypoint.sh "$@" &

pid=$!

echo "Waiting for OpenSearch..."

until curl -k https://localhost:9200 >/dev/null 2>&1; do
    sleep 5
done

/usr/share/opensearch/plugins/opensearch-security/tools/securityadmin.sh \
  -cd /usr/share/opensearch/config/opensearch-security/ \
  -cacert /usr/share/opensearch/config/root-ca.pem \
  -cert /usr/share/opensearch/config/admin.pem \
  -key /usr/share/opensearch/config/admin-key.pem \
  -nhnv \
  -icl

wait $pid