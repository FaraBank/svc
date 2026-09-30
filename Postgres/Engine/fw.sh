#!/bin/bash
set -e

echo "Running Flyway migrations..."

flyway \
    -X \
    -url="jdbc:postgresql://localhost:5432/fb" \
    -user="fb_ddl_fw" \
    -password="${PG_FB_DDL_FW_PWD}" \
    -locations="filesystem:/migrations" \
    migrate

echo "Flyway completed."
