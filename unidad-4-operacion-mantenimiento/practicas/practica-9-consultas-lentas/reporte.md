# Práctica 9 — Guía de análisis de consultas lentas

## Introducción
Una base puede estar activa pero degradada. El análisis de consultas lentas ayuda a detectar cuellos de botella antes de que escalen.

## Marco teórico
`slow_query_log` registra sentencias que superan un umbral de tiempo. Su revisión periódica orienta optimizaciones de índices, estructura o sentencias.

## Objetivo
Detectar consultas costosas y proponer mejoras medibles.

## Material de apoyo
- Script: `scripts/analisis-slowlog.sh`

## Pasos de la práctica
1. Habilitar `slow_query_log` y ajustar `long_query_time`.
2. Ejecutar carga de prueba.
3. Analizar top de consultas lentas con el script.
4. Optimizar al menos dos consultas y medir nuevamente.

## Evidencias
- Fragmento de slow log antes/después.
- Tabla comparativa de mejora.
