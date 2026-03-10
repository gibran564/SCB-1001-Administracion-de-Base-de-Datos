# Práctica 3 — Guía de identificación de archivos del SGBD

## Introducción
Para administrar MySQL con seguridad, el estudiante debe conocer los archivos críticos del servidor y su función operativa.

## Marco teórico
MySQL organiza configuración, datos y logs en rutas específicas del sistema. Conocer `datadir`, logs y archivos de control permite diagnosticar errores y planear respaldo/recuperación.

## Objetivo
Ubicar archivos clave de una instancia MySQL Linux y documentar su propósito.

## Material de apoyo
```bash
sudo ls -lh /var/lib/mysql/
sudo tail -n 30 /var/log/mysql/error.log
mysql -uroot -p -e "SHOW VARIABLES LIKE 'datadir';"
```

## Pasos de la práctica
1. Localizar `mysqld.cnf` y verificar parámetros principales.
2. Identificar archivos de datos, redo/undo y logs.
3. Relacionar cada recurso con su función administrativa.
4. Completar tabla de hallazgos.

## Resultados esperados
- Mapa básico de archivos de MySQL en el servidor.

## Evidencias
- Tabla `archivo/ruta/función` completa.
- Capturas de comandos ejecutados.
