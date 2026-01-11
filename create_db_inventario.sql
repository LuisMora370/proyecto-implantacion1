-- Base de datos para sistema de gestión de inventario
CREATE DATABASE IF NOT EXISTS inventario_trc;
USE inventario_trc;

-- Tabla de usuarios
CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    nombre_completo VARCHAR(100) NOT NULL,
    rol ENUM('admin', 'user') NOT NULL DEFAULT 'user',
    estado ENUM('activo', 'inactivo') DEFAULT 'activo',
    creado_en DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS proveedores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    banco VARCHAR(100),
    cuenta_bancaria VARCHAR(30),
    tipo_cuenta VARCHAR(20),
    telefono VARCHAR(20),
    estado ENUM('activo', 'inactivo') DEFAULT 'activo',
    rif VARCHAR(20),
    creado_en DATETIME DEFAULT CURRENT_TIMESTAMP,
    vendedor_nombre VARCHAR(100),
    vendedor_telefono VARCHAR(20),
    vendedor_cedula VARCHAR(20),
    vendedor_cargo VARCHAR(50)
);

-- Tabla de clientes
CREATE TABLE IF NOT EXISTS clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    direccion VARCHAR(255),
    rif VARCHAR(20),
    creado_en DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de categorías de productos
CREATE TABLE IF NOT EXISTS categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
);

-- Tabla de productos
CREATE TABLE IF NOT EXISTS productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    marca VARCHAR(50),
    modelo VARCHAR(50),
    anio INT,
    codigo VARCHAR(50) UNIQUE,
    categoria_id INT,
    cantidad INT DEFAULT 0,
    ubicacion VARCHAR(100),
    proveedor_id INT,
    precio_compra DECIMAL(12,2),
    precio_venta DECIMAL(12,2),
    creado_en DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id),
    FOREIGN KEY (proveedor_id) REFERENCES proveedores(id)
);

-- Tabla de entradas de productos
CREATE TABLE IF NOT EXISTS entradas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    usuario_id INT,
    proveedor_id INT,
    observaciones VARCHAR(255),
    creado_en DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (proveedor_id) REFERENCES proveedores(id)
);

-- Detalle de entradas (productos por entrada)
CREATE TABLE IF NOT EXISTS detalle_entrada (
    id INT AUTO_INCREMENT PRIMARY KEY,
    entrada_id INT,
    producto_id INT,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(12,2),
    FOREIGN KEY (entrada_id) REFERENCES entradas(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);

-- Tabla de salidas de productos
CREATE TABLE IF NOT EXISTS salidas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    usuario_id INT,
    cliente_id INT,
    observaciones VARCHAR(255),
    creado_en DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

-- Detalle de salidas (productos por salida)
CREATE TABLE IF NOT EXISTS detalle_salida (
    id INT AUTO_INCREMENT PRIMARY KEY,
    salida_id INT,
    producto_id INT,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(12,2),
    FOREIGN KEY (salida_id) REFERENCES salidas(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);

-- Tabla de movimientos (registro general de entradas y salidas)
CREATE TABLE IF NOT EXISTS movimientos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tipo ENUM('entrada', 'salida') NOT NULL,
    referencia_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    usuario_id INT,
    FOREIGN KEY (producto_id) REFERENCES productos(id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Tabla de logs de actividades de usuarios (no relacional, solo para auditoría)
CREATE TABLE IF NOT EXISTS logs_actividad (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario VARCHAR(50) NOT NULL,
    accion VARCHAR(255) NOT NULL,
    descripcion TEXT,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ip_origen VARCHAR(45),
    user_agent VARCHAR(255)
);
