# Práctica 2 — Estructura de memoria en MySQL

## Objetivo
Identificar los componentes principales de memoria de MySQL y su relación con el rendimiento.

## Competencias
- Interpretar variables de configuración relacionadas con memoria.
- Relacionar síntomas de rendimiento con parámetros ajustables.

## Comandos de apoyo
```sql
SHOW VARIABLES LIKE 'innodb_buffer_pool_size';
SHOW VARIABLES LIKE 'max_connections';
SHOW VARIABLES LIKE 'tmp_table_size';
SHOW GLOBAL STATUS LIKE 'Threads_connected';
SHOW GLOBAL STATUS LIKE 'Created_tmp_disk_tables';
```

## Actividades
1. Levantar configuración base de memoria.
2. Ejecutar consultas de carga moderada.
3. Observar cambios en métricas de estado.
4. Proponer ajuste de 2 parámetros y justificar técnicamente.

## Evidencias
- Tabla con valores iniciales y recomendados.
- Explicación del impacto esperado por ajuste.
- Riesgos de sobreasignación de memoria.
