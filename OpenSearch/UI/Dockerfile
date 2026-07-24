ARG OS_UI_VER
FROM opensearchproject/opensearch-dashboards:${OS_UI_VER}

ARG OS_EG_PWD
ENV OPENSEARCH_INITIAL_ADMIN_PASSWORD=${OS_EG_PWD}
RUN test -n "${OPENSEARCH_INITIAL_ADMIN_PASSWORD}" && echo "OPENSEARCH_INITIAL_ADMIN_PASSWORD is `${OPENSEARCH_INITIAL_ADMIN_PASSWORD}`"

ARG OS_EG_URL
ENV OPENSEARCH_HOSTS=${OS_EG_URL}
RUN test -n "${OPENSEARCH_HOSTS}" && echo "OPENSEARCH_HOSTS is `${OPENSEARCH_HOSTS}`"

COPY ./cfg/opensearch_dashboards.yml /usr/share/opensearch-dashboards/config/opensearch_dashboards.yml
COPY ./.tls/root-ca.pem /usr/share/opensearch-dashboards/config/root-ca.pem
COPY ./.tls/admin.pem /usr/share/opensearch-dashboards/config/admin.pem
COPY ./.tls/admin-key.pem /usr/share/opensearch-dashboards/config/admin-key.pem

# Default configuration
ENV DISABLE_SECURITY_DASHBOARDS_PLUGIN=false