#!/usr/bin/env bash
set -e

: "${DB_HOST:=pg-odoo}"
: "${DB_PORT:=5432}"
: "${DB_USER:=odoo}"
: "${DB_PASSWORD:=odoo}"
: "${ADDONS_PATH:=/mnt/extra-addons}"

if [ -n "$DB_HOST" ]; then
  echo "Using DB from ENV: $DB_HOST"
  exec odoo \
    --db_host="${DB_HOST}" \
    --db_port="${DB_PORT}" \
    --db_user="${DB_USER}" \
    --db_password="${DB_PASSWORD}" \
    --addons-path="${ADDONS_PATH}" \
    "$@"
else
  exec "$@"
fi
