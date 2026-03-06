CREATE DATABASE IF NOT EXISTS petshop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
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
('Pienso Premium Adulto 15kg', 'Alimento seco completo para perros adultos de razas medianas y grandes', 45.99, 50, 'Perros', 'https://www.kiwoko.com/dw/image/v2/BDTJ_PRD/on/demandware.static/-/Sites-master-catalog-kiwoko/default/dw4c2f6a5b/images/pienso-perro/royal-canin-medium-adult-15kg.png', 'si', 'Royal Canin'),
('Collar Antiparasitario Seresto', 'Protección contra pulgas y garrapatas hasta 8 meses para perros', 35.50, 120, 'Perros', 'https://www.tiendanimal.es/on/demandware.static/-/Sites-tiendanimal-master/default/dw0b9d2a92/images/large/seresto-collar-antiparasitario-perros.jpg', 'si', 'Bayer'),
('Correa Extensible Flexi 5m', 'Correa retráctil resistente para perros de hasta 25kg', 18.00, 30, 'Perros', 'https://www.piensosraposo.es/1508-large_default/correa-extensible-flexi-new-neon-con-cinta-de-5-m.jpg', 'si', 'Flexi'),
('Cama Ortopédica Grande', 'Cama viscoelástica para aliviar articulaciones de perros mayores', 65.00, 45, 'Perros', 'https://www.zooplus.es/magazine/wp-content/uploads/2019/03/cama-ortopedica-perro.jpg', 'no', 'Trixie'),
('Juguete Kong Classic', 'Juguete de caucho resistente para rellenar con premios', 12.00, 80, 'Perros', 'https://www.kiwoko.com/dw/image/v2/BDTJ_PRD/on/demandware.static/-/Sites-master-catalog-kiwoko/default/dw9c7b4f82/images/juguetes-perro/kong-classic-rojo.png', 'no', 'Kong'),
('Champú Avena Calmante', 'Champú especial para perros con piel sensible o alergias', 9.50, 150, 'Perros', 'https://static.miscota.com/media/1/photos/products/052046/artero_champu_relax_250_ml_1_x1.jpg', 'no', 'Artero'),
('Pienso Gatos Esterilizados 10kg', 'Control de peso y salud urinaria para gatos esterilizados', 39.99, 200, 'Gatos', 'https://www.zooplus.es/magazine/wp-content/uploads/2021/06/pienso-gatos-esterilizados.jpg', 'si', 'Purina Pro Plan'),
('Arena Aglomerante Lavanda 8L', 'Arena de bentonita con alto poder de absorción y olor a lavanda', 14.50, 100, 'Gatos', 'https://www.sanicat.com/content/dam/sanicat/pim/es/products/clumping/lavanda/Sanicat-Lavender-10L-packshot.png', 'si', 'Sanicat'),
('Rascador Árbol 120cm', 'Torre rascador con plataformas y cueva para descanso', 85.00, 20, 'Gatos', 'https://www.zooplus.es/magazine/wp-content/uploads/2019/03/rascador-para-gatos.jpg', 'no', 'Trixie'),
('Fuente de Agua Automática', 'Bebedero de flujo continuo con filtro de carbón activo', 28.00, 80, 'Gatos', 'https://www.kiwoko.com/dw/image/v2/BDTJ_PRD/on/demandware.static/-/Sites-master-catalog-kiwoko/default/dw9e96e65a/images/bebederos-gatos/catit-flower-fountain.png', 'si', 'Catit'),
('Juguete Caña con Plumas', 'Caña extensible interactiva para estimular el instinto de caza', 5.50, 60, 'Gatos', 'https://static.miscota.com/media/1/photos/products/007869/juguete_varita_para_gatos_con_plumas_1_x1.jpg', 'no', 'Zolia'),
('Snacks Dentales con Salmón', 'Premios crujientes para ayudar a limpiar los dientes del gato', 3.00, 120, 'Gatos', 'https://static.miscota.com/media/1/photos/products/244005/snacks_dentales_gatos_salmon_1_x1.jpg', 'no', 'Whiskas'),
('Mixtura Canarios 5kg', 'Mezcla equilibrada de semillas para canarios de canto y color', 12.50, 40, 'Aves', 'https://static.miscota.com/media/1/photos/products/055731/versele_laga_prestige_canarios_1_x1.jpg', 'si', 'Versele-Laga'),
('Jaula Amplia para Agapornis', 'Jaula metálica con accesorios y bandeja extraíble', 45.00, 25, 'Aves', 'https://www.kiwoko.com/dw/image/v2/BDTJ_PRD/on/demandware.static/-/Sites-master-catalog-kiwoko/default/dw1a9db646/images/jaulas-aves/voltrega-jaula-agapornis-138.jpg', 'si', 'Voltrega'),
('Hueso de Jibia Nutritivo', 'Suplemento de calcio natural para picos y plumaje sano', 2.50, 50, 'Aves', 'https://static.miscota.com/media/1/photos/products/001709/vitakraft_hueso_de_jibia_1_x1.jpg', 'no', 'Vitakraft'),
('Acuario LED 60 Litros', 'Kit completo de acuario con filtro interno y luz LED día/noche', 110.00, 15, 'Peces y Reptiles', 'https://www.tiendanimal.es/on/demandware.static/-/Sites-tiendanimal-master/default/dwb3b77fa2/images/large/tetra-acuario-starter-line-54l-led.jpg', 'si', 'Tetra'),
('Alimento Escamas Peces Tropicales', 'Comida diaria en escamas flotantes y hundibles', 8.50, 70, 'Peces y Reptiles', 'https://static.miscota.com/media/1/photos/products/013562/tetramin_escamas_1_x1.jpg', 'no', 'TetraMin'),
('Manta Térmica Reptiles 14W', 'Fuente de calor para fondo de terrarios de reptiles', 22.00, 80, 'Peces y Reptiles', 'https://static.miscota.com/media/1/photos/products/051681/exo_terra_heat_mat_1_x1.jpg', 'no', 'Exo Terra'),
('Lámpara UVB Desértica', 'Luz especializada para sintetizar vitamina D3 en reptiles', 18.00, 100, 'Peces y Reptiles', 'https://static.miscota.com/media/1/photos/products/051690/exo_terra_reptile_uvb150_1_x1.jpg', 'no', 'Exo Terra'),
('Filtro Mochila Cascada', 'Filtro externo para acuarios pequeños y medianos, fácil limpieza', 25.00, 60, 'Peces y Reptiles', 'https://static.miscota.com/media/1/photos/products/014327/aquaclear_filtro_mochila_1_x1.jpg', 'no', 'Aquaclear');


-- Usuario admin por defecto (password: admin123 -> $2y$10$B00aE3.bBq7fH1C6bS/wI.eLgW/Gxg/zMhF./a2s30N4r7sM.sY9C)
INSERT INTO usuarios (nombre_usuario, email, password, nombre, apellidos, telefono, direccion, rol) VALUES
('admin', 'admin@petshop.com', '$2y$10$B00aE3.bBq7fH1C6bS/wI.eLgW/Gxg/zMhF./a2s30N4r7sM.sY9C', 'Administrador', 'Sistema', '123456789', 'Calle Principal 1', 'admin');
