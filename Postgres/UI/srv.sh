#!/bin/sh
# Create pgpass file in pgAdmin's storage directory
mkdir -p /var/lib/pgadmin
echo "pgdb:5432:*:pg:${PG_DATABASE_PASSWORD}" >> /var/lib/pgadmin/.pgpass
echo "pgdb:5432:*:fb_owner:${PG_FB_OWNER_PASSWORD}" >> /var/lib/pgadmin/.pgpass
echo "pgdb:5432:*:fb_ddl_fw:${PG_FB_DDL_FW_PASSWORD}" >> /var/lib/pgadmin/.pgpass
echo "pgdb:5432:*:fb_dml_api:${PG_FB_DML_API_PASSWORD}" >> /var/lib/pgadmin/.pgpass
echo "pgdb:5432:*:kc_owner:${PG_KC_OWNER_PASSWORD}" >> /var/lib/pgadmin/.pgpass
chmod 600 /var/lib/pgadmin/.pgpass


/entrypoint.sh