ARG PG_MG_VER
FROM dpage/pgadmin4:${PG_MG_VER}

# Passwords baked into image
ARG PG_MG_EMAIL
ENV PGADMIN_DEFAULT_EMAIL=${PG_MG_EMAIL}
RUN test -n "${PG_MG_EMAIL}" && echo "PG_MG_EMAIL is `${PG_MG_EMAIL}`"

ARG PG_MG_PWD
ENV PGADMIN_DEFAULT_PASSWORD=${PG_MG_PWD}
RUN test -n "${PG_MG_PWD}" && echo "PG_MG_PWD is `${PG_MG_PWD}`"

ARG PG_PG_PWD
ENV PG_PG_PWD=${PG_PG_PWD}
RUN test -n "${PG_PG_PWD}" && echo "PG_PG_PWD is `${PG_PG_PWD}`"

ARG PG_FB_OWNER_PWD
ENV PG_FB_OWNER_PWD=${PG_FB_OWNER_PWD}
RUN test -n "${PG_FB_OWNER_PWD}" && echo "PG_FB_OWNER_PWD is `${PG_FB_OWNER_PWD}`"

ARG PG_FB_DDL_FW_PWD
ENV PG_FB_DDL_FW_PWD=${PG_FB_DDL_FW_PWD}
RUN test -n "${PG_FB_DDL_FW_PWD}" && echo "PG_FB_DDL_FW_PWD is `${PG_FB_DDL_FW_PWD}`"

ARG PG_FB_DML_API_PWD
ENV PG_FB_DML_API_PWD=${PG_FB_DML_API_PWD}
RUN test -n "${PG_FB_DML_API_PWD}" && echo "PG_FB_DML_API_PWD is `${PG_FB_DML_API_PWD}`"

ARG PG_KC_OWNER_PWD
ENV PG_KC_OWNER_PWD=${PG_KC_OWNER_PWD}
RUN test -n "${PG_KC_OWNER_PWD}" && echo "PG_KC_OWNER_PWD is `${PG_KC_OWNER_PWD}`"

ENV PGADMIN_SERVER_JSON_FILE=/var/lib/pgadmin/servers.json
ENV PGPASSFILE=/var/lib/pgadmin/.pgpass

COPY srv.json /var/lib/pgadmin/servers.json
COPY srv.sh /srv.sh

ENTRYPOINT ["/bin/sh", "/srv.sh"]