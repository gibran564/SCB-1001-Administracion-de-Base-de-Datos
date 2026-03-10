# Práctica 14 — Guía de cifrado en tránsito (TLS)

## Introducción
Proteger la información en tránsito evita exposición de credenciales y datos sensibles durante la comunicación cliente-servidor.

## Marco teórico
TLS cifra el canal de red entre cliente y MySQL. La validación de versión/cifrado negociado confirma que la conexión es segura.

## Objetivo
Verificar configuración TLS del servidor y comprobar una conexión cifrada.

## Material de apoyo
- Script: `scripts/verificar-tls.sql`

## Pasos de la práctica
1. Consultar variables TLS en el servidor.
2. Conectar cliente forzando TLS.
3. Confirmar `Ssl_version` y `Ssl_cipher`.
4. Registrar resultados de cumplimiento.

## Evidencias
- Capturas de variables y estado SSL.
- Conclusión de seguridad en tránsito.
