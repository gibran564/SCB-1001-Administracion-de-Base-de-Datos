# Práctica 7 — Guía de índices y crecimiento

## Introducción
Los índices mejoran lecturas pero también incrementan costo de escritura y almacenamiento. La decisión debe ser técnica, no automática.

## Marco teórico
`EXPLAIN` permite observar cómo el optimizador resuelve consultas. Comparar sin/con índice muestra impacto real en filas examinadas y tiempo.

## Objetivo
Evaluar impacto de índices en consultas frecuentes y generar plan básico de crecimiento.

## Material de apoyo
- `EXPLAIN`
- Script SQL de índices generado por el estudiante.

## Pasos de la práctica
1. Definir consulta crítica de negocio.
2. Medir desempeño sin índice.
3. Crear índice y repetir medición.
4. Comparar resultados y discutir costo-beneficio.
5. Proyectar crecimiento mensual y frecuencia de revisión.

## Evidencias
- Comparativa de tiempos y plan de ejecución.
- Recomendación técnica final.
