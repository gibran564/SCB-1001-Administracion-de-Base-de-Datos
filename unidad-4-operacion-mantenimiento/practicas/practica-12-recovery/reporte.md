# Práctica 12 — Guía de recuperación

## Introducción
La recuperación es la prueba real de la estrategia de respaldo. Debe practicarse en entorno controlado.

## Marco teórico
RTO (Recovery Time Objective) y RPO (Recovery Point Objective) permiten evaluar calidad del proceso de restauración.

## Objetivo
Restaurar un respaldo y validar integridad funcional del entorno recuperado.

## Material de apoyo
- Script: `scripts/restore-check.sh`

## Pasos de la práctica
1. Crear base de restauración.
2. Importar respaldo lógico.
3. Verificar tablas y conteos clave.
4. Estimar RTO/RPO de la prueba.

## Evidencias
- Salida de restauración.
- Validaciones funcionales post-restore.
