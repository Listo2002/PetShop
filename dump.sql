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
    categoria ENUM('Perros', 'Gatos', 'Aves', 'Peces y Reptiles') NOT NULL,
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
('Perros', 'Alimentos, juguetes y accesorios para perros', 'si'),
('Gatos', 'Alimentos, rascadores y accesorios para gatos', 'si'),
('Aves', 'Jaulas, mixturas y accesorios para aves', 'si'),
('Peces y Reptiles', 'Acuarios, terrarios y alimentación especializada', 'si');

-- Datos iniciales: productos (20 productos)
INSERT INTO productos (nombre, descripcion, precio, stock, categoria, imagen_url, destacado, proveedor) VALUES
('Pienso Premium Adulto 15kg', 'Alimento seco completo para perros adultos de razas medianas y grandes', 45.99, 50, 'Perros', 'https://fakestoreapi.com/img/81Zt42ioCgL._AC_SX679_.jpg', 'si', 'Royal Canin'),
('Collar Antiparasitario Seresto', 'Protección contra pulgas y garrapatas hasta 8 meses para perros', 35.50, 120, 'Perros', 'https://fakestoreapi.com/img/61IBBVJvSDL._AC_SY879_.jpg', 'si', 'Bayer'),
('Correa Extensible Flexi 5m', 'Correa retráctil resistente para perros de hasta 25kg', 18.00, 30, 'Perros', 'https://fakestoreapi.com/img/81QpkIctqPL._AC_SX679_.jpg', 'si', 'Flexi'),
('Cama Ortopédica Grande', 'Cama viscoelástica para aliviar articulaciones de perros mayores', 65.00, 45, 'Perros', 'https://fakestoreapi.com/img/81Zt42ioCgL._AC_SX679_.jpg', 'no', 'Trixie'),
('Juguete Kong Classic', 'Juguete de caucho resistente para rellenar con premios', 12.00, 80, 'Perros', 'https://fakestoreapi.com/img/61IBBVJvSDL._AC_SY879_.jpg', 'no', 'Kong'),
('Champú Avena Calmante', 'Champú especial para perros con piel sensible o alergias', 9.50, 150, 'Perros', 'https://fakestoreapi.com/img/81QpkIctqPL._AC_SX679_.jpg', 'no', 'Artero'),
('Pienso Gatos Esterilizados 10kg', 'Control de peso y salud urinaria para gatos esterilizados', 39.99, 200, 'Gatos', 'https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_.jpg', 'si', 'Purina Pro Plan'),
('Arena Aglomerante Lavanda 8L', 'Arena de bentonita con alto poder de absorción y olor a lavanda', 14.50, 100, 'Gatos', 'https://fakestoreapi.com/img/71YXzeOuslL._AC_UY879_.jpg', 'si', 'Sanicat'),
('Rascador Árbol 120cm', 'Torre rascador con plataformas y cueva para descanso', 85.00, 20, 'Gatos', 'https://fakestoreapi.com/img/81XH0e8fefL._AC_UY879_.jpg', 'no', 'Trixie'),
('Fuente de Agua Automática', 'Bebedero de flujo continuo con filtro de carbón activo', 28.00, 80, 'Gatos', 'https://fakestoreapi.com/img/71z3kpMAYsL._AC_UY879_.jpg', 'si', 'Catit'),
('Juguete Caña con Plumas', 'Caña extensible interactiva para estimular el instinto de caza', 5.50, 60, 'Gatos', 'https://fakestoreapi.com/img/71HblAHs5xL._AC_UY879_-2.jpg', 'no', 'Zolia'),
('Snacks Dentales con Salmón', 'Premios crujientes para ayudar a limpiar los dientes del gato', 3.00, 120, 'Gatos', 'https://fakestoreapi.com/img/71pWzhdJNwL._AC_UL640_QL65_ML3_.jpg', 'no', 'Whiskas'),
('Mixtura Canarios 5kg', 'Mezcla equilibrada de semillas para canarios de canto y color', 12.50, 40, 'Aves', 'https://fakestoreapi.com/img/61sbMiUnoGL._AC_UL640_QL65_ML3_.jpg', 'si', 'Versele-Laga'),
('Jaula Amplia para Agapornis', 'Jaula metálica con accesorios y bandeja extraíble', 45.00, 25, 'Aves', 'https://fakestoreapi.com/img/51Y5NI-I5jL._AC_UX679_.jpg', 'si', 'Voltrega'),
('Hueso de Jibia Nutritivo', 'Suplemento de calcio natural para picos y plumaje sano', 2.50, 50, 'Aves', 'https://fakestoreapi.com/img/81XH0e8fefL._AC_UY879_.jpg', 'no', 'Vitakraft'),
('Acuario LED 60 Litros', 'Kit completo de acuario con filtro interno y luz LED día/noche', 110.00, 15, 'Peces y Reptiles', 'https://fakestoreapi.com/img/81Zt42ioCgL._AC_SX679_.jpg', 'si', 'Tetra'),
('Alimento Escamas Peces Tropicales', 'Comida diaria en escamas flotantes y hundibles', 8.50, 70, 'Peces y Reptiles', 'https://fakestoreapi.com/img/61IBBVJvSDL._AC_SY879_.jpg', 'no', 'TetraMin'),
('Manta Térmica Reptiles 14W', 'Fuente de calor para fondo de terrarios de reptiles', 22.00, 80, 'Peces y Reptiles', 'https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_.jpg', 'no', 'Exo Terra'),
('Lámpara UVB Desértica', 'Luz especializada para sintetizar vitamina D3 en reptiles', 18.00, 100, 'Peces y Reptiles', 'https://fakestoreapi.com/img/71YXzeOuslL._AC_UY879_.jpg', 'no', 'Exo Terra'),
('Filtro Mochila Cascada', 'Filtro externo para acuarios pequeños y medianos, fácil limpieza', 25.00, 60, 'Peces y Reptiles', 'https://fakestoreapi.com/img/81XH0e8fefL._AC_UY879_.jpg', 'no', 'Aquaclear');

-- Usuario admin por defecto (password: admin123 -> $2y$10$B00aE3.bBq7fH1C6bS/wI.eLgW/Gxg/zMhF./a2s30N4r7sM.sY9C)
INSERT INTO usuarios (nombre_usuario, email, password, nombre, apellidos, telefono, direccion, rol) VALUES
('admin', 'admin@petshop.com', '$2y$10$B00aE3.bBq7fH1C6bS/wI.eLgW/Gxg/zMhF./a2s30N4r7sM.sY9C', 'Administrador', 'Sistema', '123456789', 'Calle Principal 1', 'admin');
