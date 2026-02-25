#!/usr/bin/env bash
# =============================================================================
# install-mysql.sh
# Instalación automatizada de MySQL 8.x en Ubuntu Server 22.04 LTS
#
# Asignatura : Administración de Base de Datos — SCB-1001
# Unidad     : 2 — Arquitectura e instalación del SGBD
# Práctica   : 1 — Instalación de MySQL
#
# Uso        : sudo bash install-mysql.sh
# =============================================================================

set -euo pipefail   # salir si hay error, variable no definida o fallo en pipe

# -----------------------------------------------------------------------------
# COLORES PARA SALIDA EN TERMINAL
# -----------------------------------------------------------------------------
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'  # sin color

# -----------------------------------------------------------------------------
# FUNCIONES DE LOG
# -----------------------------------------------------------------------------
log_info()    { echo -e "${CYAN}[INFO]${NC}  $1"; }
log_ok()      { echo -e "${GREEN}[OK]${NC}    $1"; }
log_warn()    { echo -e "${YELLOW}[WARN]${NC}  $1"; }
log_error()   { echo -e "${RED}[ERROR]${NC} $1" >&2; }

# -----------------------------------------------------------------------------
# VERIFICACIONES PREVIAS
# -----------------------------------------------------------------------------
verificar_root() {
    if [[ "$EUID" -ne 0 ]]; then
        log_error "Este script debe ejecutarse como root o con sudo."
        exit 1
    fi
    log_ok "Ejecutando con privilegios de superusuario."
}

verificar_ubuntu() {
    if ! grep -qi "ubuntu" /etc/os-release 2>/dev/null; then
        log_warn "Este script fue diseñado para Ubuntu. Continuar bajo su propio riesgo."
    else
        local version
        version=$(grep "VERSION_ID" /etc/os-release | cut -d'"' -f2)
        log_info "Sistema operativo detectado: Ubuntu $version"
    fi
}

verificar_mysql_existente() {
    if command -v mysql &>/dev/null; then
        local version_actual
        version_actual=$(mysql --version 2>/dev/null | awk '{print $3}')
        log_warn "MySQL ya está instalado (versión: $version_actual)."
        log_warn "Abortando para evitar sobreescribir una instalación existente."
        exit 0
    fi
}

verificar_conexion() {
    log_info "Verificando conectividad a Internet..."
    if ! ping -c1 -W3 8.8.8.8 &>/dev/null; then
        log_error "Sin acceso a Internet. Se requiere conexión para descargar paquetes."
        exit 1
    fi
    log_ok "Conexión a Internet disponible."
}

# -----------------------------------------------------------------------------
# INSTALACIÓN
# -----------------------------------------------------------------------------
actualizar_sistema() {
    log_info "Actualizando índices de paquetes APT..."
    apt-get update -qq
    log_ok "Índices actualizados."
}

instalar_mysql() {
    log_info "Instalando mysql-server..."

    # Preconfigurar debconf para instalación no interactiva
    export DEBIAN_FRONTEND=noninteractive

    apt-get install -y mysql-server
    log_ok "MySQL instalado correctamente."
}

# -----------------------------------------------------------------------------
# CONFIGURACIÓN DEL SERVICIO
# -----------------------------------------------------------------------------
configurar_servicio() {
    log_info "Habilitando e iniciando el servicio MySQL..."

    systemctl enable mysql
    systemctl start mysql

    # Esperar hasta 10 segundos a que el servicio esté activo
    local intentos=0
    until systemctl is-active --quiet mysql || [[ $intentos -ge 10 ]]; do
        sleep 1
        ((intentos++))
    done

    if systemctl is-active --quiet mysql; then
        log_ok "Servicio MySQL activo y habilitado en el inicio del sistema."
    else
        log_error "El servicio MySQL no pudo iniciar. Revisa: sudo journalctl -xe"
        exit 1
    fi
}

# -----------------------------------------------------------------------------
# HARDENING BÁSICO (no interactivo)
# Nota: para opciones avanzadas usar mysql_secure_installation de forma manual
# -----------------------------------------------------------------------------
hardening_basico() {
    log_info "Aplicando configuración de seguridad básica..."

    # Eliminar usuarios anónimos
    mysql -u root <<-EOF
        -- Eliminar usuarios anónimos
        DELETE FROM mysql.user WHERE User = '';

        -- Deshabilitar login remoto del usuario root
        DELETE FROM mysql.user
        WHERE User = 'root' AND Host NOT IN ('localhost', '127.0.0.1', '::1');

        -- Eliminar base de datos de prueba
        DROP DATABASE IF EXISTS test;
        DELETE FROM mysql.db WHERE Db = 'test' OR Db = 'test\\_%';

        -- Aplicar cambios de privilegios
        FLUSH PRIVILEGES;
EOF

    log_ok "Hardening básico aplicado."
    log_warn "Se recomienda ejecutar 'sudo mysql_secure_installation' manualmente"
    log_warn "para configurar la contraseña de root y opciones avanzadas de seguridad."
}

# -----------------------------------------------------------------------------
# VERIFICACIÓN FINAL
# -----------------------------------------------------------------------------
verificar_instalacion() {
    log_info "Verificando instalación..."

    local version
    version=$(mysql --version 2>/dev/null | awk '{print $3}' | tr -d ',')

    echo ""
    echo -e "${GREEN}============================================${NC}"
    echo -e "${GREEN}  MySQL instalado correctamente${NC}"
    echo -e "${GREEN}============================================${NC}"
    echo ""
    echo -e "  Versión          : ${CYAN}${version}${NC}"
    echo -e "  Estado servicio  : ${CYAN}$(systemctl is-active mysql)${NC}"
    echo -e "  Inicio automático: ${CYAN}$(systemctl is-enabled mysql)${NC}"
    echo ""
    echo -e "  Archivos clave:"
    echo -e "    Configuración  : ${CYAN}/etc/mysql/mysql.conf.d/mysqld.cnf${NC}"
    echo -e "    Datos          : ${CYAN}/var/lib/mysql/${NC}"
    echo -e "    Log de errores : ${CYAN}/var/log/mysql/error.log${NC}"
    echo ""
    echo -e "  Acceso al cliente:"
    echo -e "    ${CYAN}sudo mysql -u root${NC}"
    echo ""
    echo -e "  Comandos de gestión:"
    echo -e "    ${CYAN}sudo systemctl start|stop|restart|status mysql${NC}"
    echo -e "${GREEN}============================================${NC}"
    echo ""
}

# -----------------------------------------------------------------------------
# PUNTO DE ENTRADA
# -----------------------------------------------------------------------------
main() {
    echo ""
    echo -e "${CYAN}============================================${NC}"
    echo -e "${CYAN}  SCB-1001 — Instalación de MySQL 8.x${NC}"
    echo -e "${CYAN}  Ubuntu Server 22.04 LTS${NC}"
    echo -e "${CYAN}============================================${NC}"
    echo ""

    verificar_root
    verificar_ubuntu
    verificar_mysql_existente
    verificar_conexion
    actualizar_sistema
    instalar_mysql
    configurar_servicio
    hardening_basico
    verificar_instalacion
}

main "$@"