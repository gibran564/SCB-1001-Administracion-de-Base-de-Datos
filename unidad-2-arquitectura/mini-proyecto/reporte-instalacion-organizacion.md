# Mini-proyecto U2 — Servidor MySQL para organización simulada

## Contexto
Organización académica con carga transaccional moderada para control escolar.

## Decisiones principales
- Motor InnoDB para integridad y transacciones ACID.
- `innodb_buffer_pool_size` ajustado al 50% de RAM disponible del servidor.
- `log_bin` habilitado para recuperación punto en tiempo y preparación de replicación.
- Zona horaria institucional definida para coherencia de auditoría.

## Validación
1. Servicio activo al arranque (`systemctl enable mysql`).
2. Conectividad local probada con `mysql -uroot -p`.
3. Hardening básico aplicado con `mysql_secure_installation`.
