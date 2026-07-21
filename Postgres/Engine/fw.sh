#!/bin/bash
set -e

echo "Waiting for PostgreSQL..."

until pg_isready -U fb_ddl_fw -d fb; do
    sleep 2
done

echo "Running Flyway migrations..."

flyway \
    -X \
    -url="jdbc:postgresql://localhost/fb?socketFactory=org.postgresql.core.PGStream&socketFactoryArg=/var/run/postgresql" \
    -user="fb_ddl_fw" \
    -password="${PG_FB_DDL_FW_PWD}" \
    -locations="filesystem:/migrations" \
    migrate

echo "Flyway completed."