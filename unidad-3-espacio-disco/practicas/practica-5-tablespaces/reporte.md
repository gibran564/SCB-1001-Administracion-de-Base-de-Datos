# Práctica 5 — Tablespaces y archivos de datos

## Objetivo
Comprender cómo MySQL (InnoDB) organiza el almacenamiento físico para poder planear crecimiento de la base sin comprometer rendimiento.

## Competencias a reforzar
- Interpretar la relación entre esquema lógico y archivos físicos.
- Identificar tamaño y crecimiento de tablas.
- Justificar una estrategia de expansión por capacidad.

## Material de apoyo
- Script base: `scripts/crear-tablespaces.sql`.
- Comandos recomendados:

```bash
mysql -uroot -p -e "SHOW VARIABLES LIKE 'datadir';"
mysql -uroot -p -e "SHOW TABLE STATUS FROM escolar;"
sudo du -sh /var/lib/mysql
```

## Actividades
1. Crear esquema y tablas de prueba con el script.
2. Insertar datos de prueba para forzar crecimiento.
3. Medir tamaño por tabla y tamaño total del `datadir`.
4. Explicar cómo escalarías almacenamiento para 6 meses.

## Evidencias mínimas
- Capturas de comandos ejecutados.
- Tabla comparativa de tamaños antes/después.
- Conclusión técnica (máximo 1 página) sobre capacidad.
