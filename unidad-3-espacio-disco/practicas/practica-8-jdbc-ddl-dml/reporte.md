# Práctica 8 — JDBC para administración básica (DDL/DML)

## Objetivo
Integrar una aplicación Java con MySQL usando JDBC para ejecutar cambios controlados de estructura y datos.

## Material de apoyo sugerido
- `application.properties` con conexión local.
- Clase de conexión y manejo de transacciones (`setAutoCommit(false)`).

## Actividades
1. Conectarse al SGBD con credenciales no administrativas.
2. Ejecutar un script DDL (creación de tabla).
3. Ejecutar DML en transacción (`INSERT`/`UPDATE`).
4. Forzar un error para comprobar `rollback`.
5. Registrar en el reporte la diferencia entre ejecución exitosa y reversión.

## Evidencias
- Fragmentos de código JDBC.
- Salidas de consola con commit/rollback.
- Consulta final que confirme consistencia de datos.

## Criterio de calidad
No se evalúa solo "que funcione", sino que el estudiante explique:
- por qué usa transacciones,
- cómo maneja excepciones,
- y qué riesgos evita en operación real.
