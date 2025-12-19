-- Crear base de datos si no existe
CREATE DATABASE IF NOT EXISTS tienda_ropa CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE tienda_ropa;

-- Tabla de usuarios
CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    rol ENUM('cliente', 'admin') DEFAULT 'cliente',
    activo BOOLEAN DEFAULT TRUE,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_rol (rol)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de categorías
CREATE TABLE IF NOT EXISTS categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    descripcion TEXT,
    activo BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_activo (activo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de productos
CREATE TABLE IF NOT EXISTS productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    imagen VARCHAR(255),
    stock INT DEFAULT 0,
    categoria_id INT,
    activo BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id) ON DELETE SET NULL,
    INDEX idx_categoria (categoria_id),
    INDEX idx_activo (activo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de carrito
CREATE TABLE IF NOT EXISTS carrito (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT DEFAULT 1,
    fecha_agregado TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_actualizado TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (producto_id) REFERENCES productos(id) ON DELETE CASCADE,
    UNIQUE KEY unique_usuario_producto (usuario_id, producto_id),
    INDEX idx_usuario (usuario_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insertar usuarios de prueba (contraseñas en texto plano - proyecto de prácticas)
INSERT INTO usuarios (nombre, email, password, rol, activo) VALUES
('Administrador', 'admin@tienda.com', 'admin123', 'admin', TRUE),
('Cliente Ejemplo', 'cliente@tienda.com', 'cliente123', 'cliente', TRUE),
('María García', 'maria@email.com', '123456', 'cliente', TRUE),
('Juan Pérez', 'juan@email.com', '123456', 'cliente', TRUE);

-- Insertar categorías de prueba
INSERT INTO categorias (nombre, descripcion, activo) VALUES
('Camisetas', 'Camisetas de algodón para hombre y mujer', TRUE),
('Pantalones', 'Pantalones vaqueros, chinos y deportivos', TRUE),
('Vestidos', 'Vestidos elegantes y casuales', TRUE),
('Chaquetas', 'Chaquetas y abrigos para todas las estaciones', TRUE),
('Zapatos', 'Calzado deportivo y casual', TRUE),
('Accesorios', 'Complementos y accesorios de moda', TRUE);

-- Insertar productos de prueba
INSERT INTO productos (nombre, descripcion, precio, imagen, stock, categoria_id, activo) VALUES
-- Camisetas
('Camiseta Básica Blanca', 'Camiseta de algodón 100% en color blanco. Perfecta para el día a día.', 15.99, 'camiseta-basica-blanca.jpg', 50, 1, TRUE),
('Camiseta Estampada', 'Camiseta con estampado moderno. Disponible en varios colores.', 19.99, 'camiseta-estampada.jpg', 30, 1, TRUE),
('Camiseta Deportiva', 'Camiseta técnica transpirable para deporte.', 24.99, 'camiseta-deportiva.jpg', 40, 1, TRUE),
('Camiseta Rayas', 'Camiseta de rayas marineras estilo casual.', 17.99, 'camiseta-rayas.jpg', 35, 1, TRUE),

-- Pantalones
('Pantalón Vaquero Azul', 'Vaquero clásico de corte recto. Denim de calidad.', 49.99, 'pantalon-vaquero.jpg', 25, 2, TRUE),
('Pantalón Chino Beige', 'Pantalón chino elegante para ocasiones formales.', 39.99, 'pantalon-chino.jpg', 30, 2, TRUE),
('Pantalón Deportivo', 'Pantalón cómodo para actividades deportivas.', 29.99, 'pantalon-deportivo.jpg', 45, 2, TRUE),
('Pantalón Negro Pitillo', 'Pantalón ajustado de color negro. Muy versátil.', 44.99, 'pantalon-negro.jpg', 20, 2, TRUE),

-- Vestidos
('Vestido Floral Verano', 'Vestido ligero con estampado floral. Ideal para verano.', 45.99, 'vestido-floral.jpg', 15, 3, TRUE),
('Vestido Negro Elegante', 'Vestido de noche en color negro. Perfecto para eventos.', 79.99, 'vestido-negro.jpg', 10, 3, TRUE),
('Vestido Casual Azul', 'Vestido casual en tono azul cielo.', 35.99, 'vestido-casual.jpg', 20, 3, TRUE),

-- Chaquetas
('Chaqueta Vaquera', 'Chaqueta de denim clásica. Atemporal.', 59.99, 'chaqueta-vaquera.jpg', 18, 4, TRUE),
('Chaqueta Bomber', 'Chaqueta bomber con forro interior cálido.', 69.99, 'chaqueta-bomber.jpg', 12, 4, TRUE),
('Abrigo Largo Negro', 'Abrigo elegante de corte largo para invierno.', 99.99, 'abrigo-largo.jpg', 8, 4, TRUE),

-- Zapatos
('Zapatillas Deportivas', 'Zapatillas cómodas para running y gimnasio.', 54.99, 'zapatillas-deportivas.jpg', 30, 5, TRUE),
('Zapatos Casual Marrón', 'Zapatos de piel en tono marrón. Estilo casual.', 64.99, 'zapatos-casual.jpg', 15, 5, TRUE),
('Botas Chelsea Negras', 'Botas Chelsea elegantes en color negro.', 89.99, 'botas-chelsea.jpg', 10, 5, TRUE),

-- Accesorios
('Gorra Deportiva', 'Gorra ajustable con logo bordado.', 14.99, 'gorra-deportiva.jpg', 40, 6, TRUE),
('Cinturón Piel Negro', 'Cinturón de piel genuina con hebilla plateada.', 24.99, 'cinturon-piel.jpg', 25, 6, TRUE),
('Bufanda Lana', 'Bufanda de lana suave. Perfecta para invierno.', 19.99, 'bufanda-lana.jpg', 30, 6, TRUE);

-- Mensaje de confirmación
SELECT 'Base de datos inicializada correctamente' as mensaje;
