ARG PG_FW_VER
ARG PG_EG_VER
FROM flyway/flyway:${PG_FW_VER} AS flyway-source
FROM eclipse-temurin:21-jre AS jre-source
FROM postgres:${PG_EG_VER}

ARG PG_FW_VER
RUN test -n "${PG_FW_VER}" && echo "PG_FW_VER is `${PG_FW_VER}`"

ARG PG_PG_USR
ENV POSTGRES_USER=${PG_PG_USR}
RUN test -n "${POSTGRES_USER}" && echo "POSTGRES_USER is `${PG_PG_USR}`"

ARG PG_PG_PWD
ENV POSTGRES_PASSWORD=${PG_PG_PWD}
RUN test -n "${POSTGRES_PASSWORD}" && echo "POSTGRES_PASSWORD is `${PG_PG_PWD}`"

ARG PG_PG_DB
ENV POSTGRES_DB=${PG_PG_DB}
RUN test -n "${POSTGRES_DB}" && echo "POSTGRES_DB is `${PG_PG_DB}`"

ARG PG_FB_OWNER_PWD
ENV POSTGRES_FB_OWNER_PWD=${PG_FB_OWNER_PWD}
RUN test -n "${POSTGRES_FB_OWNER_PWD}" && echo "POSTGRES_FB_OWNER_PWD is `${PG_FB_OWNER_PWD}`"

ARG PG_FB_DDL_FW_PWD
ENV POSTGRES_FB_DDL_FW_PWD=${PG_FB_DDL_FW_PWD}
RUN test -n "${POSTGRES_FB_DDL_FW_PWD}" && echo "POSTGRES_FB_DDL_FW_PWD is `${PG_FB_DDL_FW_PWD}`"

ARG PG_FB_DML_API_PWD
ENV POSTGRES_FB_DML_API_PWD=${PG_FB_DML_API_PWD}
RUN test -n "${POSTGRES_FB_DML_API_PWD}" && echo "POSTGRES_FB_DML_API_PWD is `${PG_FB_DML_API_PWD}`"

ARG PG_KC_OWNER_PWD
ENV POSTGRES_KC_OWNER_PWD=${PG_KC_OWNER_PWD}
RUN test -n "${POSTGRES_KC_OWNER_PWD}" && echo "POSTGRES_KC_OWNER_PWD is `${PG_KC_OWNER_PWD}`"

# Copy JRE from eclipse-temurin
ENV JAVA_HOME=/opt/java/openjdk
COPY --from=jre-source $JAVA_HOME $JAVA_HOME
ENV PATH="${JAVA_HOME}/bin:${PATH}"

# Install gettext-base for envsubst
RUN apt-get update && apt-get install -y gettext-base && rm -rf /var/lib/apt/lists/*

# Copy Flyway from official image instead of downloading tarball
COPY --from=flyway-source /flyway /opt/flyway-${PG_FW_VER}

# Create symlink
RUN ln -sf /opt/flyway-${PG_FW_VER}/flyway /usr/local/bin/flyway

# Fix permissions
RUN chmod 755 /opt/flyway-${PG_FW_VER}/flyway

# Verify installation
RUN java -version
RUN /usr/local/bin/flyway -v

# Migrations
COPY migrations/ /migrations
RUN echo "Migration files:" && find /migrations -type f -print

# Initialization
COPY pg.sh /tmp/pg.sh
RUN envsubst '$PG_FB_OWNER_PWD $PG_FB_DDL_FW_PWD $PG_FB_DML_API_PWD $PG_KC_OWNER_PWD' \
    < /tmp/pg.sh \
    > /docker-entrypoint-initdb.d/01-init.sh && \
    chmod 755 /docker-entrypoint-initdb.d/01-init.sh && \
    rm /tmp/pg.sh

# Flyway startup script (NOT initdb script)
COPY fw.sh /tmp/fw.sh
RUN envsubst '$PG_FB_DDL_FW_PWD' \
    < /tmp/fw.sh \
    > /usr/local/bin/fw.sh && \
    chmod 755 /usr/local/bin/fw.sh && \
    rm /tmp/fw.sh

# Custom entrypoint
COPY ep.sh /usr/local/bin/ep.sh
RUN chmod 755 /usr/local/bin/ep.sh

ENTRYPOINT ["/usr/local/bin/ep.sh"]
CMD ["postgres"]