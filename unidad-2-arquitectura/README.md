# Unidad 2 — Arquitectura e instalación del SGBD

[![Estado](https://img.shields.io/badge/Estado-En%20curso-f0ad4e?style=flat-square)](.)
[![MySQL](https://img.shields.io/badge/MySQL-8.x-4479A1?style=flat-square&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Ubuntu](https://img.shields.io/badge/Ubuntu%20Server-22.04%20LTS-E95420?style=flat-square&logo=ubuntu&logoColor=white)](https://ubuntu.com/)

---

## Objetivo de la unidad

Comprender la arquitectura interna de MySQL (estructura de memoria, procesos e instancia) e instalar, configurar y gestionar el servicio en un entorno Linux, identificando los archivos y directorios clave del SGBD.

---

## Competencia a desarrollar

> _Instala y configura un gestor de base de datos en un servidor, identificando su arquitectura interna y los procedimientos de alta y baja del servicio._

---

## Subtemas

| # | Subtema |
|---|---------|
| 2.1 | Estructura de memoria y procesos de la instancia |
| 2.2 | Estructura física de la base de datos |
| 2.3 | Requerimientos para instalación |
| 2.4 | Instalación del SGBD en modo transaccional |
| 2.5 | Variables de ambiente y archivos importantes para instalación |
| 2.6 | Procedimiento general de instalación |
| 2.7 | Procedimiento para configuración de un SGBD |
| 2.8 | Comandos generales de alta y baja del SGBD |

---

## Contenido de esta carpeta

```
unidad-2-arquitectura/
│
├── README.md                          # Este archivo
│
├── practicas/
│   ├── practica-1-instalacion/
│   │   ├── reporte.md                 # Reporte documentado de la práctica
│   │   ├── scripts/
│   │   │   └── install-mysql.sh       # Script de instalación automatizada
│   │   └── evidencias/                # Capturas de pantalla del proceso
│   │
│   ├── practica-2-estructura-memoria/
│   │   ├── reporte.md
│   │   └── evidencias/
│   │
│   ├── practica-3-archivos-sgbd/
│   │   ├── reporte.md
│   │   └── evidencias/
│   │
│   └── practica-4-comandos-alta-baja/
│       ├── reporte.md
│       ├── scripts/
│       │   └── start-stop.sh
│       └── evidencias/
│
├── mini-proyecto/
│   ├── reporte-instalacion-organizacion.md
│   ├── scripts/
│   │   ├── install-mysql.sh
│   │   └── my-cnf-config.ini
│   └── evidencias/
│
└── rubricas/
    └── rubrica-u2.md
```

---

## Prácticas

### Práctica 1 — Instalación de MySQL en Ubuntu Server
**Subtemas relacionados:** 2.3, 2.4, 2.6

Instalación de MySQL 8.x desde el repositorio oficial APT, aplicación de hardening con `mysql_secure_installation` y verificación del servicio.

**Entregables:** `reporte.md` + `scripts/install-mysql.sh` + evidencias

**Estado:** [ ] Pendiente / [ ] En progreso / [ ] Entregada

---

### Práctica 2 — Estructura de memoria de la instancia MySQL
**Subtemas relacionados:** 2.1

Identificación y análisis de los componentes de memoria de MySQL: InnoDB Buffer Pool, Log Buffer, Query Cache (MySQL 5.7) y los procesos principales del servidor (`mysqld`).

**Actividades:**
- Revisar la documentación oficial de arquitectura InnoDB
- Ejecutar `SHOW ENGINE INNODB STATUS\G` y analizar la sección de memoria
- Diagramar los componentes y su interacción

**Entregables:** `reporte.md` con diagrama de arquitectura + evidencias

**Estado:** [ ] Pendiente / [ ] En progreso / [ ] Entregada

---

### Práctica 3 — Estructura física y archivos del SGBD
**Subtemas relacionados:** 2.2, 2.5

Identificación y análisis de los archivos físicos que componen una instancia MySQL.

**Archivos a identificar:**

| Archivo / Directorio | Ruta por defecto | Descripción |
|----------------------|-----------------|-------------|
| Configuración | `/etc/mysql/mysql.conf.d/mysqld.cnf` | Parámetros del servidor |
| Datos | `/var/lib/mysql/` | Archivos `.ibd` de tablas InnoDB |
| Log de errores | `/var/log/mysql/error.log` | Errores e información del servidor |
| Binary logs | `/var/lib/mysql/binlog.*` | Registro de cambios para replicación y recovery |
| Undo logs | `/var/lib/mysql/#innodb_undo*` | Control de transacciones |
| Socket | `/var/run/mysqld/mysqld.sock` | Comunicación local cliente-servidor |

**Entregables:** `reporte.md` con tabla de archivos identificados + evidencias

**Estado:** [ ] Pendiente / [ ] En progreso / [ ] Entregada

---

### Práctica 4 — Configuración y comandos de alta y baja
**Subtemas relacionados:** 2.7, 2.8

Edición del archivo `my.cnf`/`mysqld.cnf` y documentación de los comandos de gestión del servicio.

**Parámetros a configurar:**

```ini
[mysqld]
# Directorio de datos
datadir         = /var/lib/mysql

# Puerto de escucha
port            = 3306

# Tamaño del InnoDB Buffer Pool (ajustar según RAM disponible)
innodb_buffer_pool_size = 128M

# Log de errores
log_error       = /var/log/mysql/error.log

# Binary log (necesario para replicación y PITR — Unidad 5)
log_bin         = /var/lib/mysql/binlog
binlog_format   = ROW
expire_logs_days = 7

# Zona horaria
default_time_zone = '-06:00'
```

**Comandos de gestión a documentar:**

```bash
sudo systemctl start   mysql   # Inicio del servicio
sudo systemctl stop    mysql   # Parada controlada
sudo systemctl restart mysql   # Reinicio
sudo systemctl reload  mysql   # Recarga de configuración sin reiniciar
sudo systemctl status  mysql   # Estado actual
sudo systemctl enable  mysql   # Habilitar inicio automático
sudo systemctl disable mysql   # Deshabilitar inicio automático
```

**Entregables:** `reporte.md` + `scripts/start-stop.sh` + evidencias de start/stop

**Estado:** [ ] Pendiente / [ ] En progreso / [ ] Entregada

---

## Mini-proyecto U2

**Nombre:** Servidor MySQL de la organización simulada

**Descripción:** Instalar y configurar un servidor MySQL completamente funcional para la organización del proyecto integrador, documentando cada decisión de configuración y entregando un script de instalación reproducible que pueda ejecutarse en cualquier instancia limpia de Ubuntu Server 22.04 LTS.

**Entregables:**

| Archivo | Descripción |
|---------|-------------|
| `reporte-instalacion-organizacion.md` | Documentación completa del servidor: decisiones de configuración, parámetros elegidos y justificación de cada uno |
| `scripts/install-mysql.sh` | Script reproducible de instalación desde cero |
| `scripts/my-cnf-config.ini` | Archivo de configuración del servidor con comentarios explicativos |
| `evidencias/` | Capturas de pantalla del servidor funcionando |

**Estado:** [ ] Pendiente / [ ] En progreso / [ ] Entregado

---

## Conceptos clave de la unidad

**Arquitectura de memoria MySQL (InnoDB):**

```
┌─────────────────────────────────────────────┐
│              MySQL Instance                  │
│                                             │
│  ┌─────────────────────────────────────┐    │
│  │         InnoDB Buffer Pool          │    │  ← Caché de páginas de datos e índices
│  └─────────────────────────────────────┘    │
│  ┌───────────────┐  ┌──────────────────┐    │
│  │   Log Buffer  │  │  Connection Pool │    │  ← Buffer de redo logs / conexiones
│  └───────────────┘  └──────────────────┘    │
│                                             │
│  Proceso: mysqld                            │
└─────────────────────────────────────────────┘
           ↓ Escribe a disco
┌─────────────────────────────────────────────┐
│           Estructura Física                  │
│                                             │
│  /var/lib/mysql/                            │
│    ├── nombre_bd/                           │
│    │     └── tabla.ibd  ← datos + índices  │
│    ├── binlog.000001    ← binary logs       │
│    └── #innodb_undo*   ← undo logs         │
└─────────────────────────────────────────────┘
```

---

## Recursos de apoyo

- MySQL 8.x — InnoDB Architecture: [https://dev.mysql.com/doc/refman/8.0/en/innodb-architecture.html](https://dev.mysql.com/doc/refman/8.0/en/innodb-architecture.html)
- MySQL 8.x — Server System Variables: [https://dev.mysql.com/doc/refman/8.0/en/server-system-variables.html](https://dev.mysql.com/doc/refman/8.0/en/server-system-variables.html)
- Ubuntu — Managing services with systemctl: [https://ubuntu.com/server/docs/service-management](https://ubuntu.com/server/docs/service-management)

---

[← Volver al README principal](../README.md)