-- 1. Crear base de datos
CREATE DATABASE IF NOT EXISTS satori;
USE satori;

-- 2. Crear tabla con todas las columnas (incluyendo descripcion)
CREATE TABLE paginas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(255),
    descripcion VARCHAR(512) NULL,
    url VARCHAR(255),
    contenido TEXT
);

-- 3. Crear usuario y configurar privilegios
CREATE USER IF NOT EXISTS 'satori'@'localhost' IDENTIFIED BY 'Satori123$';

ALTER USER 'satori'@'localhost' 
    REQUIRE NONE 
    WITH MAX_QUERIES_PER_HOUR 0 
    MAX_CONNECTIONS_PER_HOUR 0 
    MAX_UPDATES_PER_HOUR 0 
    MAX_USER_CONNECTIONS 0;

GRANT ALL PRIVILEGES ON satori.* TO 'satori'@'localhost';

-- 4. Aplicar cambios
FLUSH PRIVILEGES;