DROP SCHEMA IF EXISTS transporte_db_31902622037;

CREATE SCHEMA IF NOT EXISTS transporte_db_31902622037;
USE transporte_db_31902622037;

CREATE TABLE IF NOT EXISTS tipo_vehiculo_31902622037 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    capacidad VARCHAR(50),
    precio_km DECIMAL(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS vehiculo_31902622037 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50),
    placa VARCHAR(20) UNIQUE,
    imagen VARCHAR(255),
    descripcion TEXT,
    tipo_id INT NOT NULL,

    CONSTRAINT fk_tipo_vehiculo_31902622037
    FOREIGN KEY (tipo_id)
    REFERENCES tipo_vehiculo_31902622037(id)
);

CREATE TABLE IF NOT EXISTS cliente_31902622037 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    direccion VARCHAR(255),
    correo VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS servicio_31902622037 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    origen VARCHAR(255) NOT NULL,
    destino VARCHAR(255) NOT NULL,
    fecha_servicio DATE,
    kilometros DECIMAL(10,2),
    total DECIMAL(10,2),

    cliente_id INT NOT NULL,
    vehiculo_id INT NOT NULL,

    CONSTRAINT fk_servicio_cliente_31902622037
    FOREIGN KEY (cliente_id)
    REFERENCES cliente_31902622037(id),

    CONSTRAINT fk_servicio_vehiculo_31902622037
    FOREIGN KEY (vehiculo_id)
    REFERENCES vehiculo_31902622037(id)
);

INSERT INTO tipo_vehiculo_31902622037(nombre, capacidad, precio_km)
VALUES
('Camión Mudanza', '3.5 Ton', 13.00),
('Kia Ripio', '1.5 Ton', 10.00),
('Kia Edificios', '1 Ton', 10.00),
('Pickup Materiales', '1 Ton', 8.00),
('Camión Mercadería', '5 Ton', 15.00),
('Hino Pesado', '12 Ton', 18.00);

INSERT INTO vehiculo_31902622037
(marca, modelo, placa, imagen, descripcion, tipo_id)
VALUES
('JAC', '3.5 Ton', 'P123ABC', 'jac.jpg',
'Ideal para mudanzas', 1),

('KIA', '2008', 'P456DEF', 'kia2008.jpg',
'Ideal para extracción de basura y ripio', 2),

('KIA', '2013', 'P789GHI', 'kia2013.jpg',
'Ideal para mudanzas en edificios', 3),

('Toyota', 'Pickup', 'P321JKL', 'pickup.jpg',
'Ideal para traslado de materiales', 4),

('Isuzu', '5 Ton', 'P654MNO', 'izuzu.jpg',
'Ideal para traslado de mercadería', 5),

('Hino', '12 Ton', 'P987QRS', 'hino.jpg',
'Ideal para traslado pesado', 6);

INSERT INTO cliente_31902622037
(nombre, telefono, direccion, correo)
VALUES
('Juan Pérez', '50008888',
'Ciudad de Guatemala',
'juan@gmail.com'),

('María López', '26110100',
'Mixco',
'maria@gmail.com');

INSERT INTO servicio_31902622037
(origen, destino, fecha_servicio,
kilometros, total, cliente_id, vehiculo_id)
VALUES
('Zona 1', 'Zona 10',
'2026-05-28',
15,
195,
1,
1),

('Mixco', 'Villa Nueva',
'2026-05-29',
20,
200,
2,
2);

SELECT * FROM tipo_vehiculo_31902622037;
SELECT * FROM vehiculo_31902622037;
SELECT * FROM cliente_31902622037;
SELECT * FROM servicio_31902622037;