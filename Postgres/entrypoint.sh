#!/bin/bash
set -e

# Start the original PostgreSQL entrypoint
docker-entrypoint.sh postgres &

# Wait until PostgreSQL is ready
until pg_isready -U "$POSTGRES_USER"; do
    sleep 2
done

echo "Running Flyway migrations..."

flyway \
    -url=jdbc:postgresql://localhost:5432/$POSTGRES_DB \
    -user=$POSTGRES_USER \
    -password=$POSTGRES_PASSWORD \
    -locations=filesystem:/migrations \
    migrate

wait