ARG OS_UI_VER
FROM opensearchproject/opensearch-dashboards:${OS_UI_VER}

ARG OS_EG_PWD
ENV OPENSEARCH_INITIAL_ADMIN_PASSWORD=${OS_EG_PWD}
RUN test -n "${OPENSEARCH_INITIAL_ADMIN_PASSWORD}" && echo "OPENSEARCH_INITIAL_ADMIN_PASSWORD is empty"

ARG OS_EG_URL
ENV OPENSEARCH_HOSTS=${OS_EG_URL}
RUN test -n "${OPENSEARCH_HOSTS}" && echo "OPENSEARCH_HOSTS is empty"

COPY ./cfg/os_db_cfg.yml /usr/share/opensearch-dashboards/config/opensearch_dashboards.yml
COPY ./.tls/root-ca.pem /usr/share/opensearch-dashboards/config/root-ca.pem
COPY ./.tls/admin.pem /usr/share/opensearch-dashboards/config/admin.pem
COPY ./.tls/admin-key.pem /usr/share/opensearch-dashboards/config/admin-key.pem

RUN apt-get update && apt-get install -y gettext-base && rm -rf /var/lib/apt/lists/*

COPY ./cfg/os_db_cfg.yml /tmp/os_db_cfg.yml
RUN envsubst '$OS_EG_URL $OS_EG_PWD $OPENSEARCH_HOSTS' \
    < /tmp/os_db_cfg.yml \
    > /usr/share/opensearch-dashboards/config/opensearch_dashboards.yml && \
    rm /tmp/os_db_cfg.yml

# Default configuration
ENV DISABLE_SECURITY_DASHBOARDS_PLUGIN=false