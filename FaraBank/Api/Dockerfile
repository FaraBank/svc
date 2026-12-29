ARG FAB_AP_VER
ARG FAB_IMAGES_SUFFIX
FROM ghcr.io/farabank/api-${FAB_IMAGES_SUFFIX}:${FAB_AP_VER}


ARG FAB_AUTH_REALM_URL
RUN test -n "${FAB_AUTH_REALM_URL}" && echo "FAB_AUTH_REALM_URL is `${FAB_AUTH_REALM_URL}`"

ARG FAB_FILES_PUB_URL
RUN test -n "${FAB_FILES_PUB_URL}" && echo "FAB_FILES_PUB_URL is `${FAB_FILES_PUB_URL}`"

ENV ASPNETCORE_ENVIRONMENT=DockerDevelopment
ENV CorsConfig__Origins__0=http://localhost:5173
ENV CorsConfig__Origins__1=http://localhost:8080
ENV CorsConfig__Origins__2=https://amn.farabank.app
ENV CorsConfig__Origins__3=https://kmp.farabank.app
ENV CorsConfig__Origins__4=https://fab-mac-kmp.behzadian.com
ENV CorsConfig__Origins__5=https://fab-mac-amn.behzadian.com
ENV CorsConfig__Origins__6=https://fab-win-kmp.behzadian.com
ENV CorsConfig__Origins__7=https://fab-win-amn.behzadian.com
ENV CorsConfig__Methods__0=*
ENV CorsConfig__Headers__0=*
ENV MigrationConfig__Enabled=true
ENV NHibernateExtendedConfig__MappingsExportFolder=
ENV NHibernateExtendedConfig__LogFormattedSql=true
ENV NHibernateExtendedConfig__LogSqlInConsole=true
ENV OAuth2Config__PrivateRealmUrl=http://kckc:8080/realms/fab
ENV OAuth2Config__HealthUrl=http://kckc:8080/health/ready
ENV OAuth2Config__PublicRealmUrl=${FAB_AUTH_REALM_URL}
ENV OAuth2Config__Issuers__0=${FAB_AUTH_REALM_URL}
ENV OpenSearchConfig__HealthUrl=https://oseg:9200/_cluster/health
ENV Serilog__WriteTo__1__Name=OpenSearch
ENV Serilog__WriteTo__1__Args__nodeUris=https://oseg:9200
ENV Serilog__WriteTo__1__Args__indexFormat=fab-api-logs-{0:yyyy.MM.dd}
ENV Serilog__WriteTo__1__Args__emitEventFailure=WriteToSelfLog
ENV Serilog__WriteTo__1__Args__autoRegisterTemplate=true
ENV Serilog__WriteTo__1__Args__connection="No1.OpenSearchCommons.OpenSearchClientCertificateHttpConnection, No1.OpenSearchCommons"
ENV StorageConfig__ServiceUrl=http://fab-sw-s3:8333
ENV StorageConfig__publicUrl=${FAB_FILES_PUB_URL}
ENV StorageConfig__DownloadUrlTimeout=00:05:00
ENV StorageConfig__AccessKey=FILE_S3_KEY
ENV StorageConfig__SecretKey=SECRET33

COPY ./.tls/root-ca.pem /usr/share/opensearch/config/root-ca.pem
COPY ./.tls/client.pem /usr/share/opensearch/config/client.pem
COPY ./.tls/client-key.pem /usr/share/opensearch/config/client-key.pem
COPY --from=shared --chmod=644 read-secret.sh /usr/local/lib/read-secret.sh
COPY secret-entry.sh /usr/local/bin/secret-entry.sh

USER root
RUN chown app:app /usr/share/opensearch/config/*.pem
RUN chmod 600 /usr/share/opensearch/config/*-key.pem
RUN chmod 644 /usr/share/opensearch/config/*.pem
RUN chmod 755 /usr/local/bin/secret-entry.sh
USER app

ENTRYPOINT ["/usr/local/bin/secret-entry.sh"]
CMD ["dotnet", "No1.FaraBank.Api.dll"]