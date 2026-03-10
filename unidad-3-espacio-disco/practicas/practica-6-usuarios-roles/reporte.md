# Práctica 6 — Usuarios y roles

## Objetivo
Configurar usuarios y roles bajo el principio de mínimo privilegio, validando accesos permitidos y bloqueados.

## Material de apoyo
- Script de referencia: `scripts/usuarios-roles.sql`.
- Consulta de verificación:

```sql
SHOW GRANTS FOR 'operador_u3'@'localhost';
SELECT user, host FROM mysql.user;
```

## Actividades guiadas
1. Ejecutar creación de rol y usuario operativo.
2. Asignar únicamente privilegios requeridos (`SELECT`, `INSERT`, `UPDATE`).
3. Probar operaciones permitidas.
4. Intentar una operación no permitida (`DROP`, `ALTER`) y documentar el error.

## Preguntas de análisis
- ¿Qué riesgo se reduce al no otorgar `ALL PRIVILEGES`?
- ¿Qué diferencia hay entre rol y usuario en administración diaria?
- ¿Qué política propondrías para alta/baja de cuentas?

## Evidencias
- Script ejecutado con comentarios.
- Salida de `SHOW GRANTS`.
- Captura de prueba de acceso denegado.
