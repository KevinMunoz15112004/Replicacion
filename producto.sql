CREATE DATABASE IF NOT EXISTS productosdb;
USE productosdb;

-- Crear la tabla productos
CREATE TABLE IF NOT EXISTS productos (
  id INT PRIMARY KEY,
  nombre VARCHAR(100),
  categoria VARCHAR(50),
  precio DECIMAL(10,2),
  stock INT
);

-- Insertar datos de ejemplo
INSERT INTO productos (id, nombre, categoria, precio, stock) VALUES
(1, 'Laptop Lenovo IdeaPad 3', 'Tecnología', 799.99, 12),
(2, 'Mouse Logitech M185', 'Accesorios', 19.90, 50),
(3, 'Teclado Mecánico Redragon', 'Accesorios', 45.50, 25),
(4, 'Monitor LG 24MP400', 'Tecnología', 129.00, 18),
(5, 'Impresora HP DeskJet 2135', 'Oficina', 89.99, 10),
(6, 'Silla Ergonómica', 'Muebles', 150.00, 5),
(7, 'Router TP-Link Archer C6', 'Redes', 49.99, 20),
(8, 'Disco Duro Externo 1TB', 'Almacenamiento', 59.00, 30),
(9, 'Memoria USB 64GB', 'Almacenamiento', 12.50, 100),
(10, 'Cámara Web Logitech C270', 'Accesorios', 39.90, 22),
(11, 'Audífonos JBL Tune 500', 'Audio', 29.99, 40),
(12, 'Smartphone Samsung A14', 'Telefonía', 189.00, 17),
(13, 'Tablet Lenovo M10', 'Tecnología', 169.99, 8),
(14, 'Cargador USB-C', 'Accesorios', 11.90, 60),
(15, 'Hub USB 4 Puertos', 'Accesorios', 15.00, 35),
(16, 'Proyector Epson X05', 'Tecnología', 450.00, 4),
(17, 'Lámpara LED de Escritorio', 'Iluminación', 22.00, 15),
(18, 'Switch TP-Link 8 Puertos', 'Redes', 35.00, 10),
(19, 'SSD Kingston 480GB', 'Almacenamiento', 49.90, 12),
(20, 'Cinta de Embalaje 5cm x 100m', 'Papelería', 2.50, 200),
(21, 'Papel A4 Resma 500 hojas', 'Papelería', 6.80, 150),
(22, 'Toner HP 85A', 'Oficina', 55.00, 6),
(23, 'Extensión Eléctrica 6 tomas', 'Electricidad', 18.90, 22),
(24, 'Mousepad Gamer XL', 'Accesorios', 10.99, 45),
(25, 'Mochila Targus para Laptop', 'Accesorios', 39.00, 19),
(26, 'Webcam Full HD Aukey', 'Accesorios', 33.00, 13),
(27, 'Ventilador de Escritorio', 'Electrodomésticos', 29.00, 10),
(28, 'Batería Externa 10000mAh', 'Accesorios', 25.50, 18),
(29, 'Licencia Windows 11 Pro', 'Software', 110.00, 5),
(30, 'Licencia Office 365 Personal', 'Software', 69.99, 7);