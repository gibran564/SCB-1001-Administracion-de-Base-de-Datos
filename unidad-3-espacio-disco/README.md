# Unidad 3 — Configuración y administración del espacio en disco

## Propósito formativo
En esta unidad el estudiante aprende a **traducir requerimientos de negocio a decisiones físicas de almacenamiento** en MySQL. No solo crea tablas: justifica ubicación de archivos, define índices, controla crecimiento y prepara la base para ser operada por aplicaciones JDBC.

## Competencia específica
Administra la organización física del SGBD para equilibrar **rendimiento, capacidad, mantenibilidad y seguridad operativa**.

## Resultados de aprendizaje
Al terminar la unidad, el estudiante será capaz de:
- Identificar dónde y cómo MySQL almacena datos (`datadir`, archivos `.ibd`, redo/undo, logs).
- Diseñar estructuras e índices con base en patrones de consulta reales.
- Aplicar prácticas de usuarios/roles con mínimo privilegio en ambientes de laboratorio.
- Integrar operaciones DDL/DML desde una capa Java/Spring Boot por JDBC.

## Prácticas de la unidad

### Práctica 5 — Tablespaces y archivos de datos
- **Reporte:** `practicas/practica-5-tablespaces/reporte.md`
- **Script de apoyo:** `practicas/practica-5-tablespaces/scripts/crear-tablespaces.sql`
- **Enfoque:** estructura física, separación lógica, evidencia de crecimiento.

### Práctica 6 — Usuarios, roles y acceso operativo
- **Reporte:** `practicas/practica-6-usuarios-roles/reporte.md`
- **Script de apoyo:** `practicas/practica-6-usuarios-roles/scripts/usuarios-roles.sql`
- **Enfoque:** principio de mínimo privilegio, trazabilidad y pruebas de acceso.

### Práctica 7 — Índices y planeación de crecimiento
- **Reporte:** `practicas/practica-7-indices-crecimiento/reporte.md`
- **Material de apoyo sugerido:** `EXPLAIN`, estimación de cardinalidad, tabla de crecimiento mensual.
- **Enfoque:** optimización de consulta + capacidad futura.

### Práctica 8 — JDBC para operaciones DDL/DML controladas
- **Reporte:** `practicas/practica-8-jdbc-ddl-dml/reporte.md`
- **Material de apoyo sugerido:** plantilla de conexión, transacciones y rollback.
- **Enfoque:** integración aplicación-SGBD con control explícito de SQL.

## Mini-proyecto U3
**Diseño físico de una base institucional orientada a operación real.**

Entregables mínimos:
1. Diagrama lógico/físico con convenciones de nombres.
2. Scripts SQL de creación y carga inicial.
3. Evidencia de pruebas de rendimiento (`EXPLAIN` + tiempos comparativos).
4. Bitácora de decisiones técnicas (por qué se eligieron índices, tamaños y estructura).

## Recomendaciones para estudiantes
- Documenta siempre el **antes y después** de cada cambio (consulta sin índice vs con índice).
- Incluye capturas de `SHOW CREATE TABLE`, `SHOW INDEX`, `EXPLAIN`.
- No pegues solo comandos: agrega análisis en lenguaje técnico claro.

[← Volver al README principal](../README.md)
