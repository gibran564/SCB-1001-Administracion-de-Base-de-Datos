# Práctica 1 — Guía de instalación de MySQL 8.x en Ubuntu

## Introducción
Esta práctica guía al estudiante en la instalación inicial de MySQL, paso crítico para cualquier proceso de administración de bases de datos. La intención es que el alumno no solo instale, sino que entienda por qué cada decisión de configuración afecta seguridad y operación.

## Marco teórico
Un SGBD requiere tres bases para operar correctamente: instalación confiable, servicio disponible y endurecimiento mínimo. En MySQL, el asistente `mysql_secure_installation` reduce superficie de ataque al eliminar cuentas inseguras y componentes de prueba.

## Objetivo
Instalar MySQL 8.x, validar su estado operativo y aplicar configuración inicial de seguridad.

## Material de apoyo
- Script: `scripts/install-mysql.sh`
- Comandos de validación: `systemctl`, `mysql -u root -p`, `SHOW DATABASES;`

## Pasos de la práctica
1. Actualizar repositorios del sistema (`sudo apt update && sudo apt upgrade -y`).
2. Instalar MySQL Server (`sudo apt install mysql-server -y`).
3. Verificar que el servicio está activo y habilitado (`systemctl status mysql`).
4. Ejecutar `mysql_secure_installation` y registrar decisiones tomadas.
5. Ingresar al cliente MySQL y validar versión (`SELECT VERSION();`).

## Resultados esperados
- Servicio `mysql` en estado `active (running)`.
- Acceso local con usuario administrador.
- Parámetros de seguridad base aplicados.

## Evidencias
- Capturas de instalación y estado del servicio.
- Tabla con respuestas dadas en `mysql_secure_installation`.
- Salida de `SELECT VERSION();`.
