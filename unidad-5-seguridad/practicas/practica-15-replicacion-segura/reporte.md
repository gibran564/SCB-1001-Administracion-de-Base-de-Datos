# Práctica 15 — Guía de replicación segura

## Introducción
La replicación mejora disponibilidad, pero mal configurada puede abrir riesgos de seguridad y consistencia.

## Marco teórico
Una réplica requiere usuario dedicado y permisos acotados (`REPLICATION SLAVE/CLIENT`). Además, se deben proteger credenciales y canal.

## Objetivo
Definir configuración base de replicación con enfoque seguro.

## Material de apoyo
- Script: `scripts/replicacion-segura.sql`

## Pasos de la práctica
1. Crear usuario dedicado para réplica.
2. Restringir host de conexión.
3. Configurar canal de replicación en entorno de laboratorio.
4. Verificar estado con `SHOW REPLICA STATUS`.

## Evidencias
- Configuración aplicada (sin exponer secretos).
- Estado del canal y observaciones.
