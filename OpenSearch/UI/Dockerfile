ARG OS_UI_VER
FROM opensearchproject/opensearch-dashboards:${OS_UI_VER}

USER root

ARG OS_EG_URL
ENV OPENSEARCH_HOSTS=${OS_EG_URL}
RUN test -n "${OPENSEARCH_HOSTS}"

COPY ./cfg/opensearch_dashboards.yml /usr/share/opensearch-dashboards/config/opensearch_dashboards.yml
COPY ./.tls/root-ca.pem /usr/share/opensearch-dashboards/config/root-ca.pem
COPY ./.tls/admin.pem /usr/share/opensearch-dashboards/config/admin.pem
COPY ./.tls/admin-key.pem /usr/share/opensearch-dashboards/config/admin-key.pem
COPY --from=shared --chmod=644 read-secret.sh /usr/local/lib/read-secret.sh
COPY ./secret-entry.sh /usr/local/bin/opensearch-dashboards-secret-entry.sh
RUN chmod 755 /usr/local/bin/opensearch-dashboards-secret-entry.sh \
	&& chown -R opensearch-dashboards:opensearch-dashboards /usr/share/opensearch-dashboards/config

ENV DISABLE_SECURITY_DASHBOARDS_PLUGIN=false

USER opensearch-dashboards
ENTRYPOINT ["/usr/local/bin/opensearch-dashboards-secret-entry.sh"]
