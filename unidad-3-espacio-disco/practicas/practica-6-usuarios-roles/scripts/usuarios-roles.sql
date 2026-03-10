CREATE ROLE IF NOT EXISTS rol_captura;
GRANT SELECT, INSERT, UPDATE ON escolar_admin.* TO rol_captura;

CREATE USER IF NOT EXISTS 'captura_app'@'%' IDENTIFIED BY 'Cambiar_123!';
GRANT rol_captura TO 'captura_app'@'%';
SET DEFAULT ROLE rol_captura TO 'captura_app'@'%';
