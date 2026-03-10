# Práctica 10 — Guía de mantenimiento preventivo

## Introducción
El mantenimiento preventivo evita degradación progresiva y mejora estabilidad operativa del SGBD.

## Marco teórico
`ANALYZE TABLE` actualiza estadísticas para el optimizador; `OPTIMIZE TABLE` reorganiza almacenamiento en casos aplicables. Ambos se deben usar con criterio.

## Objetivo
Ejecutar tareas preventivas sobre tablas críticas y documentar resultados.

## Material de apoyo
- Script: `scripts/mantenimiento-basico.sql`

## Pasos de la práctica
1. Levantar estado inicial de tablas.
2. Ejecutar `ANALYZE TABLE`.
3. Ejecutar `OPTIMIZE TABLE` cuando corresponda.
4. Registrar mejoras o hallazgos.

## Evidencias
- Salida SQL de mantenimiento.
- Bitácora de acciones y observaciones.
