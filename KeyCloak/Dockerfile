ARG KC_EG_VER
FROM quay.io/keycloak/keycloak:${KC_EG_VER}

COPY import/fab.json /opt/keycloak/data/import/fab.json
COPY --from=shared --chmod=644 read-secret.sh /usr/local/lib/read-secret.sh
COPY secret-entry.sh /opt/keycloak/secret-entry.sh

ENV KC_DB=postgres
ENV KC_DB_URL=jdbc:postgresql://pgdb:5432/kc
ENV KC_DB_USERNAME=kc_owner
ENV KC_HOSTNAME_STRICT=false
ENV KC_LOG_LEVEL=info
ENV KC_METRICS_ENABLED=true
ENV KC_HEALTH_ENABLED=true
# Keep /health on 8080, where the API checks it. Metrics are on the management port, 9000.
ENV KC_HTTP_MANAGEMENT_HEALTH_ENABLED=false
ENV KC_BOOTSTRAP_ADMIN_USERNAME=admin
ENV KC_HTTP_ENABLED=true
ENV KC_PROXY_HEADERS=xforwarded

USER root
RUN chmod 755 /opt/keycloak/secret-entry.sh
USER 1000

ENTRYPOINT ["/bin/sh", "/opt/keycloak/secret-entry.sh"]
CMD ["start", "--import-realm"]
