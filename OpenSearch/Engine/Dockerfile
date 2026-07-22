ARG OS_EG_VER
FROM opensearchproject/opensearch:${OS_EG_VER}

# Configuration
COPY ./cfg/os_eg_cfg.yml /usr/share/opensearch/config/opensearch.yml
COPY ./cfg/os_eg_users.yml /usr/share/opensearch/config/opensearch-security/internal_users.yml
COPY ./cfg/os_eg_roles.yml /usr/share/opensearch/config/opensearch-security/roles.yml
COPY ./cfg/os_eg_roers.yml /usr/share/opensearch/config/opensearch-security/roles_mapping.yml
COPY ./cfg/os_eg_auth_config.yml /usr/share/opensearch/config/opensearch-security/config.yml

# TLS certificates
COPY ./.tls/root-ca.pem /usr/share/opensearch/config/root-ca.pem
COPY ./.tls/admin.pem /usr/share/opensearch/config/admin.pem
COPY ./.tls/admin-key.pem /usr/share/opensearch/config/admin-key.pem
COPY ./.tls/node1.pem /usr/share/opensearch/config/node1.pem
COPY ./.tls/node1-key.pem /usr/share/opensearch/config/node1-key.pem

# Default configuration
ENV discovery.type=single-node
ENV bootstrap.memory_lock=true
ENV OPENSEARCH_JAVA_OPTS="-Xms512m -Xmx512m"
ENV DISABLE_INSTALL_DEMO_CONFIG=true
ENV DISABLE_SECURITY_PLUGIN=false

ARG OS_EG_PWD
ENV OPENSEARCH_INITIAL_ADMIN_PASSWORD=${OS_EG_PWD}
RUN test -n "${OPENSEARCH_INITIAL_ADMIN_PASSWORD}" && echo "OPENSEARCH_INITIAL_ADMIN_PASSWORD is empty"

COPY ./scripts/init-security.sh /usr/local/bin/init-security.sh
RUN ls -l /usr/local/bin/init-security.sh && chmod +x /usr/local/bin/init-security.sh

ENTRYPOINT ["/usr/local/bin/init-security.sh"]