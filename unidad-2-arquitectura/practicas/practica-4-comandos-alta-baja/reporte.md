# Práctica 4 — Guía de operación de alta/baja del servicio MySQL

## Introducción
El DBA debe operar el servicio de forma controlada para aplicar cambios, atender incidencias y evitar interrupciones innecesarias.

## Marco teórico
En Linux, `systemd` administra el ciclo de vida de servicios. Los comandos de arranque, paro y reinicio impactan disponibilidad y deben ejecutarse con validación posterior.

## Objetivo
Aplicar cambios de configuración y operar el servicio MySQL con procedimientos seguros.

## Material de apoyo
- Script: `scripts/start-stop.sh`
- Comando de verificación: `systemctl status mysql`

## Pasos de la práctica
1. Revisar y respaldar archivo de configuración activo.
2. Aplicar un cambio simple en `mysqld.cnf` (laboratorio).
3. Ejecutar paro/inicio/reinicio del servicio con script de apoyo.
4. Validar estado final y revisar logs de error.

## Resultados esperados
- Servicio disponible después de la operación.
- Cambios documentados y trazables.

## Evidencias
- Captura de `systemctl status mysql`.
- Bitácora de comandos y resultados.
