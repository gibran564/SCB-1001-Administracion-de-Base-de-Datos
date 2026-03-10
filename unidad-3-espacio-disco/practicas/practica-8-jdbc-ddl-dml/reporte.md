# Práctica 8 — Guía JDBC para DDL/DML controlado

## Introducción
El futuro DBA debe comprender cómo la aplicación impacta al SGBD. JDBC permite ejecutar SQL con control directo de conexión y transacciones.

## Marco teórico
En JDBC, el control de `autoCommit`, `commit` y `rollback` define consistencia ante errores. Esta práctica refuerza integridad transaccional en escenarios reales.

## Objetivo
Ejecutar operaciones DDL y DML desde Java validando manejo de transacciones.

## Material de apoyo
- Proyecto Java/Spring Boot de laboratorio.
- Consola MySQL para verificar resultados.

## Pasos de la práctica
1. Configurar conexión JDBC con usuario no administrador.
2. Ejecutar DDL desde código.
3. Ejecutar DML en transacción.
4. Simular error y validar `rollback`.
5. Confirmar estado final en base de datos.

## Evidencias
- Fragmentos de código y salida de ejecución.
- Consulta final de verificación de consistencia.
