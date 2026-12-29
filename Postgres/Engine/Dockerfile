ARG PG_EG_VER
FROM postgres:${PG_EG_VER}

ARG PG_PG_USR
ENV POSTGRES_USER=${PG_PG_USR}
RUN test -n "${POSTGRES_USER}"

ARG PG_PG_DB
ENV POSTGRES_DB=${PG_PG_DB}
RUN test -n "${POSTGRES_DB}"

COPY --from=shared --chmod=644 read-secret.sh /usr/local/lib/read-secret.sh
COPY pg.sh /docker-entrypoint-initdb.d/01-init.sh
RUN chmod 755 /docker-entrypoint-initdb.d/01-init.sh
