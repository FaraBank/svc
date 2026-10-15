ARG FB_AP_VER
ARG FB_IMAGES_SUFFIX
FROM ghcr.io/farabank/api-${FB_IMAGES_SUFFIX}:${FB_AP_VER}


ARG PG_FB_DML_API_PWD
RUN test -n "${PG_FB_DML_API_PWD}" && echo "PG_FB_DML_API_PWD is `${PG_FB_DML_API_PWD}`"

ARG KC_PUB_REALM_URL
RUN test -n "${KC_PUB_REALM_URL}" && echo "KC_PUB_REALM_URL is `${KC_PUB_REALM_URL}`"

ARG FB_FILES_PUB_URL
RUN test -n "${FB_FILES_PUB_URL}" && echo "FB_FILES_PUB_URL is `${FB_FILES_PUB_URL}`"

ENV ASPNETCORE_ENVIRONMENT=DockerDevelopment
ENV CorsConfig__Origins__0=http://localhost:5173
ENV CorsConfig__Origins__1=http://localhost:8080
ENV CorsConfig__Origins__2=https://winad.farabank.app
ENV CorsConfig__Origins__3=https://macad.farabank.app
ENV CorsConfig__Origins__4=https://winkmp.farabank.app
ENV CorsConfig__Origins__5=https://mackmp.farabank.app
ENV CorsConfig__Methods__0=*
ENV CorsConfig__Headers__0=*
ENV NHibernateExtendedConfig__ConnectionString=Server=pgdb;Port=5432;Database=fb;uid=fb_dml_api;pwd=${PG_FB_DML_API_PWD}
ENV NHibernateExtendedConfig__MappingsExportFolder=
ENV NHibernateExtendedConfig__LogFormattedSql=true
ENV NHibernateExtendedConfig__LogSqlInConsole=true
ENV OAuth2Config__PrivateRealmUrl=http://kckc:8080/realms/fb
ENV OAuth2Config__HealthUrl=http://kckc:8080/health/ready
ENV OAuth2Config__PublicRealmUrl=${KC_PUB_REALM_URL}
ENV OAuth2Config__Issuers__0=${KC_PUB_REALM_URL}
ENV OpenSearchConfig__HealthUrl=https://oseg:9200/_cluster/health
ENV Serilog__WriteTo__1__Name=OpenSearch
ENV Serilog__WriteTo__1__Args__nodeUris=https://oseg:9200
ENV Serilog__WriteTo__1__Args__indexFormat=fb-api-logs-{0:yyyy.MM.dd}
ENV Serilog__WriteTo__1__Args__emitEventFailure=WriteToSelfLog
ENV Serilog__WriteTo__1__Args__autoRegisterTemplate=true
ENV Serilog__WriteTo__1__Args__connection="No1.OpenSearchCommons.OpenSearchClientCertificateHttpConnection, No1.OpenSearchCommons"
ENV StorageConfig__ServiceUrl=http://fb-sw-s3:8333
ENV StorageConfig__publicUrl=${FB_FILES_PUB_URL}
ENV StorageConfig__DownloadUrlTimeout=00:05:00
ENV StorageConfig__AccessKey=FILE_S3_KEY
ENV StorageConfig__SecretKey=SECRET33

COPY ./.tls/root-ca.pem /usr/share/opensearch/config/root-ca.pem
COPY ./.tls/client.pem /usr/share/opensearch/config/client.pem
COPY ./.tls/client-key.pem /usr/share/opensearch/config/client-key.pem

USER root
RUN chown app:app /usr/share/opensearch/config/*.pem
RUN chmod 600 /usr/share/opensearch/config/*-key.pem
RUN chmod 644 /usr/share/opensearch/config/*.pem
USER app