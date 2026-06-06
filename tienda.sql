CREATE DATABASE tienda_online;
USE tienda_online;

--CREACION DE TABLAS

CREATE TABLE usuarios(
	id INT IDENTITY(1,1) PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL,
	email VARCHAR(150) NOT NULL UNIQUE,
	fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE productos(
	id INT IDENTITY(1,1) PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL,
	precio DECIMAL(10,2) NOT NULL,
	stock INT NOT NULL
);

CREATE TABLE categorias(
	id INT IDENTITY(1,1) PRIMARY KEY,
	nombre VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE pedidos(
	id INT IDENTITY(1,1) PRIMARY KEY,
	usuario_id INT NOT NULL,
	fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
	total DECIMAL(20,2) NOT NULL,
	FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
)

CREATE TABLE detalle_pedidos(
	id INT IDENTITY(1,1) PRIMARY KEY,
	pedido_id INT NOT NULL,
	producto_id INT NOT NULL,
	cantidad INT NOT NULL,
	precio_unitario DECIMAL(10,2) NOT NULL,
	FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
	FOREIGN KEY (producto_id) REFERENCES productos(id)
)


--SELECT PARA TENER LA INFO A LA MANO ANTE DE INSERTAR
SELECT * FROM usuarios;
SELECT * FROM productos;
SELECT * FROM categorias;
SELECT * FROM pedidos;
SELECT * FROM detalle_pedidos;

--INSERT DE DATOS

INSERT INTO usuarios(nombre, email) VALUES
('Sebas', 'sebas@gmail.com'),
('Camilo', 'cami@gmail.com'),
('Kevin', 'kevin@gmail.com'),
('Esteban', 'esteban@gmail.com'),
('Juan', 'juan@gmail.com')

INSERT INTO categorias(nombre) VALUES
('Tech'),
('Casa'),
('Ropa')

INSERT INTO productos(nombre, precio, stock) VALUES
('Laptop Lenovo', 3500.00, 15),
('Mouse Logitech', 80.00, 50),
('Teclado Redragon', 150.00, 30),
('Monitor Samsung', 900.00, 20),
('Webcam Logitech', 120.00, 25),
('Licuadora Oster', 250.00, 12),
('Cafetera Black+Decker', 180.00, 18),
('Camiseta Nike', 90.00, 40),
('Jean Levis', 180.00, 22),
('Chaqueta Adidas', 250.00, 15);

INSERT INTO pedidos(usuario_id, total) VALUES
(1, 3580.00),
(2, 1050.00),
(3, 240.00),
(4, 430.00),
(5, 900.00),
(1, 270.00),
(2, 3800.00),
(3, 180.00);

INSERT INTO detalle_pedidos(pedido_id, producto_id, cantidad, precio_unitario) VALUES
(1, 1, 1, 3500.00),
(1, 2, 1, 80.00),

(2, 4, 1, 900.00),
(2, 5, 1, 120.00),

(3, 2, 3, 80.00),

(4, 6, 1, 250.00),
(4, 7, 1, 180.00),

(5, 4, 1, 900.00),

(6, 8, 1, 90.00),
(6, 9, 1, 180.00),

(7, 1, 1, 3500.00),
(7, 3, 2, 150.00),

(8, 10, 1, 250.00);

--CONSULTAS
SELECT p.nombre, SUM(dp.cantidad) total_vendido
FROM detalle_pedidos dp
JOIN productos p ON dp.producto_id = p.id
GROUP BY p.nombre
ORDER BY total_vendido DESC;

SELECT 
    FORMAT(pe.fecha, 'yyyy-MM') AS mes,
    SUM(pe.total) AS total_ventas
FROM pedidos pe
GROUP BY FORMAT(pe.fecha, 'yyyy-MM')
ORDER BY mes;

SELECT 
    u.nombre,
    SUM(pe.total) AS total_gastado
FROM usuarios u
JOIN pedidos pe ON u.id = pe.usuario_id
GROUP BY u.nombre
HAVING SUM(pe.total) > 100;

SELECT 
    p.nombre
FROM productos p
LEFT JOIN detalle_pedidos dp ON p.id = dp.producto_id
WHERE dp.producto_id IS NULL;

ALTER TABLE productos
ADD categoria_id INT;

ALTER TABLE productos
ADD CONSTRAINT fk_categoria
FOREIGN KEY (categoria_id) REFERENCES categorias(id);


SELECT TOP 1
    c.nombre,
    SUM(dp.cantidad * dp.precio_unitario) AS ingresos
FROM detalle_pedidos dp
JOIN productos p ON dp.producto_id = p.id
JOIN categorias c ON p.categoria_id = c.id
GROUP BY c.nombre
ORDER BY ingresos DESC;
