ARG KC_EG_VER
FROM quay.io/keycloak/keycloak:${KC_EG_VER}

# Copy realms
COPY import/fb-realm.json /opt/keycloak/data/import/fb-realm.json

# Default configuration
ENV KC_DB=postgres \
    KC_DB_URL=jdbc:postgresql://pgdb:5432/kc \
    KC_DB_USERNAME=kc_owner \
    KC_HOSTNAME=localhost \
    KC_HOSTNAME_STRICT=false \
    KC_HOSTNAME_STRICT_HTTPS=false \
    KC_LOG_LEVEL=info \
    KC_METRICS_ENABLED=true \
    KC_HEALTH_ENABLED=true \
    KC_HTTP_ENABLED=true

ENTRYPOINT ["/opt/keycloak/bin/kc.sh"]
CMD ["start", "--import-realm"]