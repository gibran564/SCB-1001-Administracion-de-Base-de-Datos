# Práctica 2 — Guía de análisis de estructura de memoria en MySQL

## Introducción
El desempeño de un SGBD depende en gran medida de su uso de memoria. Esta práctica permite identificar parámetros clave para diagnosticar cuellos de botella.

## Marco teórico
MySQL usa memorias globales (por ejemplo `innodb_buffer_pool_size`) y por conexión (`sort_buffer_size`, `tmp_table_size`). Una mala configuración provoca uso excesivo de disco, latencias altas o saturación de RAM.

## Objetivo
Relacionar parámetros de memoria con comportamiento de carga y proponer ajustes básicos.

## Material de apoyo
```sql
SHOW VARIABLES LIKE 'innodb_buffer_pool_size';
SHOW VARIABLES LIKE 'max_connections';
SHOW VARIABLES LIKE 'tmp_table_size';
SHOW GLOBAL STATUS LIKE 'Threads_connected';
SHOW GLOBAL STATUS LIKE 'Created_tmp_disk_tables';
```

## Pasos de la práctica
1. Levantar línea base de parámetros de memoria.
2. Ejecutar consultas de carga moderada.
3. Capturar métricas de estado antes y después.
4. Proponer dos ajustes y justificar técnicamente su impacto.

## Resultados esperados
- Diagnóstico inicial de configuración.
- Recomendaciones de ajuste con fundamento.

## Evidencias
- Tabla comparativa (valor actual vs valor recomendado).
- Justificación técnica por parámetro.
