# Práctica 3 — Estructura física y archivos del SGBD

## Objetivo
Identificar y explicar los archivos clave de una instancia MySQL en Linux.

## Procedimiento
1. Ubicar `mysqld.cnf`, `datadir`, logs y socket.
2. Relacionar cada archivo con su propósito operativo.
3. Adjuntar salidas de comandos de inspección.

## Comandos sugeridos
```bash
sudo ls -lh /var/lib/mysql/
sudo tail -n 30 /var/log/mysql/error.log
mysql -uroot -p -e "SHOW VARIABLES LIKE 'datadir';"
```

## Tabla de hallazgos
| Archivo/Recurso | Ruta detectada | Función |
|---|---|---|
| `mysqld.cnf` |  |  |
| `*.ibd` |  |  |
| `error.log` |  |  |
| `binlog.*` |  |  |
| `#innodb_undo*` |  |  |
| `mysqld.sock` |  |  |
