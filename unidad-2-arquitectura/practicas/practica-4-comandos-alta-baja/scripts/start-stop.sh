#!/usr/bin/env bash
set -euo pipefail

SERVICE=mysql

action="${1:-status}"

case "$action" in
  start|stop|restart|reload|status|enable|disable)
    sudo systemctl "$action" "$SERVICE"
    ;;
  cycle)
    sudo systemctl stop "$SERVICE"
    sudo systemctl start "$SERVICE"
    sudo systemctl status "$SERVICE" --no-pager
    ;;
  *)
    echo "Uso: $0 {start|stop|restart|reload|status|enable|disable|cycle}"
    exit 1
    ;;
esac
