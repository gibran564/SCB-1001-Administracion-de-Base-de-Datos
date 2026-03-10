# Práctica 11 — Guía de respaldo lógico

## Introducción
Un respaldo sin validación no garantiza recuperación. Esta práctica enfatiza respaldo + verificación.

## Marco teórico
`mysqldump` genera respaldo lógico portable. Su utilidad depende de periodicidad, consistencia y pruebas de restauración.

## Objetivo
Generar respaldos completos y por esquema, verificando integridad básica de archivos.

## Material de apoyo
- Script: `scripts/backup.sh`

## Pasos de la práctica
1. Ejecutar respaldo completo.
2. Ejecutar respaldo por esquema crítico.
3. Validar tamaño y contenido de archivos.
4. Registrar tiempo de ejecución y ventana de respaldo.

## Evidencias
- Captura de archivos `.sql` generados.
- Comentario técnico sobre factibilidad operativa.
