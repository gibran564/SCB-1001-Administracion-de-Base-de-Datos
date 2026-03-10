#!/usr/bin/env bash
set -euo pipefail

DEST=${1:-./respaldos}
mkdir -p "$DEST"
mysqldump --single-transaction --routines --events -u root -p escolar_admin > "$DEST/escolar_admin.sql"
echo "Respaldo generado en $DEST/escolar_admin.sql"
