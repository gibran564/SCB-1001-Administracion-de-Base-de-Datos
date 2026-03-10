# Práctica 13 — Guía de privilegios y mínimo acceso

## Introducción
El control de privilegios reduce incidentes por errores o abuso de cuentas con permisos excesivos.

## Marco teórico
El mínimo privilegio otorga solo permisos necesarios por rol. Así se limita impacto ante fuga de credenciales.

## Objetivo
Implementar roles con permisos diferenciados y validar su comportamiento.

## Material de apoyo
- Script: `scripts/politica-privilegios.sql`

## Pasos de la práctica
1. Crear roles por perfil de trabajo.
2. Asignar roles a usuarios de laboratorio.
3. Probar operaciones permitidas.
4. Documentar operaciones denegadas.

## Evidencias
- `SHOW GRANTS` por usuario.
- Registro de pruebas exitosas/fallidas.
