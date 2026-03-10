# Práctica 5 — Guía de tablespaces y archivos de datos

## Introducción
El crecimiento de datos exige decisiones de almacenamiento bien fundamentadas. Esta práctica conecta estructura lógica con evidencia física en disco.

## Marco teórico
InnoDB guarda datos en tablespaces y archivos `.ibd` (según configuración). Su monitoreo permite proyectar capacidad y prevenir saturación.

## Objetivo
Analizar cómo crecen tablas y archivos físicos al insertar datos de prueba.

## Material de apoyo
- Script: `scripts/crear-tablespaces.sql`
- Comandos: `SHOW TABLE STATUS`, `du -sh /var/lib/mysql`

## Pasos de la práctica
1. Crear esquema y tablas con el script.
2. Insertar datos de prueba para simular crecimiento.
3. Medir tamaño por tabla y tamaño total del `datadir`.
4. Proponer estrategia de crecimiento a 6 meses.

## Evidencias
- Tabla de tamaños antes/después.
- Conclusión técnica de capacidad.
