# Práctica 1 — Instalación de MySQL 8.x en Ubuntu Server

**Asignatura:** Administración de Base de Datos — SCB-1001
**Unidad:** 2 — Arquitectura e instalación del SGBD
**Fecha:** _______________
**Alumno:** _______________

---

## Objetivo

Instalar y configurar MySQL 8.x en Ubuntu Server 22.04 LTS mediante el repositorio oficial APT, aplicar el procedimiento de hardening con `mysql_secure_installation` y verificar el correcto funcionamiento del servicio.

---

## Entorno de trabajo

| Elemento | Descripción |
|----------|-------------|
| Sistema operativo | Ubuntu Server 22.04 LTS |
| Versión MySQL | 8.x (repositorio oficial) |
| Plataforma | VirtualBox 7.x (máquina virtual local) |
| Usuario del sistema | `admin` (con permisos `sudo`) |
| Script de instalación | `scripts/install-mysql.sh` |

---

## Procedimiento

### 1. Actualización del sistema

Antes de iniciar cualquier instalación se actualizan los índices de paquetes y el sistema base para garantizar compatibilidad.

```bash
sudo apt update && sudo apt upgrade -y
```

**Evidencia:**

> _Insertar captura de pantalla aquí_

---

### 2. Instalación del servidor MySQL

Se instala el paquete `mysql-server` desde los repositorios oficiales de Ubuntu, que incluye MySQL 8.x.

```bash
sudo apt install mysql-server -y
```

**Evidencia:**

> _Insertar captura de pantalla aquí_

---

### 3. Verificación del servicio

Una vez instalado, se verifica que el servicio `mysql` esté activo y habilitado para iniciar automáticamente con el sistema.

```bash
sudo systemctl status mysql
sudo systemctl is-enabled mysql
```

**Resultado esperado:**

```
● mysql.service - MySQL Community Server
     Active: active (running)
```

**Evidencia:**

> _Insertar captura de pantalla aquí_

---

### 4. Hardening con `mysql_secure_installation`

Se ejecuta el script de seguridad que configura la contraseña del usuario `root`, elimina usuarios anónimos, deshabilita el acceso remoto de `root` y elimina la base de datos de prueba.

```bash
sudo mysql_secure_installation
```

**Opciones seleccionadas durante el proceso:**

| Opción | Valor elegido | Justificación |
|--------|---------------|---------------|
| Validate Password Plugin | Sí | Forzar contraseñas seguras en todos los usuarios |
| Password strength level | MEDIUM (1) | Equilibrio entre seguridad y usabilidad en entorno de laboratorio |
| Change root password | Sí | Establecer contraseña robusta para el usuario `root` |
| Remove anonymous users | Sí | Eliminar acceso no autenticado al SGBD |
| Disallow root login remotely | Sí | Restringir `root` solo a conexiones locales (`localhost`) |
| Remove test database | Sí | Eliminar la base de datos `test` que no tiene controles de acceso |
| Reload privilege tables | Sí | Aplicar los cambios inmediatamente sin reiniciar el servicio |

**Evidencia:**

> _Insertar captura de pantalla aquí_

---

### 5. Acceso inicial al cliente MySQL

Se verifica el acceso al cliente MySQL con el usuario `root` de forma local.

```bash
sudo mysql -u root -p
```

Una vez dentro, se comprueba la versión instalada:

```sql
SELECT VERSION();
SHOW DATABASES;
```

**Resultado esperado:**

```
+-----------+
| VERSION() |
+-----------+
| 8.x.xx    |
+-----------+

+--------------------+
| Database           |
+--------------------+
| information_schema |
| mysql              |
| performance_schema |
| sys                |
+--------------------+
```

**Evidencia:**

> _Insertar captura de pantalla aquí_

---

### 6. Comandos de gestión del servicio

Se documentan los comandos esenciales para el control del servicio MySQL mediante `systemctl`.

```bash
# Iniciar el servicio
sudo systemctl start mysql

# Detener el servicio
sudo systemctl stop mysql

# Reiniciar el servicio
sudo systemctl restart mysql

# Recargar configuración sin reiniciar
sudo systemctl reload mysql

# Ver estado detallado
sudo systemctl status mysql

# Habilitar inicio automático al arrancar el sistema
sudo systemctl enable mysql

# Deshabilitar inicio automático
sudo systemctl disable mysql
```

**Evidencia de start/stop:**

> _Insertar captura de pantalla aquí_

---

## Localización de archivos importantes

Tras la instalación, se identifican los archivos y directorios clave del SGBD:

| Archivo / Directorio | Ruta | Propósito |
|----------------------|------|-----------|
| Archivo de configuración principal | `/etc/mysql/mysql.conf.d/mysqld.cnf` | Parámetros del servidor |
| Directorio de datos | `/var/lib/mysql/` | Almacenamiento físico de bases de datos |
| Log de errores | `/var/log/mysql/error.log` | Registro de errores e información del servidor |
| Socket Unix | `/var/run/mysqld/mysqld.sock` | Comunicación local entre cliente y servidor |
| Binario del servidor | `/usr/sbin/mysqld` | Ejecutable principal del proceso servidor |
| Binario del cliente | `/usr/bin/mysql` | Cliente de línea de comandos |

**Comando para verificar:**

```bash
sudo ls -lh /var/lib/mysql/
sudo cat /var/log/mysql/error.log | tail -20
```

**Evidencia:**

> _Insertar captura de pantalla aquí_

---

## Resultados

| Verificación | Resultado |
|--------------|-----------|
| MySQL instalado correctamente | [ ] Sí / [ ] No |
| Servicio activo (`active (running)`) | [ ] Sí / [ ] No |
| Servicio habilitado al inicio del sistema | [ ] Sí / [ ] No |
| `mysql_secure_installation` completado | [ ] Sí / [ ] No |
| Acceso con `root` verificado | [ ] Sí / [ ] No |
| Archivos importantes localizados | [ ] Sí / [ ] No |
| Script `install-mysql.sh` ejecutado sin errores | [ ] Sí / [ ] No |

---

## Problemas encontrados y soluciones

| Problema | Causa | Solución aplicada |
|----------|-------|-------------------|
| _(registrar aquí cualquier error ocurrido durante la práctica)_ | | |

---

## Conclusiones

> _Redactar aquí las conclusiones personales de la práctica: qué se aprendió, qué dificultades se encontraron y cómo se relaciona la instalación con el rol del DBA._

---

## Referencias

- MySQL 8.x Reference Manual — Installation on Linux: [https://dev.mysql.com/doc/refman/8.0/en/linux-installation.html](https://dev.mysql.com/doc/refman/8.0/en/linux-installation.html)
- Ubuntu Server Guide: [https://ubuntu.com/server/docs](https://ubuntu.com/server/docs)