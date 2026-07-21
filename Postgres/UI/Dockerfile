ARG PG_MG_VER
FROM dpage/pgadmin4:${PG_MG_VER}

# Passwords baked into image
ARG PGADMIN_DEFAULT_EMAIL
ENV PGADMIN_DEFAULT_EMAIL=${PGADMIN_DEFAULT_EMAIL}
RUN test -n "${PGADMIN_DEFAULT_EMAIL}" && echo "PGADMIN_DEFAULT_EMAIL is empty"

ARG PGADMIN_DEFAULT_PWD
ENV PGADMIN_DEFAULT_PASSWORD=${PGADMIN_DEFAULT_PWD}
RUN test -n "${PGADMIN_DEFAULT_PWD}" && echo "PGADMIN_DEFAULT_PWD is empty"

ARG PG_PG_PWD
ENV PG_PG_PWD=${PG_PG_PWD}
RUN test -n "${PG_PG_PWD}" && echo "PG_PG_PWD is empty"

ARG PG_FB_OWNER_PWD
ENV PG_FB_OWNER_PWD=${PG_FB_OWNER_PWD}
RUN test -n "${PG_FB_OWNER_PWD}" && echo "PG_FB_OWNER_PWD is empty"

ARG PG_FB_DDL_FW_PWD
ENV PG_FB_DDL_FW_PWD=${PG_FB_DDL_FW_PWD}
RUN test -n "${PG_FB_DDL_FW_PWD}" && echo "PG_FB_DDL_FW_PWD is empty"

ARG PG_FB_DML_API_PWD
ENV PG_FB_DML_API_PWD=${PG_FB_DML_API_PWD}
RUN test -n "${PG_FB_DML_API_PWD}" && echo "PG_FB_DML_API_PWD is empty"

ARG PG_KC_OWNER_PWD
ENV PG_KC_OWNER_PWD=${PG_KC_OWNER_PWD}
RUN test -n "${PG_KC_OWNER_PWD}" && echo "PG_KC_OWNER_PWD is empty"

ENV PGADMIN_SERVER_JSON_FILE=/var/lib/pgadmin/servers.json
ENV PGPASS_FILE=/var/lib/pgadmin/.pgpass

COPY srv.json /var/lib/pgadmin/servers.json
COPY srv.sh /srv.sh

ENTRYPOINT ["/bin/sh", "/srv.sh"]