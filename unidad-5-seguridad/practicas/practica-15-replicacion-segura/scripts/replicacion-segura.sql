CREATE USER IF NOT EXISTS 'replica_user'@'10.%' IDENTIFIED BY 'ReplicaPassw0rd!';
GRANT REPLICATION SLAVE, REPLICATION CLIENT ON *.* TO 'replica_user'@'10.%';
FLUSH PRIVILEGES;

-- En la réplica (ajustar host/credenciales reales):
-- CHANGE REPLICATION SOURCE TO
--   SOURCE_HOST='10.0.0.10',
--   SOURCE_USER='replica_user',
--   SOURCE_PASSWORD='ReplicaPassw0rd!',
--   SOURCE_AUTO_POSITION=1,
--   SOURCE_SSL=1;
