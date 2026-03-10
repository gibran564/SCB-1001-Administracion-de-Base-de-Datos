# Práctica 7 — Índices y crecimiento

## Objetivo
Medir el impacto de los índices en consultas clave y construir un plan de crecimiento de datos.

## Actividades
1. Definir una consulta de negocio frecuente (ej. búsqueda por matrícula o fecha).
2. Medir tiempo sin índice (`EXPLAIN` + tiempo de respuesta).
3. Crear índice y volver a medir.
4. Analizar costo de escritura por mantenimiento de índice.
5. Proyectar crecimiento mensual y umbrales de revisión.

## Plantilla de comparación
| Caso | Tiempo promedio | Tipo de acceso | Filas examinadas |
|---|---:|---|---:|
| Sin índice |  |  |  |
| Con índice |  |  |  |

## Evidencia mínima
- `EXPLAIN` antes y después.
- Script SQL de creación del índice.
- Conclusión con recomendación de mantenimiento (revisión mensual/trimestral).
