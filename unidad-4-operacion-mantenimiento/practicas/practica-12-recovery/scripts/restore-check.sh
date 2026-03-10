#!/usr/bin/env bash
set -euo pipefail

DB_NAME=${1:-restauracion_u4}
DUMP_FILE=${2:-backup.sql}

mysql -uroot -p -e "CREATE DATABASE IF NOT EXISTS ${DB_NAME};"
mysql -uroot -p "${DB_NAME}" < "${DUMP_FILE}"
mysql -uroot -p -e "SHOW TABLES FROM ${DB_NAME};"

echo "Restauración finalizada para ${DB_NAME} usando ${DUMP_FILE}"
