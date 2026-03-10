# Práctica 6 — Guía de usuarios y roles

## Introducción
La administración de identidades define quién puede hacer qué dentro del SGBD. Este control es esencial para seguridad y auditoría.

## Marco teórico
El principio de mínimo privilegio reduce riesgos al limitar permisos al mínimo necesario. En MySQL, roles simplifican la asignación de privilegios por perfil.

## Objetivo
Configurar usuarios y roles funcionales, comprobando accesos autorizados y denegados.

## Material de apoyo
- Script: `scripts/usuarios-roles.sql`
- Consulta: `SHOW GRANTS FOR 'operador_u3'@'localhost';`

## Pasos de la práctica
1. Crear rol y usuario operativo.
2. Asignar privilegios mínimos requeridos.
3. Probar operaciones permitidas.
4. Intentar operación no autorizada y registrar error.

## Evidencias
- Salida `SHOW GRANTS`.
- Captura de prueba denegada.
