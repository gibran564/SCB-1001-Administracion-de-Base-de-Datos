#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update
sudo apt-get install -y mysql-server
sudo systemctl enable mysql
sudo systemctl start mysql
sudo systemctl status mysql --no-pager

echo "Instalación base completada. Ejecuta manualmente: sudo mysql_secure_installation"
