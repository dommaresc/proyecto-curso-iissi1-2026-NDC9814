DROP TABLE IF EXISTS lineascompra;
DROP TABLE IF EXISTS lineasventa;
DROP TABLE IF EXISTS pedidos;
DROP TABLE IF EXISTS stock;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS categorias;
DROP TABLE IF EXISTS proveedores;
DROP TABLE IF EXISTS empleados;
DROP TABLE IF EXISTS almacenes;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS usuarios;

CREATE TABLE usuarios (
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


CREATE TABLE clientes (
    id INT NOT NULL AUTO_INCREMENT,
    usuarioId INT NOT NULL,
    telefono INT NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    preferencias TEXT,
    PRIMARY KEY (id),
    UNIQUE (usuarioId),
    FOREIGN KEY (usuarioId) REFERENCES usuarios (id)
        ON DELETE CASCADE,
    CONSTRAINT ck_cliente_telefono CHECK (telefono >= 100000000 AND telefono <= 999999999)
);

CREATE TABLE almacenes (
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


CREATE TABLE empleados (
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
    FOREIGN KEY (usuarioId) REFERENCES usuarios (id)
        ON DELETE CASCADE,
    FOREIGN KEY (almacenId) REFERENCES almacenes (id)
    	  ON DELETE RESTRICT,
    CONSTRAINT ck_empleado_dni CHECK (dni <> '')
);


CREATE TABLE proveedores (
    id INT NOT NULL AUTO_INCREMENT,
    usuarioId INT NOT NULL,
    telefono INT NOT NULL,
    nif VARCHAR(9) NOT NULL,
    plazoEntrega INT,
    condiciones TEXT,
    PRIMARY KEY (id),
    UNIQUE (usuarioId),
    FOREIGN KEY (usuarioId) REFERENCES usuarios (id)
        ON DELETE CASCADE,
    CONSTRAINT ck_proveedor_telefono CHECK (telefono >= 100000000 AND telefono <= 999999999),
    CONSTRAINT ck_proveedor_nif CHECK (nif <> ''),
    CONSTRAINT ck_proveedor_plazo CHECK (plazoEntrega >= 0)
);


CREATE TABLE categorias (
    id INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(64) NOT NULL,
    descripcion VARCHAR(255),
    categoriaPadre INT,
    PRIMARY KEY (id),
    UNIQUE (nombre),
    FOREIGN KEY (categoriaPadre) REFERENCES categorias (id)
    	  ON DELETE RESTRICT
);

CREATE TABLE productos (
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
    FOREIGN KEY (categoriaId) REFERENCES categorias (id)
        ON DELETE RESTRICT,
    FOREIGN KEY (proveedorId) REFERENCES proveedores (id)
    	  ON DELETE RESTRICT,
    CONSTRAINT ck_producto_codigo CHECK(codigo <> ''),
    CONSTRAINT ck_producto_peso CHECK (peso > 0),
    CONSTRAINT ck_producto_precio CHECK (precio >= 0)
);


CREATE TABLE stock (
    id INT NOT NULL AUTO_INCREMENT,
    productoId INT NOT NULL,
    almacenId INT NOT NULL,
    cantidadDisponible INT NOT NULL DEFAULT 0,
    cantidadMinima INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id),
    UNIQUE (productoId, almacenId),
    FOREIGN KEY (productoId) REFERENCES productos (id)
        ON DELETE CASCADE,
    FOREIGN KEY (almacenId) REFERENCES almacenes (id)
    	  ON DELETE RESTRICT,
    CONSTRAINT ck_stock_actual CHECK (cantidadDisponible >= 0),
    CONSTRAINT ck_stock_minimo CHECK (cantidadMinima >= 0),
    CONSTRAINT ck_stock_disponibilidad CHECK (cantidadDisponible >= cantidadMinima)
);


CREATE TABLE pedidos (
    id INT NOT NULL AUTO_INCREMENT,
    clienteId INT NOT NULL,
    empleadoId INT NOT NULL,
    fechaRealizacion DATE NOT NULL,
    fechaEnvio DATE,
    direccionEntrega VARCHAR(255) NOT NULL,
    estado ENUM('Pendiente', 'En preparacion', 'Enviado', 'Entregado') NOT NULL DEFAULT 'Pendiente',
    PRIMARY KEY (id),
    FOREIGN KEY (clienteId) REFERENCES clientes (id)
        ON DELETE RESTRICT,
    FOREIGN KEY (empleadoId) REFERENCES empleados (id)
        ON DELETE RESTRICT,
    CONSTRAINT ck_pedido_fechas CHECK (fechaEnvio IS NULL OR fechaEnvio >= fechaRealizacion)
);


CREATE TABLE lineasventa (
    id INT NOT NULL AUTO_INCREMENT,
    pedidoId INT NOT NULL,
    productoId INT NOT NULL,
    almacenId INT NOT NULL,
    cantidad INT NOT NULL,
    precioUnitario DECIMAL(10,2) NOT NULL,
    precioTotal DECIMAL(20,2) AS (cantidad * precioUnitario),
    PRIMARY KEY (id),
    UNIQUE (pedidoId, productoId, almacenId),
    FOREIGN KEY (pedidoId) REFERENCES pedidos (id)
        ON DELETE CASCADE,
    FOREIGN KEY (productoId, almacenId) REFERENCES stock (productoId, almacenId)
        ON DELETE RESTRICT,
    CONSTRAINT ck_lv_cantidad CHECK (cantidad > 0),
    CONSTRAINT ck_lv_precio CHECK (precioUnitario > 0)
);


CREATE TABLE lineascompra (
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
    FOREIGN KEY (productoId, proveedorId) REFERENCES productos (id, proveedorId)
        ON DELETE RESTRICT,
    FOREIGN KEY (empleadoId) REFERENCES empleados (id)
        ON DELETE RESTRICT,
    FOREIGN KEY (almacenId) REFERENCES almacenes (id)
    	  ON DELETE RESTRICT,
    CONSTRAINT ck_lc_cantidad CHECK (cantidad > 0),
    CONSTRAINT ck_lc_coste CHECK (precioUnitario > 0)
);
