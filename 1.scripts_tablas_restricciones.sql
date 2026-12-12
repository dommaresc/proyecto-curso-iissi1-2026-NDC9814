CREATE DATABASE IF NOT EXISTS SmartStorage;
USE SmartStorage;

CREATE TABLE Categorias (
    categoriaID INT PRIMARY KEY AUTO_INCREMENT,
    nombreCategoria VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255)
);

CREATE TABLE Almacenes (
    almacenID INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    zona VARCHAR(30),
    pasillo VARCHAR(30)
);

CREATE TABLE Usuarios (
    usuarioID INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(150) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    contraseña VARCHAR(255) NOT NULL
);

CREATE TABLE Clientes (
    usuarioID INT PRIMARY KEY,
    telefono VARCHAR(20) NOT NULL,
    FOREIGN KEY (usuarioID) REFERENCES Usuarios(usuarioID)
);

CREATE TABLE Empleados (
    usuarioID INT PRIMARY KEY,
    rol VARCHAR(60) NOT NULL,
    fechaIngreso DATE NOT NULL,
    almacenID INT NOT NULL,
    FOREIGN KEY (usuarioID) REFERENCES Usuarios(usuarioID),
    FOREIGN KEY (almacenID) REFERENCES Almacenes(almacenID)
);

CREATE TABLE Proveedores (
    usuarioID INT PRIMARY KEY,
    telefono VARCHAR(20) NOT NULL,
    FOREIGN KEY (usuarioID) REFERENCES Usuarios(usuarioID)
);

CREATE TABLE Productos (
    productoID VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL CHECK (precio >= 0),
    peso DECIMAL(10,3) NOT NULL CHECK (peso >= 0),
    descripcion VARCHAR(255),
    categoriaID INT NOT NULL,
    proveedorID INT NOT NULL,
    FOREIGN KEY (categoriaID) REFERENCES Categorias(categoriaID),
    FOREIGN KEY (proveedorID) REFERENCES Proveedores(usuarioID)
);

CREATE TABLE Stock (
    productoID VARCHAR(20),
    almacenID INT,
    cantidadMinima INT NOT NULL CHECK (cantidadMinima >= 0),
    PRIMARY KEY (productoID, almacenID),
    FOREIGN KEY (productoID) REFERENCES Productos(productoID),
    FOREIGN KEY (almacenID) REFERENCES Almacenes(almacenID)
);

CREATE TABLE Pedidos (
    pedidoID INT PRIMARY KEY AUTO_INCREMENT,
    fechaRealizacion DATE NOT NULL,
    fechaEnvio DATE,
    direccionEntrega VARCHAR(200) NOT NULL,
    estado ENUM('Pendiente', 'En preparación', 'Enviado', 'Entregado')
        NOT NULL DEFAULT 'Pendiente',
    clienteID INT NOT NULL,
    empleadoID INT NOT NULL,
    FOREIGN KEY (clienteID) REFERENCES Clientes(usuarioID),
    FOREIGN KEY (empleadoID) REFERENCES Empleados(usuarioID)
);

CREATE TABLE LineasCompra (
    lineaCompraID INT PRIMARY KEY AUTO_INCREMENT,
    cantidadProductos INT NOT NULL CHECK (cantidadProductos > 0),
    precioUnitario DECIMAL(10,2) NOT NULL CHECK (precioUnitario > 0),
    empleadoID INT NOT NULL,
    almacenID INT NOT NULL,
    productoID VARCHAR(20) NOT NULL,
    FOREIGN KEY (empleadoID) REFERENCES Empleados(usuarioID),
    FOREIGN KEY (almacenID) REFERENCES Almacenes(almacenID),
    FOREIGN KEY (productoID) REFERENCES Productos(productoID),
    FOREIGN KEY (productoID, almacenID)
        REFERENCES Stock(productoID, almacenID)
);

CREATE TABLE LineasVenta (
    pedidoID INT,
    productoID VARCHAR(20),
    almacenID INT NOT NULL,
    cantidadProductos INT NOT NULL CHECK (cantidadProductos > 0),
    precioUnitario DECIMAL(10,2) NOT NULL CHECK (precioUnitario > 0),
    PRIMARY KEY (pedidoID, productoID),
    FOREIGN KEY (pedidoID) REFERENCES Pedidos(pedidoID),
    FOREIGN KEY (productoID) REFERENCES Productos(productoID),
    FOREIGN KEY (productoID, almacenID)
        REFERENCES Stock(productoID, almacenID)
);
