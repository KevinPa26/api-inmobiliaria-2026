DROP DATABASE IF EXISTS alquileresbdmod;
CREATE DATABASE alquileresbdmod;
USE alquileresbdmod;

SET FOREIGN_KEY_CHECKS=0;

-- =====================
-- TABLAS
-- =====================

CREATE TABLE usuario (
  id_usuario INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  contrasena_hash VARCHAR(255) NOT NULL,
  rol ENUM('administrador','empleado') NOT NULL
) ENGINE=InnoDB;

CREATE TABLE propietario (
  id_propietario INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  apellido VARCHAR(100) NOT NULL,
  dni VARCHAR(20) NOT NULL UNIQUE,
  telefono VARCHAR(20),
  direccion VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE inquilino (
  id_inquilino INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  apellido VARCHAR(100) NOT NULL,
  dni VARCHAR(20) NOT NULL UNIQUE,
  telefono VARCHAR(20),
  direccion VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE inmueble (
  id_inmueble INT AUTO_INCREMENT PRIMARY KEY,
  id_propietario INT NOT NULL,
  direccion VARCHAR(255) NOT NULL,
  tipo ENUM('Casa','Departamento','Local de negocio') DEFAULT NULL,
  estado ENUM('disponible','suspendido') DEFAULT 'disponible'
) ENGINE=InnoDB;

CREATE TABLE imagenes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  InmuebleId INT NOT NULL,
  url VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE contrato (
  id_contrato INT AUTO_INCREMENT PRIMARY KEY,
  id_inquilino INT NOT NULL,
  id_inmueble INT NOT NULL,
  monto_mensual DECIMAL(10,2) NOT NULL,
  fecha_inicio DATE NOT NULL,
  fecha_fin DATE NOT NULL,
  creado_por INT,
  terminado_por INT
) ENGINE=InnoDB;

CREATE TABLE pago (
  id_pago INT AUTO_INCREMENT PRIMARY KEY,
  id_contrato INT NOT NULL,
  fecha_pago DATE NOT NULL,
  monto_pagado DECIMAL(10,2) NOT NULL,
  mes_correspondiente TINYINT NOT NULL,
  anio_correspondiente SMALLINT NOT NULL,
  estado ENUM('activo','anulado') DEFAULT 'activo',
  creado_por INT NOT NULL,
  anulado_por INT
) ENGINE=InnoDB;

-- =====================
-- DATOS
-- =====================

INSERT INTO usuario VALUES
(1,'Administrador','admin@example.com','hash','administrador'),
(2,'Empleado Pedro','pedro@example.com','hash456','empleado'),
(3,'Martin','martin@gmail.com','hash','empleado');

INSERT INTO propietario VALUES
(1,'Carlos','López','12345678A','555-1111','Av. Libertad 123'),
(2,'María','Gómez','87654321B','555-2222','Calle Sol 456');

INSERT INTO inquilino VALUES
(1,'Luis','Pérez','11223344C','555-3333','Av. Roca 789'),
(2,'Ana','Martínez','44332211D','555-4444','Calle Verde 101');

INSERT INTO inmueble VALUES
(1,1,'Calle Luna 12','Departamento','disponible'),
(2,1,'Av. Estrella 45','Casa','disponible'),
(3,2,'Calle Mar 9',NULL,'suspendido');

INSERT INTO contrato VALUES
(1,1,1,500,'2025-01-01','2025-12-31',1,NULL),
(2,2,3,750,'2025-02-01','2025-12-31',2,NULL);

INSERT INTO pago VALUES
(1,1,'2025-01-05',500,1,2025,'activo',2,NULL),
(2,1,'2025-02-05',500,2,2025,'activo',2,NULL);

-- =====================
-- RELACIONES (FK)
-- =====================

ALTER TABLE inmueble
ADD CONSTRAINT fk_inmueble_propietario
FOREIGN KEY (id_propietario) REFERENCES propietario(id_propietario);

ALTER TABLE imagenes
ADD CONSTRAINT fk_imagenes_inmueble
FOREIGN KEY (InmuebleId) REFERENCES inmueble(id_inmueble);

ALTER TABLE contrato
ADD CONSTRAINT fk_contrato_inquilino
FOREIGN KEY (id_inquilino) REFERENCES inquilino(id_inquilino),
ADD CONSTRAINT fk_contrato_inmueble
FOREIGN KEY (id_inmueble) REFERENCES inmueble(id_inmueble),
ADD CONSTRAINT fk_contrato_creado
FOREIGN KEY (creado_por) REFERENCES usuario(id_usuario),
ADD CONSTRAINT fk_contrato_terminado
FOREIGN KEY (terminado_por) REFERENCES usuario(id_usuario);

ALTER TABLE pago
ADD CONSTRAINT fk_pago_contrato
FOREIGN KEY (id_contrato) REFERENCES contrato(id_contrato),
ADD CONSTRAINT fk_pago_creado
FOREIGN KEY (creado_por) REFERENCES usuario(id_usuario),
ADD CONSTRAINT fk_pago_anulado
FOREIGN KEY (anulado_por) REFERENCES usuario(id_usuario);

SET FOREIGN_KEY_CHECKS=1;

-- =====================
-- DATOS
-- =====================

-- =====================
-- PROPIETARIOS FALTANTES
-- =====================
INSERT INTO propietario VALUES
(3,'nacho','torres','46041451','347777777','rivadavia1317'),
(4,'Bautista','Aranda','45402123','2664654530','san luis 123'),
(5,'Ricardo','Sánchez','22334455E','555-5555','Av. Colón 500'),
(6,'Elena','Rodríguez','66778899F','555-6666','Calle Belgrano 345'),
(7,'Jorge','Martínez','11223344G','555-7777','Ruta 20 Km 10'),
(8,'Patricia','Silva','55667788H','555-8888','Plaza Mayor 1A'),
(9,'Federico','Nuñez','99001122I','555-9999','El Bosque 15'),
(10,'Valeria','Rojas','33445566J','555-1010','Calle Nueva 50'),
(11,'Germán','Castro','77889900K','555-1112','Av. del Mar 808'),
(12,'Natalia','Paz','12312312L','555-1314','Rivadavia 1900'),
(13,'Omar','Vargas','45645645M','555-1516','Pje. Chaco 33'),
(14,'Brenda','Herrera','78978978N','555-1718','Las Flores 77');

-- =====================
-- INQUILINOS FALTANTES
-- =====================
INSERT INTO inquilino VALUES
(3,'nacho','grimaraez','45666777','3471404444','rivadavia342'),
(4,'Javier','Giménez','10112233G','555-7777','Pasaje Central 88'),
(5,'Sofia','Hernández','33445566H','555-8888','Boulevard Sur 1200'),
(6,'Diego','Castro','77889900I','555-9999','Av. del Parque 901'),
(7,'Mariana','Acosta','11221122J','555-2020','San Martín 456'),
(8,'Roberto','Benítez','33443344K','555-2122','La Pampa 10'),
(9,'Carla','Díaz','55665566L','555-2324','Salta 99'),
(10,'Emilio','Fernández','77887788M','555-2526','Jujuy 303'),
(11,'Laura','García','99009900N','555-2728','Mendoza 555'),
(12,'Andrés','Ibarra','12341234O','555-2930','Tucumán 100'),
(13,'Daniela','Juárez','56785678P','555-3132','Córdoba 220');

-- =====================
-- INMUEBLES FALTANTES
-- =====================
INSERT INTO inmueble VALUES
(4,2,'san luis 1','Casa','disponible'),
(5,1,'Calle Sol 101','Departamento','disponible'),
(6,2,'Av. Roca 205','Casa','suspendido'),
(7,5,'Local Centro 1','Local de negocio','disponible'),
(8,6,'Pje. Los Álamos 4','Departamento','disponible'),
(9,7,'Barrio Norte 15A','Casa','disponible'),
(10,8,'Av. Principal 300','Departamento','disponible'),
(11,9,'Fondo del Valle 5','Casa','suspendido'),
(12,10,'Centro Comercial P1','Local de negocio','disponible'),
(13,11,'Callejón Perdido 1','Departamento','disponible'),
(14,12,'Urbanización Sur 55','Casa','disponible');

-- =====================
-- CONTRATOS FALTANTES
-- =====================
INSERT INTO contrato VALUES
(7,1,3,100000,'2025-10-15','2025-10-23',NULL,NULL),
(8,4,7,1200,'2025-11-01','2026-10-31',1,NULL),
(9,5,8,650,'2025-10-15','2026-09-30',2,NULL),
(10,7,9,800,'2025-12-01','2026-11-30',1,NULL),
(11,9,10,450,'2025-10-20','2026-10-19',2,NULL),
(12,10,12,1500,'2025-11-15','2026-11-14',1,NULL);

-- =====================
-- PAGOS FALTANTES
-- =====================
INSERT INTO pago VALUES
(3,2,'2025-02-10',750,2,2025,'activo',1,NULL),
(4,9,'2025-10-15',650,10,2025,'activo',2,NULL),
(5,1,'2025-03-05',500,3,2025,'activo',2,NULL),
(6,2,'2025-03-10',750,3,2025,'activo',1,NULL),
(7,8,'2025-11-02',1200,11,2025,'activo',1,NULL),
(8,10,'2025-10-21',450,10,2025,'activo',2,NULL);