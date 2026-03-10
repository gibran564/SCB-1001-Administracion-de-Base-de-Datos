#!/usr/bin/env bash
set -euo pipefail

echo "== Cuentas anónimas =="
mysql -uroot -p -e "SELECT user, host FROM mysql.user WHERE user='';"

echo "== Acceso remoto root =="
mysql -uroot -p -e "SELECT user, host FROM mysql.user WHERE user='root';"

echo "== Seguridad de transporte =="
mysql -uroot -p -e "SHOW VARIABLES LIKE 'require_secure_transport';"

echo "== Plugin de validación de contraseña =="
mysql -uroot -p -e "SHOW VARIABLES LIKE 'validate_password%';"
