#!/bin/bash
set -e

echo "Waiting for PostgreSQL..."

until pg_isready -h localhost -p 5432 -U fb_ddl_fw -d fb; do
    sleep 2
done

echo "Running Flyway migrations..."

flyway \
    -X \
    -url="jdbc:postgresql://localhost:5432/fb" \
    -user="fb_ddl_fw" \
    -password="${PG_FB_DDL_FW_PWD}" \
    -locations="filesystem:/migrations" \
    migrate

echo "Flyway completed."