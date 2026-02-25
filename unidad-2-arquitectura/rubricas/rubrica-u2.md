# Rúbrica de Evaluación — Unidad 2

**Asignatura:** Administración de Base de Datos — SCB-1001
**Unidad:** 2 — Arquitectura e instalación del SGBD
**Modalidad de trabajo:** Individual

---

## Escala de calificación

| Nivel | Puntos | Descripción |
|-------|--------|-------------|
| Excelente | 4 | Cumple todos los indicadores del criterio, sin errores y con evidencia clara |
| Satisfactorio | 3 | Cumple la mayoría de los indicadores con errores menores o sin justificación completa |
| En proceso | 2 | Cumple parcialmente los indicadores; falta evidencia o hay errores significativos |
| Insuficiente | 1 | No cumple los indicadores o el entregable está ausente |

---

## Práctica 1 — Instalación de MySQL en Ubuntu Server

**Ponderación:** 25% de la unidad

| Criterio | Excelente (4) | Satisfactorio (3) | En proceso (2) | Insuficiente (1) | Puntaje obtenido |
|----------|---------------|-------------------|----------------|------------------|-----------------|
| **Instalación funcional** | MySQL instalado, servicio `active (running)` y habilitado con `systemctl enable`; `mysql_secure_installation` completado en todas sus opciones | Instalado y funcional; `mysql_secure_installation` completado parcialmente | Instalado con errores menores; servicio activo pero sin hardening | No logra instalación funcional o el servicio no arranca | / 4 |
| **Script `install-mysql.sh`** | Script reproducible con manejo de errores (`set -euo pipefail`), verificaciones previas (root, conexión, instalación existente) y salida con colores informativa | Script funcional que instala MySQL correctamente sin validaciones adicionales | Script que ejecuta los comandos básicos sin manejo de errores | No entrega el script o no es funcional | / 4 |
| **Reporte documentado** | Reporte con todos los pasos, capturas de cada etapa, tabla de archivos localizados y tabla de resultados completada | Reporte completo con pasos documentados pero sin alguna captura de pantalla | Reporte con pasos parciales o capturas insuficientes | Sin reporte o reporte con menos de la mitad de los pasos | / 4 |
| **Identificación de archivos** | Localiza y describe correctamente los 6 archivos/directorios clave: `mysqld.cnf`, `/var/lib/mysql/`, `error.log`, socket, binario del servidor y del cliente | Localiza 4-5 archivos correctamente | Localiza 2-3 archivos con descripción incompleta | Localiza menos de 2 archivos o no los describe | / 4 |

**Subtotal Práctica 1:** \_\_\_ / 16

---

## Práctica 2 — Estructura de memoria de la instancia

**Ponderación:** 20% de la unidad

| Criterio | Excelente (4) | Satisfactorio (3) | En proceso (2) | Insuficiente (1) | Puntaje obtenido |
|----------|---------------|-------------------|----------------|------------------|-----------------|
| **Identificación de componentes** | Identifica y describe correctamente: InnoDB Buffer Pool, Log Buffer, Connection Pool y proceso `mysqld`; explica el rol de cada uno | Identifica correctamente 3 de los 4 componentes con descripción adecuada | Identifica 2 componentes con descripción superficial | Identifica menos de 2 componentes o las descripciones son incorrectas | / 4 |
| **Análisis con `SHOW ENGINE INNODB STATUS`** | Ejecuta el comando, captura la salida e interpreta correctamente la sección de memoria (buffer pool pages, free buffers, database pages) | Ejecuta el comando y captura la salida sin interpretación detallada | Ejecuta el comando sin analizar la salida | No ejecuta el comando o no incluye evidencia | / 4 |
| **Diagrama de arquitectura** | Diagrama claro que muestra la relación entre memoria, procesos y estructura física en disco | Diagrama presente que muestra los componentes principales | Diagrama incompleto o con errores conceptuales | Sin diagrama | / 4 |

**Subtotal Práctica 2:** \_\_\_ / 12

---

## Práctica 3 — Estructura física y archivos del SGBD

**Ponderación:** 20% de la unidad

| Criterio | Excelente (4) | Satisfactorio (3) | En proceso (2) | Insuficiente (1) | Puntaje obtenido |
|----------|---------------|-------------------|----------------|------------------|-----------------|
| **Localización de archivos físicos** | Localiza y documenta correctamente los 6 tipos de archivos: `.ibd`, `mysqld.cnf`, `error.log`, binary logs, undo logs y socket | Localiza 4-5 tipos de archivos con descripción correcta | Localiza 2-3 tipos de archivos | Localiza menos de 2 tipos o las rutas son incorrectas | / 4 |
| **Descripción del propósito** | Explica con precisión el propósito de cada archivo y su relación con las operaciones del SGBD (transacciones, replicación, recuperación) | Describe el propósito general de cada archivo sin relacionarlo con operaciones específicas | Descripción superficial o incompleta | Sin descripción o descripciones incorrectas | / 4 |
| **Evidencia de comandos ejecutados** | Incluye capturas de `ls -lh /var/lib/mysql/` y `tail -20 /var/log/mysql/error.log` con análisis de la salida | Incluye capturas sin análisis | Solo incluye una de las dos capturas | Sin evidencia de comandos ejecutados | / 4 |

**Subtotal Práctica 3:** \_\_\_ / 12

---

## Práctica 4 — Configuración y comandos de alta y baja

**Ponderación:** 20% de la unidad

| Criterio | Excelente (4) | Satisfactorio (3) | En proceso (2) | Insuficiente (1) | Puntaje obtenido |
|----------|---------------|-------------------|----------------|------------------|-----------------|
| **Modificación de `my.cnf`** | Configura mínimo 5 parámetros (`datadir`, `port`, `innodb_buffer_pool_size`, `log_error`, `log_bin`) con justificación de cada valor elegido | Configura 3-4 parámetros con justificación parcial | Configura 1-2 parámetros sin justificación | No modifica el archivo de configuración |  / 4 |
| **Comandos de gestión documentados** | Documenta y demuestra con capturas los 6 comandos: `start`, `stop`, `restart`, `reload`, `status` y `enable/disable` | Documenta y demuestra 4-5 comandos | Documenta los comandos sin demostración práctica | Menos de 4 comandos documentados | / 4 |
| **Script `start-stop.sh`** | Script funcional que incluye start, stop, restart y verificación de estado con mensajes claros | Script funcional con los comandos básicos | Script con los comandos sin verificación de estado | No entrega el script | / 4 |

**Subtotal Práctica 4:** \_\_\_ / 12

---

## Mini-proyecto U2 — Servidor MySQL de la organización simulada

**Ponderación:** 15% de la unidad

| Criterio | Excelente (4) | Satisfactorio (3) | En proceso (2) | Insuficiente (1) | Puntaje obtenido |
|----------|---------------|-------------------|----------------|------------------|-----------------|
| **Instalación funcional del servidor** | Servidor MySQL activo, asegurado con `mysql_secure_installation` completo y accesible localmente con usuario `root` | Servidor funcional con hardening parcial | Servidor instalado sin hardening | No logra instalación o el servidor no arranca | / 4 |
| **Archivo `my.cnf` personalizado** | `my.cnf` con mínimo 6 parámetros configurados, cada uno con comentario que justifica el valor elegido en el contexto de la organización | `my.cnf` con 4-5 parámetros configurados sin justificación completa | `my.cnf` con 1-3 cambios sin comentarios | `my.cnf` sin modificaciones (configuración por defecto) | / 4 |
| **Script reproducible** | `install-mysql.sh` ejecutable en una instancia limpia de Ubuntu Server 22.04, sin errores, con verificaciones previas y salida informativa | Script funcional sin verificaciones adicionales | Script que ejecuta los pasos básicos sin validación | Script no entregado o no funcional | / 4 |
| **Reporte de la organización** | Reporte que describe la organización elegida, justifica cada decisión de configuración del `my.cnf` en función de los requerimientos de la organización e incluye capturas del servidor en funcionamiento | Reporte completo sin justificación orientada a la organización | Reporte con instalación documentada sin contexto organizacional | Sin reporte | / 4 |

**Subtotal Mini-proyecto:** \_\_\_ / 16

---

## Resumen de calificación

| Componente | Puntaje máximo | Puntaje obtenido | Porcentaje |
|------------|---------------|-----------------|------------|
| Práctica 1 — Instalación de MySQL | 16 | \_\_\_ | \_\_\_ % |
| Práctica 2 — Estructura de memoria | 12 | \_\_\_ | \_\_\_ % |
| Práctica 3 — Archivos del SGBD | 12 | \_\_\_ | \_\_\_ % |
| Práctica 4 — Configuración y comandos | 12 | \_\_\_ | \_\_\_ % |
| Mini-proyecto U2 | 16 | \_\_\_ | \_\_\_ % |
| **Total Unidad 2** | **68** | **\_\_\_** | **\_\_\_ %** |

---

## Observaciones del evaluador

```
___________________________________________________________________________

___________________________________________________________________________

___________________________________________________________________________
```

**Firma del evaluador:** ___________________________ **Fecha:** _______________

---

[← Volver al README de la unidad](../README.md) | [← Volver al README principal](../../README.md)