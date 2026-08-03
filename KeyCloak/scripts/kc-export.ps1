$KC_CONTAINER = Read-Host "Enter Keycloak container name"

docker exec $KC_CONTAINER /opt/keycloak/bin/kc.sh export --dir /tmp/export --realm fb --users realm_file
docker cp "${KC_CONTAINER}:/tmp/export/fb-realm.json" /Workspace/FaraBank/Services/KeyCloak/import/fb-realm.json