#!/usr/bin/env bash
set -euo pipefail

SLOW_LOG=${1:-/var/log/mysql/mysql-slow.log}
TOP=${2:-10}

if [[ ! -f "$SLOW_LOG" ]]; then
  echo "No se encontró el archivo: $SLOW_LOG"
  exit 1
fi

echo "Top ${TOP} entradas por Query_time en $SLOW_LOG"
awk '/# Query_time:/{qt=$3; getline; print qt"\t"$0}' "$SLOW_LOG" | sort -rn | head -n "$TOP"
