#!/bin/sh
# Create pgpass file in pgAdmin's storage directory
mkdir -p /var/lib/pgadmin
echo "pgdb:5432:*:pg:${POSTGRES_DATABASE_PASSWORD}" >> /var/lib/pgadmin/.pgpass
echo "pgdb:5432:*:fb_owner:${POSTGRES_FB_OWNER_PASSWORD}" >> /var/lib/pgadmin/.pgpass
echo "pgdb:5432:*:fb_ddl_fw:${POSTGRES_FB_DDL_FW_PASSWORD}" >> /var/lib/pgadmin/.pgpass
echo "pgdb:5432:*:fb_dml_api:${POSTGRES_FB_DML_API_PASSWORD}" >> /var/lib/pgadmin/.pgpass
echo "pgdb:5432:*:kc_owner:${POSTGRES_KC_OWNER_PASSWORD}" >> /var/lib/pgadmin/.pgpass
chmod 600 /var/lib/pgadmin/.pgpass

# Process servers.json
python3 << 'EOF'
import os
with open('/tmp/servers.template.json', 'r') as f:
    data = f.read()
data = data.replace('${POSTGRES_DATABASE_PASSWORD}', os.environ['POSTGRES_DATABASE_PASSWORD'])
with open('/var/lib/pgadmin/servers.json', 'w') as f:
    f.write(data)
print("servers.json created successfully")
EOF

/entrypoint.sh