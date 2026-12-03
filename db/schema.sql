-- Customer Data Importer · esquema mínimo (MySQL 8+)
CREATE DATABASE IF NOT EXISTS customer_importer
    CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

USE customer_importer;

CREATE TABLE IF NOT EXISTS clientes (
    dni       CHAR(9)       NOT NULL,
    apellidos VARCHAR(100)  NOT NULL,
    cp        CHAR(5)       NULL,
    nombre    VARCHAR(80)   NULL,
    email     VARCHAR(254)  NULL,
    ciudad    VARCHAR(100)  NULL,
    PRIMARY KEY (dni)
);
