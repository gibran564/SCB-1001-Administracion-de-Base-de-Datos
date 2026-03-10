CREATE ROLE IF NOT EXISTS rol_lectura, rol_captura;
GRANT SELECT ON escolar.* TO rol_lectura;
GRANT SELECT, INSERT, UPDATE ON escolar.* TO rol_captura;

CREATE USER IF NOT EXISTS 'capturista_u5'@'localhost' IDENTIFIED BY 'Passw0rdSeguro!';
GRANT rol_captura TO 'capturista_u5'@'localhost';
SET DEFAULT ROLE rol_captura TO 'capturista_u5'@'localhost';
