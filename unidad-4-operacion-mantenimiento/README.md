# Unidad 4 — Operación y mantenimiento

## Propósito formativo
Esta unidad desarrolla la capacidad de mantener una instancia MySQL **estable, disponible y predecible** mediante monitoreo básico, mantenimiento preventivo y procedimientos de respaldo/recuperación.

## Competencia específica
Ejecuta y documenta tareas de operación del SGBD con enfoque en continuidad del servicio.

## Prácticas

### Práctica 9 — Diagnóstico de consultas lentas
- **Reporte:** `practicas/practica-9-consultas-lentas/reporte.md`
- **Script de apoyo:** `practicas/practica-9-consultas-lentas/scripts/analisis-slowlog.sh`
- **Meta:** identificar cuellos de botella y proponer optimizaciones.

### Práctica 10 — Mantenimiento preventivo de tablas e índices
- **Reporte:** `practicas/practica-10-mantenimiento/reporte.md`
- **Script de apoyo:** `practicas/practica-10-mantenimiento/scripts/mantenimiento-basico.sql`
- **Meta:** ejecutar `ANALYZE`, `OPTIMIZE` y validar salud estructural.

### Práctica 11 — Respaldo lógico con `mysqldump`
- **Reporte:** `practicas/practica-11-backup/reporte.md`
- **Script de apoyo:** `practicas/practica-11-backup/scripts/backup.sh`
- **Meta:** generar respaldos repetibles y verificables.

### Práctica 12 — Recuperación y validación post-restore
- **Reporte:** `practicas/practica-12-recovery/reporte.md`
- **Script de apoyo:** `practicas/practica-12-recovery/scripts/restore-check.sh`
- **Meta:** restaurar, validar integridad y estimar RTO/RPO.

## Evidencias recomendadas
- Bitácora operacional con fecha/hora, comando, resultado y observaciones.
- Capturas de `systemctl status mysql`, `SHOW PROCESSLIST`, `SHOW GLOBAL STATUS`.
- Comparativas de tiempos de ejecución antes/después del ajuste.
- Informe de incidente simulado y recuperación.

[← Volver al README principal](../README.md)
