DROP TABLE IF EXISTS LineasCompra;
DROP TABLE IF EXISTS LineasVenta;
DROP TABLE IF EXISTS Pedidos;
DROP TABLE IF EXISTS Stock;
DROP TABLE IF EXISTS Productos;
DROP TABLE IF EXISTS Categorias;
DROP TABLE IF EXISTS Proveedores;
DROP TABLE IF EXISTS Empleados;
DROP TABLE IF EXISTS Almacenes;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Usuarios;

CREATE TABLE Usuarios (
    id INT NOT NULL AUTO_INCREMENT,
    nombreUsuario VARCHAR(64) NOT NULL,
    email VARCHAR(100) NOT NULL,
    contrasena VARCHAR(100) NOT NULL,
    PRIMARY KEY (id),
    UNIQUE (nombreUsuario),
    UNIQUE (email),
    CONSTRAINT ck_usuario_email CHECK (email <> ''),
    CONSTRAINT ck_usuario_contrasena CHECK (contrasena <> '')
);


CREATE TABLE Clientes (
    id INT NOT NULL AUTO_INCREMENT,
    usuarioId INT NOT NULL,
    telefono INT NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    preferencias TEXT,
    PRIMARY KEY (id),
    UNIQUE (usuarioId),
    FOREIGN KEY (usuarioId) REFERENCES Usuarios (id)
        ON DELETE CASCADE,
    CONSTRAINT ck_cliente_telefono CHECK (telefono >= 100000000 AND telefono <= 999999999)
);

CREATE TABLE Almacenes (
    id INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL,
    zona VARCHAR(32) NOT NULL,
    pasillo INT NOT NULL,
    estanteria INT NOT NULL,
    direccionAlmacen VARCHAR(255) NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT ck_almacenes_pasillo CHECK (pasillo > 0),
    CONSTRAINT ck_almacenes_estanteria CHECK (estanteria > 0)
);


CREATE TABLE Empleados (
    id INT NOT NULL AUTO_INCREMENT,
    usuarioId INT NOT NULL,
    almacenId INT NOT NULL,
    dni VARCHAR(9) NOT NULL,
    rol VARCHAR(64) NOT NULL,
    fechaIngreso DATE NOT NULL,
    turno VARCHAR(32),
    PRIMARY KEY (id),
    UNIQUE (usuarioId),
    UNIQUE (dni),
    FOREIGN KEY (usuarioId) REFERENCES Usuarios (id)
        ON DELETE CASCADE,
    FOREIGN KEY (almacenId) REFERENCES Almacenes (id)
    	  ON DELETE RESTRICT,
    CONSTRAINT ck_empleado_dni CHECK (dni <> '')
);


CREATE TABLE Proveedores (
    id INT NOT NULL AUTO_INCREMENT,
    usuarioId INT NOT NULL,
    telefono INT NOT NULL,
    nif VARCHAR(9) NOT NULL,
    plazoEntrega INT,
    condiciones TEXT,
    PRIMARY KEY (id),
    UNIQUE (usuarioId),
    FOREIGN KEY (usuarioId) REFERENCES Usuarios (id)
        ON DELETE CASCADE,
    CONSTRAINT ck_proveedor_telefono CHECK (telefono >= 100000000 AND telefono <= 999999999),
    CONSTRAINT ck_proveedor_nif CHECK (nif <> ''),
    CONSTRAINT ck_proveedor_plazo CHECK (plazoEntrega >= 0)
);


CREATE TABLE Categorias (
    id INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(64) NOT NULL,
    descripcion VARCHAR(255),
    categoriaPadre INT,
    PRIMARY KEY (id),
    UNIQUE (nombre),
    FOREIGN KEY (categoriaPadre) REFERENCES Categorias (id)
    	  ON DELETE RESTRICT
);

CREATE TABLE Productos (
    id INT NOT NULL AUTO_INCREMENT,
    categoriaId INT NOT NULL,
    proveedorId INT NOT NULL,
    codigo VARCHAR(32) NOT NULL,
    nombre VARCHAR(255) NOT NULL,
    descripcion VARCHAR(255),
    peso DECIMAL(8,2) NOT NULL,
    dimensiones VARCHAR(64),
    precio DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id),
    UNIQUE (codigo),
    UNIQUE (nombre),
    UNIQUE (id, proveedorId),
    FOREIGN KEY (categoriaId) REFERENCES Categorias (id)
        ON DELETE RESTRICT,
    FOREIGN KEY (proveedorId) REFERENCES Proveedores (id)
    	  ON DELETE RESTRICT,
    CONSTRAINT ck_producto_codigo CHECK(codigo <> ''),
    CONSTRAINT ck_producto_peso CHECK (peso > 0),
    CONSTRAINT ck_producto_precio CHECK (precio >= 0)
);


CREATE TABLE Stock (
    id INT NOT NULL AUTO_INCREMENT,
    productoId INT NOT NULL,
    almacenId INT NOT NULL,
    cantidadDisponible INT NOT NULL DEFAULT 0,
    cantidadMinima INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id),
    UNIQUE (productoId, almacenId),
    FOREIGN KEY (productoId) REFERENCES Productos (id)
        ON DELETE CASCADE,
    FOREIGN KEY (almacenId) REFERENCES Almacenes (id)
    	  ON DELETE RESTRICT,
    CONSTRAINT ck_stock_actual CHECK (cantidadDisponible >= 0),
    CONSTRAINT ck_stock_minimo CHECK (cantidadMinima >= 0),
    CONSTRAINT ck_stock_disponibilidad CHECK (cantidadDisponible >= cantidadMinima)
);


CREATE TABLE Pedidos (
    id INT NOT NULL AUTO_INCREMENT,
    clienteId INT NOT NULL,
    empleadoId INT NOT NULL,
    fechaRealizacion DATE NOT NULL,
    fechaEnvio DATE,
    direccionEntrega VARCHAR(255) NOT NULL,
    estado ENUM('Pendiente', 'En preparacion', 'Enviado', 'Entregado') NOT NULL DEFAULT 'Pendiente',
    PRIMARY KEY (id),
    FOREIGN KEY (clienteId) REFERENCES Clientes (id)
        ON DELETE RESTRICT,
    FOREIGN KEY (empleadoId) REFERENCES Empleados (id)
        ON DELETE RESTRICT,
    CONSTRAINT ck_pedido_fechas CHECK (fechaEnvio IS NULL OR fechaEnvio >= fechaRealizacion)
);


CREATE TABLE LineasVenta (
    id INT NOT NULL AUTO_INCREMENT,
    pedidoId INT NOT NULL,
    productoId INT NOT NULL,
    almacenId INT NOT NULL,
    cantidad INT NOT NULL,
    precioUnitario DECIMAL(10,2) NOT NULL,
    precioTotal DECIMAL(20,2) AS (cantidad * precioUnitario),
    PRIMARY KEY (id),
    UNIQUE (pedidoId, productoId, almacenId),
    FOREIGN KEY (pedidoId) REFERENCES Pedidos (id)
        ON DELETE CASCADE,
    FOREIGN KEY (productoId, almacenId) REFERENCES Stock (productoId, almacenId)
        ON DELETE RESTRICT,
    CONSTRAINT ck_lv_cantidad CHECK (cantidad > 0),
    CONSTRAINT ck_lv_precio CHECK (precioUnitario > 0)
);


CREATE TABLE LineasCompra (
    id INT NOT NULL AUTO_INCREMENT,
    proveedorId INT NOT NULL,
    productoId INT NOT NULL,
    empleadoId INT NOT NULL,
    almacenId INT NOT NULL,
    fecha DATE NOT NULL,
    numeroLote VARCHAR(64),
    cantidad INT NOT NULL,
    precioUnitario DECIMAL(10,2) NOT NULL,
    precioTotal DECIMAL(20,2) AS (cantidad * precioUnitario),
    PRIMARY KEY (id),
    FOREIGN KEY (productoId, proveedorId) REFERENCES Productos (id, proveedorId)
        ON DELETE RESTRICT,
    FOREIGN KEY (empleadoId) REFERENCES Empleados (id)
        ON DELETE RESTRICT,
    FOREIGN KEY (almacenId) REFERENCES Almacenes (id)
    	  ON DELETE RESTRICT,
    CONSTRAINT ck_lc_cantidad CHECK (cantidad > 0),
    CONSTRAINT ck_lc_coste CHECK (precioUnitario > 0)
);
