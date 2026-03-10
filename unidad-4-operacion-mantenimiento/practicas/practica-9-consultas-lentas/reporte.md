# Práctica 9 — Consultas lentas

## Objetivo
Habilitar y analizar el `slow_query_log` para identificar consultas de alto costo y proponer mejoras.

## Material de apoyo
- Script: `scripts/analisis-slowlog.sh`.
- Variables clave:

```sql
SHOW VARIABLES LIKE 'slow_query_log';
SHOW VARIABLES LIKE 'long_query_time';
SHOW VARIABLES LIKE 'slow_query_log_file';
```

## Actividades
1. Activar el log de consultas lentas.
2. Ejecutar carga de trabajo de prueba.
3. Ordenar consultas por tiempo.
4. Elegir 2 consultas críticas y proponer optimización (índice, reescritura, partición).

## Evidencias
- Fragmento del slow log analizado.
- Comparativa antes/después de la optimización.
- Conclusión con impacto técnico esperado.
