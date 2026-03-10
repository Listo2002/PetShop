CREATE DATABASE IF NOT EXISTS techshop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE techshop;

-- Tabla: usuarios
CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_usuario VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    direccion TEXT,
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
    activo TINYINT(1) DEFAULT 1,
    rol ENUM('admin', 'vendedor', 'cliente') DEFAULT 'cliente'
);

-- Tabla: categorias
CREATE TABLE IF NOT EXISTS categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    descripcion TEXT,
    icono VARCHAR(50),
    orden INT DEFAULT 0,
    activa ENUM('si', 'no') DEFAULT 'si',
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    padre_id INT DEFAULT NULL,
    FOREIGN KEY (padre_id) REFERENCES categorias(id) ON DELETE SET NULL
);

-- Tabla: productos
CREATE TABLE IF NOT EXISTS productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    categoria ENUM('Electronica', 'Ropa', 'Hogar') NOT NULL,
    imagen_url VARCHAR(255),
    fecha_alta DATETIME DEFAULT CURRENT_TIMESTAMP,
    destacado ENUM('si', 'no') DEFAULT 'no',
    proveedor VARCHAR(100)
);

-- Tabla: pedidos
CREATE TABLE IF NOT EXISTS pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    fecha_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(10, 2) NOT NULL,
    estado ENUM('Pendiente', 'Enviado', 'Entregado') DEFAULT 'Pendiente',
    direccion_envio TEXT NOT NULL,
    notas TEXT,
    num_items INT NOT NULL,
    impuesto DECIMAL(10, 2) DEFAULT 0.00,
    descuento DECIMAL(10, 2) DEFAULT 0.00,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id) ON DELETE CASCADE
);

-- Datos iniciales: categorias (solo para estructura si hiciera falta luego)
INSERT INTO categorias (nombre, descripcion, activa) VALUES
('Electronica', 'Dispositivos, accesorios y gadgets tecnológicos', 'si'),
('Ropa', 'Prendas de vestir, calzado y complementos de moda', 'si'),
('Hogar', 'Artículos y pequeños electrodomésticos para el hogar', 'si');


-- Datos iniciales: productos (20 productos)
INSERT INTO productos (nombre, descripcion, precio, stock, categoria, imagen_url, destacado, proveedor) VALUES
('Smartphone Galaxy', 'Teléfono inteligente de última generación', 599.99, 50, 'Electronica', 'https://fakestoreapi.com/img/81Zt42ioCgL._AC_SX679_.jpg', 'si', 'Samsung'),
('Auriculares Inalámbricos', 'Auriculares Bluetooth con cancelación de ruido', 89.50, 120, 'Electronica', 'https://fakestoreapi.com/img/61IBBVJvSDL._AC_SY879_.jpg', 'si', 'Sony'),
('Portátil Pro', 'Ordenador portátil para profesionales', 1200.00, 30, 'Electronica', 'https://fakestoreapi.com/img/81QpkIctqPL._AC_SX679_.jpg', 'si', 'Dell'),
('Monitor 4K', 'Monitor Ultra HD de 27 pulgadas', 350.00, 45, 'Electronica', 'https://fakestoreapi.com/img/81Zt42ioCgL._AC_SX679_.jpg', 'no', 'LG'),
('Teclado Mecánico', 'Teclado retroiluminado RGB', 75.00, 80, 'Electronica', 'https://fakestoreapi.com/img/61IBBVJvSDL._AC_SY879_.jpg', 'no', 'Logitech'),
('Ratón Gaming', 'Ratón óptico de alta precisión', 40.00, 150, 'Electronica', 'https://fakestoreapi.com/img/81QpkIctqPL._AC_SX679_.jpg', 'no', 'Razer'),
('Camiseta Algodón Blanca', 'Camiseta básica cómoda', 15.99, 200, 'Ropa', 'https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_.jpg', 'si', 'Basic Wear'),
('Pantalones Vaqueros', 'Vaqueros clásicos azules', 45.00, 100, 'Ropa', 'https://fakestoreapi.com/img/71YXzeOuslL._AC_UY879_.jpg', 'si', 'Levis'),
('Chaqueta de Cuero', 'Chaqueta de cuero auténtico', 120.00, 20, 'Ropa', 'https://fakestoreapi.com/img/81XH0e8fefL._AC_UY879_.jpg', 'no', 'Leather Co.'),
('Zapatillas Deportivas', 'Zapatillas para running', 65.00, 80, 'Ropa', 'https://fakestoreapi.com/img/71z3kpMAYsL._AC_UY879_.jpg', 'si', 'Nike'),
('Sudadera con Capucha', 'Sudadera cálida para invierno', 35.00, 60, 'Ropa', 'https://fakestoreapi.com/img/71HblAHs5xL._AC_UY879_-2.jpg', 'no', 'Champion'),
('Gafas de Sol', 'Gafas de sol polarizadas', 25.00, 120, 'Ropa', 'https://fakestoreapi.com/img/71pWzhdJNwL._AC_UL640_QL65_ML3_.jpg', 'no', 'RayBan'),
('Reloj Inteligente', 'Smartwatch con monitor de ritmo cardíaco', 150.00, 40, 'Electronica', 'https://fakestoreapi.com/img/61sbMiUnoGL._AC_UL640_QL65_ML3_.jpg', 'si', 'Apple'),
('Cafetera Espresso', 'Cafetera de bomba tradicional', 85.00, 25, 'Hogar', 'https://fakestoreapi.com/img/51Y5NI-I5jL._AC_UX679_.jpg', 'si', 'DeLonghi'),
('Batidora de Vaso', 'Batidora multifunción 1000W', 45.00, 50, 'Hogar', 'https://fakestoreapi.com/img/81XH0e8fefL._AC_UY879_.jpg', 'no', 'Braun'),
('Aspiradora Robot', 'Robot aspirador inteligente', 220.00, 15, 'Hogar', 'https://fakestoreapi.com/img/81Zt42ioCgL._AC_SX679_.jpg', 'si', 'iRobot'),
('Lámpara de Mesa', 'Lámpara LED regulable', 30.00, 70, 'Hogar', 'https://fakestoreapi.com/img/61IBBVJvSDL._AC_SY879_.jpg', 'no', 'Philips'),
('Juego de Sábanas', 'Sábanas 100% algodón', 40.00, 80, 'Hogar', 'https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_.jpg', 'no', 'Home Tex'),
('Cojines Decorativos', 'Pack de 2 cojines estampados', 20.00, 100, 'Hogar', 'https://fakestoreapi.com/img/71YXzeOuslL._AC_UY879_.jpg', 'no', 'Ikea'),
('Sartén Antiadherente', 'Sartén de 24cm resistente', 25.00, 60, 'Hogar', 'https://fakestoreapi.com/img/81XH0e8fefL._AC_UY879_.jpg', 'no', 'Tefal');


-- Usuario admin por defecto (password: admin123 -> $2y$10$B00aE3.bBq7fH1C6bS/wI.eLgW/Gxg/zMhF./a2s30N4r7sM.sY9C)
INSERT INTO usuarios (nombre_usuario, email, password, nombre, apellidos, telefono, direccion, rol) VALUES
('admin', 'admin@techshop.com', '$2y$10$B00aE3.bBq7fH1C6bS/wI.eLgW/Gxg/zMhF./a2s30N4r7sM.sY9C', 'Administrador', 'Sistema', '123456789', 'Calle Principal 1', 'admin');
