# Administración de Base de Datos — SCB-1001

[![ITD](https://img.shields.io/badge/ITD-Ingeniería%20en%20Sistemas%20Computacionales-003087?style=flat-square&logo=academia&logoColor=white)](https://itdurango.edu.mx//)
[![Asignatura](https://img.shields.io/badge/Clave-SCB--1001-0078D4?style=flat-square)](.)
[![SATCA](https://img.shields.io/badge/SATCA-1--4--5-28a745?style=flat-square)](.)
[![MySQL](https://img.shields.io/badge/MySQL-8.x-4479A1?style=flat-square&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Java](https://img.shields.io/badge/Java-17-ED8B00?style=flat-square&logo=openjdk&logoColor=white)](https://www.java.com/)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.x-6DB33F?style=flat-square&logo=springboot&logoColor=white)](https://spring.io/projects/spring-boot)
[![Maven](https://img.shields.io/badge/Maven-3.x-C71A36?style=flat-square&logo=apachemaven&logoColor=white)](https://maven.apache.org/)
[![Semestre](https://img.shields.io/badge/Semestre-Febrero%20–%20Julio%202026-6f42c1?style=flat-square)](.)
[![Estado](https://img.shields.io/badge/Estado-En%20curso-f0ad4e?style=flat-square)](.)

---

## Índice

- [Descripción general](#descripción-general)
- [Objetivos del repositorio](#objetivos-del-repositorio)
- [Estructura del repositorio](#estructura-del-repositorio)
- [Tecnologías y herramientas](#tecnologías-y-herramientas)
- [Estrategia de proyectos](#estrategia-de-proyectos)
- [Cronograma del semestre](#cronograma-del-semestre)
- [Contenido por unidad](#contenido-por-unidad)
  - [Unidad 2 — Arquitectura e instalación del SGBD](#unidad-2--arquitectura-e-instalación-del-sgbd)
  - [Unidad 3 — Configuración y administración del espacio en disco](#unidad-3--configuración-y-administración-del-espacio-en-disco)
  - [Unidad 4 — Operación y mantenimiento](#unidad-4--operación-y-mantenimiento)
  - [Unidad 5 — Seguridad](#unidad-5--seguridad)
  - [Unidad 6 — Monitoreo y auditoría](#unidad-6--monitoreo-y-auditoría)
  - [Unidad 1 — Perspectiva de la administración de bases de datos ✓](#unidad-1--perspectiva-de-la-administración-de-bases-de-datos-)
- [Bibliografía y recursos](#bibliografía-y-recursos)

---

## Descripción general

Este repositorio corresponde a la asignatura **Administración de Base de Datos (SCB-1001)** del plan de estudios de **Ingeniería en Sistemas Computacionales** del Tecnológico Nacional de México (TecNM). La asignatura tiene una carga académica de 1 hora teórica y 4 horas prácticas semanales, con un total de **5 créditos SATCA**.

La materia aborda el ciclo completo de administración de un SGBD: instalación, configuración, gestión de espacio en disco, operación, seguridad, respaldo, recuperación y auditoría. Como SGBD principal se utiliza **MySQL 8.x** sobre Ubuntu Server.

A partir de la **Unidad 3** se incorpora **Java 17 con Spring Boot 3.x** usando **JDBC puro** (`JdbcTemplate` y `DriverManager`) como capa de aplicación. Esta elección es deliberada: al trabajar sin ORM, el alumno controla directamente cada sentencia SQL, cada transacción y cada conexión, lo que refuerza los conceptos de administración estudiados (usuarios, índices, replicación, pool de conexiones) y refleja cómo interactúan DBA y desarrollador en entornos reales de bajo nivel.

La competencia a desarrollar es:

> _Instala, configura y administra un gestor de base de datos para el manejo de la información de una organización, optimizando la infraestructura computacional existente._

---

## Objetivos del repositorio

- Mantener un registro ordenado de prácticas, scripts SQL y configuraciones por unidad.
- Desarrollar prácticas de conexión JDBC entre Java/Spring Boot y MySQL por bloque temático.
- Documentar el avance del proyecto integrador (BD + API REST con JDBC) de forma incremental.
- Registrar los mini-proyectos de cada unidad como evidencia de competencia adquirida.
- Incluir rúbricas de evaluación como referencia para autoevaluación y revisión docente.
- Servir como portafolio técnico de aprendizaje y referencia profesional futura.

---

## Estructura del repositorio

```
SCB-1001-Administracion-de-Base-de-Datos/
│
├── README.md
│
├── unidad-1-perspectiva/                          # [COMPLETADA]
│   ├── README.md
│   ├── actividades/
│   │   └── investigacion-abd.pdf                  # Evidencia única de la unidad
│   ├── mini-proyecto/
│   │   └── (integrado en la investigación)
│   └── rubricas/
│       └── rubrica-u1.md
│
├── unidad-2-arquitectura/
│   ├── README.md
│   ├── practicas/
│   │   ├── practica-1-instalacion/
│   │   │   ├── reporte.md
│   │   │   ├── scripts/
│   │   │   │   └── install-mysql.sh
│   │   │   └── evidencias/
│   │   ├── practica-2-estructura-memoria/
│   │   │   ├── reporte.md
│   │   │   └── evidencias/
│   │   ├── practica-3-archivos-sgbd/
│   │   └── practica-4-comandos-alta-baja/
│   │       └── scripts/
│   │           └── start-stop.sh
│   ├── mini-proyecto/
│   │   ├── reporte-instalacion-organizacion.md
│   │   ├── scripts/
│   │   │   ├── install-mysql.sh
│   │   │   └── my-cnf-config.ini
│   │   └── evidencias/
│   └── rubricas/
│       └── rubrica-u2.md
│
├── unidad-3-espacio-disco/
│   ├── README.md
│   ├── practicas/
│   │   ├── practica-5-tablespaces/
│   │   │   ├── reporte.md
│   │   │   └── scripts/
│   │   │       └── crear-tablespaces.sql
│   │   ├── practica-6-usuarios-roles/
│   │   │   ├── reporte.md
│   │   │   └── scripts/
│   │   │       └── usuarios-roles.sql
│   │   ├── practica-7-particionamiento/
│   │   │   ├── reporte.md
│   │   │   └── scripts/
│   │   │       └── particionamiento.sql
│   │   └── practica-8-jdbc-conexion/              # [JAVA — JDBC puro]
│   │       ├── reporte.md
│   │       ├── evidencias/
│   │       └── jdbc-conexion-demo/
│   │           ├── pom.xml
│   │           └── src/main/java/.../
│   │               ├── ConexionFactory.java
│   │               ├── UsuarioRepository.java
│   │               └── Main.java
│   ├── mini-proyecto/
│   │   ├── reporte-modelo-almacenamiento.md
│   │   └── scripts/
│   │       ├── esquema-almacenamiento.sql
│   │       └── roles-permisos.sql
│   └── rubricas/
│       └── rubrica-u3.md
│
├── unidad-4-operacion-mantenimiento/
│   ├── README.md
│   ├── practicas/
│   │   ├── practica-9-logs/
│   │   │   └── scripts/
│   │   │       └── analisis-logs.sh
│   │   ├── practica-10-modos-operacion/
│   │   ├── practica-11-indices/
│   │   │   └── scripts/
│   │   │       └── gestion-indices.sql
│   │   └── practica-12-jdbc-transacciones/        # [JAVA — JDBC puro]
│   │       ├── reporte.md
│   │       ├── evidencias/
│   │       └── jdbc-transacciones-demo/
│   │           ├── pom.xml
│   │           └── src/main/java/.../
│   │               ├── TransaccionService.java
│   │               ├── ProductoRepository.java
│   │               └── Main.java
│   ├── mini-proyecto/
│   │   ├── plan-mantenimiento.md
│   │   └── scripts/
│   │       ├── mantenimiento-indices.sql
│   │       └── analisis-logs.sh
│   └── rubricas/
│       └── rubrica-u4.md
│
├── unidad-5-seguridad/
│   ├── README.md
│   ├── practicas/
│   │   ├── practica-13-replicacion/
│   │   │   └── scripts/
│   │   │       └── replicacion-config.sql
│   │   ├── practica-14-respaldo/
│   │   │   └── scripts/
│   │   │       ├── backup-logico.sh
│   │   │       └── backup-fisico.sh
│   │   ├── practica-15-recuperacion/
│   │   └── practica-16-jdbc-multiconexion/        # [JAVA — JDBC puro]
│   │       ├── reporte.md
│   │       ├── evidencias/
│   │       └── jdbc-multiconexion-demo/
│   │           ├── pom.xml
│   │           └── src/main/java/.../
│   │               ├── ConexionPrimaria.java
│   │               ├── ConexionReplica.java
│   │               └── Main.java
│   ├── mini-proyecto/
│   │   ├── politica-respaldo-recuperacion.md
│   │   └── scripts/
│   │       ├── replicacion-config.sql
│   │       ├── backup-automatico.sh
│   │       └── recovery-procedure.md
│   └── rubricas/
│       └── rubrica-u5.md
│
├── unidad-6-monitoreo-auditoria/
│   ├── README.md
│   ├── practicas/
│   │   ├── practica-17-monitoreo/
│   │   │   └── scripts/
│   │   │       └── consultas-performance-schema.sql
│   │   ├── practica-18-auditoria/
│   │   │   └── scripts/
│   │   │       └── configurar-audit-log.sql
│   │   └── practica-19-jdbc-monitoreo/            # [JAVA — JDBC puro]
│   │       ├── reporte.md
│   │       ├── evidencias/
│   │       └── jdbc-monitoreo-demo/
│   │           ├── pom.xml
│   │           └── src/main/java/.../
│   │               ├── MonitoreoRepository.java
│   │               ├── HealthChecker.java
│   │               └── Main.java
│   ├── mini-proyecto/
│   │   ├── plan-monitoreo-auditoria.md
│   │   └── scripts/
│   │       └── politica-auditoria.sql
│   └── rubricas/
│       └── rubrica-u6.md
│
└── proyecto-integrador/
    ├── README.md
    ├── documentacion/
    │   ├── 01-analisis-organizacion.md
    │   ├── 02-disenio-bd.md
    │   ├── 03-arquitectura-sgbd.md
    │   ├── 04-modelo-seguridad.md
    │   ├── 05-plan-mantenimiento.md
    │   ├── 06-politica-respaldo.md
    │   ├── 07-plan-monitoreo.md
    │   └── manual-administracion.md
    ├── scripts-bd/
    │   ├── 01-instalacion.sh
    │   ├── 02-configuracion-inicial.sql
    │   ├── 03-esquema-almacenamiento.sql
    │   ├── 04-usuarios-roles.sql
    │   ├── 05-mantenimiento.sql
    │   ├── 06-replicacion.sql
    │   ├── 07-backup.sh
    │   ├── 08-auditoria.sql
    │   └── 09-monitoreo.sql
    ├── app-spring/
    │   ├── pom.xml
    │   └── src/
    │       ├── main/
    │       │   ├── java/com/organizacion/dbadmin/
    │       │   │   ├── DbAdminApplication.java
    │       │   │   ├── conexion/
    │       │   │   │   ├── ConexionFactory.java
    │       │   │   │   └── ConexionReplica.java
    │       │   │   ├── repository/
    │       │   │   │   └── ProductoRepository.java
    │       │   │   ├── service/
    │       │   │   │   └── ProductoService.java
    │       │   │   ├── controller/
    │       │   │   │   └── ProductoController.java
    │       │   │   └── monitoreo/
    │       │   │       └── MonitoreoRepository.java
    │       │   └── resources/
    │       │       ├── application.properties
    │       │       ├── application-dev.properties
    │       │       └── application-prod.properties
    │       └── test/
    │           └── java/com/organizacion/dbadmin/
    ├── evidencias/
    └── rubricas/
        └── rubrica-proyecto-integrador.md
```

---

## Tecnologías y herramientas

| Categoría | Herramienta | Versión | Uso en el curso |
|-----------|-------------|---------|-----------------|
| ![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white) | MySQL | 8.x | SGBD principal — prácticas, mini-proyectos e integrador |
| ![Java](https://img.shields.io/badge/OpenJDK-ED8B00?style=flat-square&logo=openjdk&logoColor=white) | Java (OpenJDK) | 17 LTS | Lenguaje base para la capa de aplicación |
| ![Spring Boot](https://img.shields.io/badge/Spring%20Boot-6DB33F?style=flat-square&logo=springboot&logoColor=white) | Spring Boot | 3.x | Framework base — sin ORM; se usa `JdbcTemplate` |
| ![JDBC](https://img.shields.io/badge/JDBC-ED8B00?style=flat-square&logo=openjdk&logoColor=white) | JDBC puro | — | Capa de acceso a datos: `PreparedStatement`, `ResultSet`, `Connection` |
| ![Maven](https://img.shields.io/badge/Apache%20Maven-C71A36?style=flat-square&logo=apachemaven&logoColor=white) | Maven | 3.x | Gestión de dependencias y construcción del proyecto Java |
| ![Linux](https://img.shields.io/badge/Ubuntu%20Server-E95420?style=flat-square&logo=ubuntu&logoColor=white) | Ubuntu Server | 22.04 LTS | Sistema operativo del servidor de base de datos |
| ![Bash](https://img.shields.io/badge/Bash-4EAA25?style=flat-square&logo=gnubash&logoColor=white) | Bash | 5.x | Scripts de instalación, respaldo y automatización |
| ![MySQL Workbench](https://img.shields.io/badge/MySQL%20Workbench-4479A1?style=flat-square&logo=mysql&logoColor=white) | MySQL Workbench | 8.x | Administración gráfica, modelado y monitoreo visual |
| ![VirtualBox](https://img.shields.io/badge/VirtualBox-183A61?style=flat-square&logo=virtualbox&logoColor=white) | VirtualBox | 7.x | Virtualización del entorno de servidores |
| ![Git](https://img.shields.io/badge/Git-F05032?style=flat-square&logo=git&logoColor=white) | Git | 2.x | Control de versiones |
| ![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white) | GitHub | — | Alojamiento del repositorio académico |
| ![Postman](https://img.shields.io/badge/Postman-FF6C37?style=flat-square&logo=postman&logoColor=white) | Postman | — | Prueba de endpoints REST del proyecto integrador |

### Dependencias Maven del proyecto Java

```xml
<!-- pom.xml — dependencias principales -->
<dependencies>

    <!-- Spring Boot Web — API REST -->
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-web</artifactId>
    </dependency>

    <!-- Spring JDBC — JdbcTemplate sin ORM -->
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-jdbc</artifactId>
    </dependency>

    <!-- MySQL Connector/J — driver JDBC oficial -->
    <dependency>
        <groupId>com.mysql</groupId>
        <artifactId>mysql-connector-j</artifactId>
        <scope>runtime</scope>
    </dependency>

    <!-- Spring Boot Actuator — health checks y métricas -->
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-actuator</artifactId>
    </dependency>

    <!-- Tests -->
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-test</artifactId>
        <scope>test</scope>
    </dependency>

</dependencies>
```

> Al usar `spring-boot-starter-jdbc` en lugar de `spring-boot-starter-data-jpa`, el proyecto **no incluye Hibernate ni ningún ORM**. Toda la interacción con MySQL se realiza mediante `JdbcTemplate`, `PreparedStatement` y `ResultSet`, manteniendo control total sobre el SQL ejecutado.

---

## Estrategia de proyectos

El curso adopta una **estrategia dual**: un mini-proyecto por unidad temática más un proyecto final integrador que combina la administración de MySQL con una API REST en Spring Boot usando JDBC puro.

### Por qué JDBC puro

Trabajar sin ORM en una materia de administración de bases de datos tiene una ventaja didáctica directa: cada línea de SQL que el alumno escribe en Java es exactamente la misma que el DBA analiza en los logs, optimiza con índices o audita en el Audit Log Plugin. No hay capa de abstracción que oculte el comportamiento real del SGBD, lo que hace que los conceptos de administración sean observables y verificables desde la aplicación.

### Integración Java + Spring Boot por unidad

| Unidad | Práctica Java/Spring | Concepto de administración que valida |
|--------|----------------------|---------------------------------------|
| U3 | Conexión JDBC con usuario restringido | Modelo de usuarios, roles y privilegios mínimos |
| U4 | Transacciones manuales + `PreparedStatement` con queries optimizados | Índices, rendimiento de consultas, control de transacciones |
| U5 | Dos `DataSource` JDBC: primario y réplica | Replicación Source-Replica desde la capa de aplicación |
| U6 | Consultas JDBC a `performance_schema` + health check de conexión | Monitoreo del SGBD desde la app |

### Mini-proyectos por unidad

| Unidad | Mini-proyecto | Entregable principal |
|--------|--------------|----------------------|
| U1 | Investigación ABD — rol del DBA, comparativa de SGBDs y tendencias | Documento de investigación (entregado) |
| U2 | Instalación y configuración completa de MySQL | Script de instalación + `my.cnf` documentado |
| U3 | Modelo de almacenamiento + primera conexión JDBC con usuario restringido | Scripts SQL + clase `ConexionFactory` funcional |
| U4 | Plan de mantenimiento + repositorio JDBC con transacciones y queries optimizados | Scripts SQL + `ProductoRepository` con `PreparedStatement` |
| U5 | Política de respaldo/recuperación + doble `DataSource` JDBC (primario/réplica) | Scripts backup/restore + `ConexionPrimaria` y `ConexionReplica` |
| U6 | Plan de monitoreo + consultas JDBC a `performance_schema` | Scripts de auditoría + `MonitoreoRepository` funcional |

### Proyecto integrador

Consolida la administración completa del SGBD con una **API REST en Spring Boot 3.x** que accede a MySQL exclusivamente mediante **JDBC puro** (`JdbcTemplate`). Ambas capas se desarrollan de forma incremental y se presentan juntas al final del semestre.

**Caso de uso:** Organización simulada a definir con el nuevo profesor (hospital, institución educativa o empresa comercial).

**Arquitectura del proyecto:**

```
[Cliente / Postman]
        ↓ HTTP REST
[Spring Boot 3 — API REST]
  ├── JdbcTemplate (sin ORM)
  │     ├── PreparedStatement  → escritura / lectura
  │     └── ResultSet          → mapeo manual a objetos Java
  ├── HikariCP (pool JDBC integrado en Spring Boot)
  ├── Spring Boot Actuator (health check + métricas JDBC)
  └── Perfiles: dev / prod
        ↓ JDBC (mysql-connector-j)
[MySQL 8.x — Ubuntu Server]
  ├── DataSource primario (escritura — usuario app_writer)
  └── DataSource réplica   (lectura  — usuario app_reader)
```

**Fases del proyecto:**

| Fase | Unidades | Aportación MySQL | Aportación Spring Boot + JDBC |
|------|----------|------------------|-------------------------------|
| 1 — Análisis | U1 | Selección del SGBD | Definición de la arquitectura de la app |
| 2 — Instalación | U2 | Servidor MySQL configurado | Proyecto Maven base con `starter-jdbc` |
| 3 — Recursos | U3 | Tablespaces, usuarios y roles | `ConexionFactory` con usuario de menor privilegio |
| 4 — Mantenimiento | U4 | Índices y rutinas de mantenimiento | Repositorios con `JdbcTemplate` + transacciones manuales |
| 5 — Disponibilidad | U5 | Replicación + política de respaldo | `DataSource` dual: primario (escritura) y réplica (lectura) |
| 6 — Supervisión | U6 | Auditoría + Performance Schema | Consultas JDBC a `performance_schema` + Actuator |
| Entrega final | Todas | Manual de administración completo | API REST documentada + colección Postman |

### Evaluación general

| Componente | Ponderación |
|------------|-------------|
| Mini-proyectos (6 unidades) | 30% |
| Prácticas y actividades | 30% |
| Proyecto integrador (BD + API JDBC) | 30% |
| Evaluaciones parciales y final | 10% |

> Las rúbricas de cada componente se encuentran en `rubricas/` dentro de la carpeta de cada unidad y en `proyecto-integrador/rubricas/`.

---

## Cronograma del semestre

> Periodo: **3 de febrero – 10 de julio de 2026**
> Semana Santa: **30 de marzo – 3 de abril de 2026** (sin actividades académicas)

| Semana | Fechas | Unidad | Tema / Práctica | Entrega |
|--------|--------|--------|-----------------|---------|
| 1 | 03 – 06 feb | U1 | Rol del DBA y análisis de SGBDs | Actividad 1: Perfil del DBA |
| 2 | 09 – 13 feb | U1 | Consideraciones para elegir un SGBD | Actividad 2: Comparativa de gestores |
| 3 | 16 – 20 feb | U1 | Nuevas tecnologías (NoSQL, Cloud, NewSQL) | **Investigación ABD entregada** — cierre de U1 |
| 4 | 23 – 27 feb | U2 | Estructura de memoria y procesos MySQL | Práctica 1: Análisis de arquitectura |
| 5 | 02 – 06 mar | U2 | Estructura física y requerimientos | Práctica 2: Identificación de archivos del SGBD |
| 6 | 09 – 13 mar | U2 | Instalación de MySQL en Ubuntu Server | Práctica 3: Instalación con `mysql_secure_installation` |
| 7 | 16 – 20 mar | U2 | Configuración y comandos de alta/baja | Práctica 4 + **Mini-proyecto U2** |
| — | 23 – 27 mar | — | **Evaluación parcial 1** | Examen U1 y U2 |
| — | 30 mar – 03 abr | — | **Semana Santa — Sin actividades** | — |
| 8 | 06 – 10 abr | U3 | Tablespaces en InnoDB | Práctica 5: `CREATE TABLESPACE` |
| 9 | 13 – 17 abr | U3 | Usuarios, roles y privilegios | Práctica 6: `CREATE USER` + `GRANT` |
| 10 | 20 – 24 abr | U3 | Particionamiento | Práctica 7: Particionamiento por rango y hash |
| 11 | 27 abr – 01 may | U3 | Primera conexión JDBC desde Java | Práctica 8: `ConexionFactory` + **Mini-proyecto U3** |
| 12 | 04 – 08 may | U4 | Logs + modos de operación | Práctica 9: Logs / Práctica 10: Recovery |
| 13 | 11 – 15 may | U4 | Índices + transacciones JDBC manuales | Práctica 11: Índices / Práctica 12: `commit/rollback` |
| — | 18 – 22 may | — | **Evaluación parcial 2** | Examen U3 y U4 + **Mini-proyecto U4** |
| 14 | 25 – 29 may | U5 | Replicación Source-Replica | Práctica 13: Configuración de replicación MySQL |
| 15 | 01 – 05 jun | U5 | Respaldo lógico y físico | Práctica 14: `mysqldump` + `xtrabackup` |
| 16 | 08 – 12 jun | U5 | Recovery (PITR) + JDBC dual DataSource | Práctica 15: PITR / Práctica 16: `ConexionPrimaria` + `ConexionReplica` |
| 17 | 15 – 19 jun | U5 → U6 | Migración + **Mini-proyecto U5** | Cierre U5 + inicio U6 |
| 18 | 22 – 26 jun | U6 | Monitoreo + Auditoría + JDBC a `performance_schema` | Práctica 17-19 + **Mini-proyecto U6** |
| 19 | 29 jun – 03 jul | PI | Integración y documentación final | Ensayo de presentación |
| — | 06 – 10 jul | — | **Evaluación final** | Presentación del **Proyecto Integrador** |

---

## Contenido por unidad

---

### Unidad 2 — Arquitectura e instalación del SGBD

**Objetivo:** Comprender la arquitectura interna de MySQL e instalar y configurar el gestor de forma funcional en un entorno Linux.

**Subtemas:** 2.1 Estructura de memoria y procesos · 2.2 Estructura física · 2.3 Requerimientos · 2.4 Instalación transaccional · 2.5 Variables de ambiente · 2.6 Procedimiento de instalación · 2.7 Configuración · 2.8 Comandos de alta y baja

**Prácticas:**

| # | Práctica | Descripción | Scripts |
|---|----------|-------------|---------|
| 1 | Análisis de arquitectura | Identificar Buffer Pool, Log Buffer y procesos `mysqld` | — |
| 2 | Archivos del SGBD | Localizar y describir `my.cnf`, `error.log`, `.ibd`, binlogs | — |
| 3 | Instalación en Ubuntu | Instalar MySQL 8.x con repositorio APT y `mysql_secure_installation` | `install-mysql.sh` |
| 4 | Configuración inicial | Editar `my.cnf`, ajustar puertos/rutas; gestionar el servicio con `systemctl` | `start-stop.sh` `my-cnf-config.ini` |

**Mini-proyecto U2:** Servidor MySQL completamente instalado, asegurado y documentado para la organización simulada. Entregable: script de instalación reproducible + `my.cnf` con cada parámetro comentado.

**Rúbrica — `unidad-2-arquitectura/rubricas/rubrica-u2.md`**

| Criterio | Excelente (4) | Satisfactorio (3) | En proceso (2) | Insuficiente (1) |
|----------|---------------|-------------------|----------------|------------------|
| Instalación funcional | MySQL activo y asegurado con hardening completo | Funcional sin hardening | Con errores menores | No logra instalación |
| Archivo `my.cnf` | Personalizado con cada parámetro justificado | Modificado sin justificación | Solo valores por defecto | Sin modificación |
| Scripts entregados | Reproducibles con manejo de errores | Funcionales sin validación | Parciales | Sin scripts |
| Documentación | Reporte con capturas y referencias técnicas | Completo sin capturas | Parcial | Sin documentación |

---

### Unidad 3 — Configuración y administración del espacio en disco

**Objetivo:** Administrar el espacio de almacenamiento del SGBD, asignar cuotas y establecer la primera conexión JDBC desde Java usando un usuario con privilegios mínimos.

**Subtemas:** 3.1 Espacio de almacenamiento · 3.2 Creación de espacios · 3.3 Cuotas para usuarios · 3.4 Espacios para objetos · 3.4 Roles

**Prácticas:**

| # | Práctica | Tecnología | Descripción | Scripts / Clases |
|---|----------|------------|-------------|------------------|
| 5 | Tablespaces en InnoDB | MySQL | Crear tablespaces individuales con `CREATE TABLESPACE` | `crear-tablespaces.sql` |
| 6 | Usuarios y roles | MySQL | `CREATE USER`, `GRANT`, límites de recursos por usuario | `usuarios-roles.sql` |
| 7 | Particionamiento | MySQL | Particionamiento por rango y hash | `particionamiento.sql` |
| 8 | Primera conexión JDBC | **Java/Spring** | Conectar desde Java al usuario `app_usuario` (solo DML); verificar que DDL es rechazado por el SGBD | `ConexionFactory.java` `UsuarioRepository.java` |

**Práctica 8 — Detalle JDBC:**

```java
// ConexionFactory.java — gestión de conexión con DriverManager
public class ConexionFactory {

    private static final String URL  = "jdbc:mysql://localhost:3306/org_db"
                                     + "?useSSL=false&serverTimezone=UTC";
    private static final String USER = "app_usuario";   // solo SELECT, INSERT, UPDATE
    private static final String PASS = System.getenv("DB_PASSWORD");

    public static Connection obtenerConexion() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
```

```java
// UsuarioRepository.java — CRUD con PreparedStatement
public class UsuarioRepository {

    public List<Map<String, Object>> listarUsuarios() throws SQLException {
        String sql = "SELECT id, nombre, email FROM usuarios WHERE activo = ?";
        List<Map<String, Object>> resultados = new ArrayList<>();

        try (Connection conn = ConexionFactory.obtenerConexion();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setBoolean(1, true);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> fila = new LinkedHashMap<>();
                fila.put("id",     rs.getLong("id"));
                fila.put("nombre", rs.getString("nombre"));
                fila.put("email",  rs.getString("email"));
                resultados.add(fila);
            }
        }
        return resultados;
    }
}
```

> El usuario `app_usuario` solo tiene permisos DML. Cualquier intento de ejecutar DDL desde la app será rechazado directamente por MySQL, validando en vivo el modelo de privilegios mínimos configurado por el DBA.

**Mini-proyecto U3:** Modelo de almacenamiento (tablespaces + roles) implementado en MySQL + `ConexionFactory` funcional que demuestra el rechazo de operaciones DDL.

**Rúbrica — `unidad-3-espacio-disco/rubricas/rubrica-u3.md`**

| Criterio | Excelente (4) | Satisfactorio (3) | En proceso (2) | Insuficiente (1) |
|----------|---------------|-------------------|----------------|------------------|
| Diseño de tablespaces | Separados por propósito y justificados | Creados y funcionales | Solo tablespace por defecto | Sin tablespaces |
| Modelo de usuarios/roles | Roles diferenciados (DBA, app, auditor) con privilegios mínimos | Funcionales con privilegios correctos | Usuarios sin roles | Sin modelo |
| Conexión JDBC | `ConexionFactory` funcional + DDL rechazado y documentado | Conexión funcional sin prueba de rechazo | Conexión básica sin usuario restringido | Sin integración JDBC |
| Scripts y código | SQL + Java limpios, comentados y reproducibles | Funcionales sin comentarios | Parciales | Sin entregables |

---

### Unidad 4 — Operación y mantenimiento

**Objetivo:** Gestionar logs, modos de operación e índices del SGBD; implementar transacciones JDBC manuales y verificar el uso de índices desde la aplicación Java.

**Subtemas:** 4.1 Archivos log · 4.2 Modos de operación · 4.3 Índices: reorganización y reconstrucción

**Prácticas:**

| # | Práctica | Tecnología | Descripción | Scripts / Clases |
|---|----------|------------|-------------|------------------|
| 9 | Análisis de logs | MySQL | Revisar `error.log`, `slow_query_log`; identificar consultas lentas | `analisis-logs.sh` |
| 10 | Modos de operación | MySQL | Simular arranque normal, parada controlada y recovery con `--skip-grant-tables` | — |
| 11 | Gestión de índices | MySQL | Crear índices compuestos, `ANALYZE TABLE`, `OPTIMIZE TABLE`, medir con `EXPLAIN` | `gestion-indices.sql` |
| 12 | JDBC: transacciones y queries optimizados | **Java/Spring** | Implementar `commit` y `rollback` manuales; ejecutar `EXPLAIN` desde Java para verificar uso del índice | `TransaccionService.java` `ProductoRepository.java` |

**Práctica 12 — Detalle JDBC:**

```java
// TransaccionService.java — control manual de transacciones
public void transferirStock(long origenId, long destinoId, int cantidad)
        throws SQLException {

    try (Connection conn = ConexionFactory.obtenerConexion()) {
        conn.setAutoCommit(false);

        try {
            descontarStock(conn, origenId, cantidad);
            agregarStock(conn, destinoId, cantidad);
            conn.commit();
        } catch (SQLException e) {
            conn.rollback();
            throw e;
        }
    }
}
```

```java
// ProductoRepository.java — verificar uso de índice con EXPLAIN
public void explicarConsulta(String categoria) throws SQLException {
    // El DBA creó: CREATE INDEX idx_cat_precio ON productos(categoria, precio)
    String explain = "EXPLAIN SELECT * FROM productos "
                   + "WHERE categoria = ? ORDER BY precio ASC";

    try (Connection conn = ConexionFactory.obtenerConexion();
         PreparedStatement ps = conn.prepareStatement(explain)) {

        ps.setString(1, categoria);
        ResultSet rs = ps.executeQuery();

        System.out.println("-- Plan de ejecución --");
        while (rs.next()) {
            System.out.printf("type: %-10s | key: %-20s | rows: %d%n",
                rs.getString("type"),
                rs.getString("key"),        // debe mostrar idx_cat_precio
                rs.getInt("rows"));
        }
    }
}
```

**Mini-proyecto U4:** Plan de mantenimiento preventivo + `TransaccionService` con `commit/rollback` manual y `ProductoRepository` con verificación de `EXPLAIN` documentada.

**Rúbrica — `unidad-4-operacion-mantenimiento/rubricas/rubrica-u4.md`**

| Criterio | Excelente (4) | Satisfactorio (3) | En proceso (2) | Insuficiente (1) |
|----------|---------------|-------------------|----------------|------------------|
| Análisis de logs | Identifica consultas lentas y propone mejoras de índices | Identifica eventos sin propuestas | Revisión superficial | Sin análisis |
| Procedimiento de recovery | Documentado paso a paso con prueba exitosa | Documentado sin prueba | Parcial | Sin procedimiento |
| Gestión de índices | Mide impacto antes/después con `EXPLAIN` | Aplica optimización sin medir | Solo crea índices | Sin gestión |
| JDBC transaccional | `commit/rollback` manual + `EXPLAIN` muestra uso del índice con evidencia | Transacciones funcionales sin verificación | Conexión sin control transaccional | Sin integración JDBC |

---

### Unidad 5 — Seguridad

**Objetivo:** Implementar replicación, respaldo y recuperación en MySQL; dirigir escrituras y lecturas a instancias distintas desde Java mediante dos conexiones JDBC independientes.

**Subtemas:** 5.1 Espejeo · 5.2 Réplica · 5.3 Métodos de respaldo · 5.4 Métodos de recuperación · 5.5 Migración

**Prácticas:**

| # | Práctica | Tecnología | Descripción | Scripts / Clases |
|---|----------|------------|-------------|------------------|
| 13 | Replicación Source-Replica | MySQL | Configurar replicación asíncrona entre dos instancias MySQL | `replicacion-config.sql` |
| 14 | Respaldo lógico y físico | MySQL | `mysqldump`, `mysqlpump`, `xtrabackup` | `backup-logico.sh` `backup-fisico.sh` |
| 15 | Recovery (PITR) | MySQL | Restaurar a punto en el tiempo con binary logs | `recovery-procedure.md` |
| 16 | JDBC con dos DataSource | **Java/Spring** | Conectar al servidor primario para escritura y al servidor réplica para lectura | `ConexionPrimaria.java` `ConexionReplica.java` |

**Práctica 16 — Detalle JDBC:**

```java
// ConexionPrimaria.java — escritura siempre al servidor primario
public class ConexionPrimaria {
    private static final String URL  = "jdbc:mysql://primary-host:3306/org_db";
    private static final String USER = "app_writer";
    private static final String PASS = System.getenv("DB_PRIMARY_PASS");

    public static Connection obtener() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}

// ConexionReplica.java — lecturas al servidor réplica (solo lectura)
public class ConexionReplica {
    private static final String URL  = "jdbc:mysql://replica-host:3306/org_db";
    private static final String USER = "app_reader";
    private static final String PASS = System.getenv("DB_REPLICA_PASS");

    public static Connection obtener() throws SQLException {
        Connection conn = DriverManager.getConnection(URL, USER, PASS);
        conn.setReadOnly(true);
        return conn;
    }
}
```

```java
// ProductoService.java — selección explícita de la fuente según la operación
public class ProductoService {

    public List<Producto> listar() throws SQLException {
        try (Connection conn = ConexionReplica.obtener()) {      // lectura → réplica
            return productoRepository.findAll(conn);
        }
    }

    public void guardar(Producto p) throws SQLException {
        try (Connection conn = ConexionPrimaria.obtener()) {     // escritura → primario
            conn.setAutoCommit(false);
            try {
                productoRepository.insert(conn, p);
                conn.commit();
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            }
        }
    }
}
```

**Mini-proyecto U5:** Replicación funcional + política de respaldo automatizado + `ConexionPrimaria`/`ConexionReplica` con evidencia de que escrituras y lecturas van a instancias distintas.

**Rúbrica — `unidad-5-seguridad/rubricas/rubrica-u5.md`**

| Criterio | Excelente (4) | Satisfactorio (3) | En proceso (2) | Insuficiente (1) |
|----------|---------------|-------------------|----------------|------------------|
| Replicación | Funcional y verificada con prueba de failover | Funcional sin prueba de failover | Configuración parcial | Sin replicación |
| Respaldo | Política diferenciada, automatizada y con RPO/RTO definidos | Respaldos funcionales sin política formal | Solo un tipo sin automatización | Sin respaldos |
| Recovery (PITR) | Restauración exitosa a punto en el tiempo | Restauración desde respaldo completo | Parcial o sin prueba | Sin procedimiento |
| JDBC dual DataSource | Escritura → primario / lectura → réplica verificadas con evidencia en logs | Doble conexión configurada sin verificación | Una sola conexión para ambos casos | Sin integración JDBC |

---

### Unidad 6 — Monitoreo y auditoría

**Objetivo:** Implementar monitoreo del SGBD desde MySQL y desde Java mediante consultas JDBC directas a `performance_schema`, complementadas con Spring Boot Actuator para el health check de la conexión.

**Subtemas:** 6.1 Monitoreo · 6.2 Auditoría

**Prácticas:**

| # | Práctica | Tecnología | Descripción | Scripts / Clases |
|---|----------|------------|-------------|------------------|
| 17 | Performance Schema | MySQL | `SHOW STATUS`, `SHOW PROCESSLIST`, vistas de `performance_schema` | `consultas-performance-schema.sql` |
| 18 | Auditoría con Audit Log Plugin | MySQL | Configurar plugin; registrar DDL, DML y accesos de usuarios | `configurar-audit-log.sql` |
| 19 | JDBC a `performance_schema` + Actuator | **Java/Spring** | Consultar `performance_schema` mediante JDBC para obtener métricas en tiempo real; exponer health check con Actuator | `MonitoreoRepository.java` `HealthChecker.java` |

**Práctica 19 — Detalle JDBC:**

```java
// MonitoreoRepository.java — métricas de MySQL via JDBC puro
public class MonitoreoRepository {

    public int conexionesActivas() throws SQLException {
        String sql = "SELECT COUNT(*) FROM performance_schema.processlist "
                   + "WHERE command != 'Sleep'";
        try (Connection conn = ConexionFactory.obtenerConexion();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            rs.next();
            return rs.getInt(1);
        }
    }

    public List<String> tablasConFullScan() throws SQLException {
        String sql = """
            SELECT OBJECT_SCHEMA, OBJECT_NAME, COUNT_READ
            FROM performance_schema.table_io_waits_summary_by_table
            WHERE COUNT_FULL_SCANS > 0
            ORDER BY COUNT_FULL_SCANS DESC
            LIMIT 10
            """;
        List<String> resultado = new ArrayList<>();
        try (Connection conn = ConexionFactory.obtenerConexion();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                resultado.add(rs.getString("OBJECT_SCHEMA") + "."
                            + rs.getString("OBJECT_NAME")
                            + " — lecturas: " + rs.getLong("COUNT_READ"));
            }
        }
        return resultado;
    }
}
```

```java
// HealthChecker.java — verificación básica de la conexión
public class HealthChecker {
    public boolean estaDisponible() {
        try (Connection conn = ConexionFactory.obtenerConexion()) {
            return conn.isValid(2);
        } catch (SQLException e) {
            return false;
        }
    }
}
```

**Mini-proyecto U6:** Plan de monitoreo (MySQL + JDBC a `performance_schema`) + política formal de auditoría + `HealthChecker` documentado con capturas de métricas reales.

**Rúbrica — `unidad-6-monitoreo-auditoria/rubricas/rubrica-u6.md`**

| Criterio | Excelente (4) | Satisfactorio (3) | En proceso (2) | Insuficiente (1) |
|----------|---------------|-------------------|----------------|------------------|
| Monitoreo MySQL | `performance_schema` con queries personalizados y umbrales definidos | Monitoreo funcional con consultas estándar | Solo `SHOW STATUS` | Sin monitoreo |
| Auditoría MySQL | Plugin configurado, filtrado y con retención definida | Plugin activo con configuración básica | Activada sin filtros | Sin auditoría |
| JDBC a `performance_schema` | `MonitoreoRepository` funcional + tablas con full scan identificadas | Consultas funcionales sin análisis | Consulta básica de `processlist` | Sin integración JDBC |
| Plan de monitoreo | Métricas, umbrales, responsables y acciones correctivas documentados | Documentado sin responsables | Mínimo | Sin plan |

---

### Unidad 1 — Perspectiva de la administración de bases de datos ✓

> **Estado: COMPLETADA**
> La unidad fue impartida durante las primeras tres semanas del semestre. La evidencia de evaluación consiste en la investigación documental entregada al docente titular antes de su retiro.

**Subtemas cubiertos:** 1.1 DBA · 1.2 Análisis de manejadores · 1.3 Criterios de selección · 1.4 Nuevas tecnologías

**Evidencia entregada:**

| Entregable | Descripción | Estado |
|------------|-------------|--------|
| Investigación ABD | Documento que abarca: definición del DBA, comparativa de cinco gestores (MySQL/MariaDB, PostgreSQL, SQL Server, Oracle, MongoDB), tendencias tecnológicas (DBaaS, IA, bases vectoriales, analítica moderna) y ventajas/desventajas de los sistemas de BD | Entregada y archivada en `unidad-1-perspectiva/actividades/` |

**Síntesis de aprendizajes registrados en la investigación:**

El DBA es el profesional responsable de diseñar, implementar, administrar y proteger las bases de datos de una organización, garantizando disponibilidad, seguridad, integridad y rendimiento. La comparativa de gestores evidenció que la elección del SGBD depende del tipo de datos, el presupuesto de licenciamiento y la complejidad de las consultas requeridas. Se identificaron cuatro tendencias clave que redefinen el rol del DBA moderno: servicios administrados en la nube (DBaaS), automatización mediante inteligencia artificial, bases de datos vectoriales para sistemas de IA generativa y plataformas analíticas integradas con big data y machine learning.

Se eligió **MySQL 8.x** como SGBD del proyecto integrador por su popularidad, gran comunidad, buen rendimiento en aplicaciones web y compatibilidad nativa con Java mediante `mysql-connector-j`. Se optó por **JDBC puro** como capa de acceso desde Java porque mantiene visibilidad total sobre el SQL ejecutado, lo que permite que los conceptos de administración sean directamente observables desde la aplicación.

**Rúbrica — `unidad-1-perspectiva/rubricas/rubrica-u1.md`**

| Criterio | Excelente (4) | Satisfactorio (3) | En proceso (2) | Insuficiente (1) |
|----------|---------------|-------------------|----------------|------------------|
| Análisis del rol DBA | Perfil completo con responsabilidades técnicas y administrativas diferenciadas | Correcto con responsabilidades generales | Incompleto | Sin análisis |
| Comparativa de SGBDs | Mínimo 4 gestores con criterios técnicos claros y tabla comparativa | 3 gestores con criterios básicos | 2 gestores sin criterios | Sin comparativa |
| Selección justificada | SGBD elegido con mínimo 5 criterios técnicos fundamentados | 3 criterios | Sin justificación técnica | Sin selección |
| Nuevas tecnologías | Análisis de mínimo 2 tendencias con casos de uso reales | 1 tendencia con descripción | Mención superficial | Sin investigación |

---

## Bibliografía y recursos

### Bibliografía básica

- Coronel, C., Morris, S., & Rob, P. (2019). *Database Systems: Design, Implementation, and Management* (13.ª ed.). Cengage Learning.
- Silberschatz, A., Korth, H. F., & Sudarshan, S. (2019). *Database System Concepts* (7.ª ed.). McGraw-Hill Education.
- DuBois, P. (2013). *MySQL* (5.ª ed.). Addison-Wesley Professional.
- Schwartz, B., Zaitsev, P., & Tkachenko, V. (2012). *High Performance MySQL* (3.ª ed.). O'Reilly Media.
- Walls, C. (2022). *Spring Boot in Action* (2.ª ed.). Manning Publications.
- White, S. (2021). *JDBC API Tutorial and Reference* (3.ª ed.). Addison-Wesley Professional.

### Documentación oficial

- MySQL 8.x Reference Manual: [https://dev.mysql.com/doc/refman/8.0/en/](https://dev.mysql.com/doc/refman/8.0/en/)
- MySQL Connector/J Developer Guide: [https://dev.mysql.com/doc/connector-j/en/](https://dev.mysql.com/doc/connector-j/en/)
- MySQL Performance Schema: [https://dev.mysql.com/doc/refman/8.0/en/performance-schema.html](https://dev.mysql.com/doc/refman/8.0/en/performance-schema.html)
- MySQL Replication Guide: [https://dev.mysql.com/doc/refman/8.0/en/replication.html](https://dev.mysql.com/doc/refman/8.0/en/replication.html)
- MySQL Audit Log Plugin: [https://dev.mysql.com/doc/refman/8.0/en/audit-log.html](https://dev.mysql.com/doc/refman/8.0/en/audit-log.html)
- Spring JDBC — JdbcTemplate: [https://docs.spring.io/spring-framework/docs/current/reference/html/data-access.html#jdbc](https://docs.spring.io/spring-framework/docs/current/reference/html/data-access.html#jdbc)
- Spring Boot Actuator: [https://docs.spring.io/spring-boot/docs/current/reference/html/actuator.html](https://docs.spring.io/spring-boot/docs/current/reference/html/actuator.html)
- Percona XtraBackup: [https://docs.percona.com/percona-xtrabackup/](https://docs.percona.com/percona-xtrabackup/)

### Recursos complementarios

- Tecnológico Nacional de México — Programa oficial SCB-1001: _Administración de Base de Datos_
- Percona Blog (mejores prácticas MySQL): [https://www.percona.com/blog/](https://www.percona.com/blog/)
- Baeldung — Spring JDBC: [https://www.baeldung.com/spring-jdbc-jdbctemplate](https://www.baeldung.com/spring-jdbc-jdbctemplate)
- Use The Index, Luke! (indexación SQL): [https://use-the-index-luke.com/](https://use-the-index-luke.com/)

---

<div align="center">

[![TecNM](https://img.shields.io/badge/Tecnológico%20Nacional%20de%20México-003087?style=for-the-badge&logo=academia&logoColor=white)](https://www.tecnm.mx/)
[![Java](https://img.shields.io/badge/Java%2017-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)](https://www.java.com/)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot%203-6DB33F?style=for-the-badge&logo=springboot&logoColor=white)](https://spring.io/)
[![MySQL](https://img.shields.io/badge/MySQL%208-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)

_Ingeniería en Sistemas Computacionales — Semestre Febrero–Julio 2026_

</div>