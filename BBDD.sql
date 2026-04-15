sudo mysql -u root -p

CREATE DATABASE satori;

USE satori;

CREATE TABLE paginas(
    id INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(255),
    url VARCHAR(255),
    contenido TEXT
);

