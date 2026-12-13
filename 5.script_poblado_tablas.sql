-- 1. Usuarios (1-6 clientes, 7-12 empleados, 13-16 proveedores)

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (1, 'José López', 'jose.lopez@example.com', 'Demo_01');

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (2, 'Lucía Romero', 'lucia.romero@example.com', 'Demo_02');

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (3, 'Daniel Ruiz', 'daniel.ruiz@example.com', 'Demo_03');

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (4, 'Elena Sáez', 'elena.saez@example.com', 'Demo_04');

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (5, 'Marcos Vidal', 'marcos.vidal@example.com', 'Demo_05');

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (6, 'Ana Cano', 'ana.cano@example.com', 'Demo_06');

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (7, 'Carlos Gómez', 'carlos.gomez@example.com', 'Demo_07');

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (8, 'Irene Torres', 'irene.torres@example.com', 'Demo_08');

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (9, 'Alba Molina', 'alba.molina@example.com', 'Demo_09');

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (10, 'Javier Cruz', 'javier.cruz@example.com', 'Demo_10');

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (11, 'Luis Ramos', 'luis.ramos@example.com', 'Demo_11');

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (12, 'Sara Martín', 'sara.martin@example.com', 'Demo_12');

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (13, 'Ferretería Manolo S.L.', 'ferreteria.manolo@example.com', 'Demo_13');

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (14, 'Cables del Sur S.L.', 'cables.sur@example.com', 'Demo_14');

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (15, 'Color Albor S.L.', 'color.albor@example.com', 'Demo_15');

INSERT INTO Usuarios (id, nombreUsuario, email, contrasena)
VALUES (16, 'Tecno Azahar S.L.', 'tecno.azahar@example.com', 'Demo_16');


-- 2. Clientes

INSERT INTO Clientes (id, usuarioId, telefono, direccion, preferencias)
VALUES (1, 1, 600100101, 'Calle del Olivo 12, Sevilla', 'Herramientas');

INSERT INTO Clientes (id, usuarioId, telefono, direccion, preferencias)
VALUES (2, 2, 600100102, 'Calle del Río 7, Córdoba', 'Pintura');

INSERT INTO Clientes (id, usuarioId, telefono, direccion, preferencias)
VALUES (3, 3, 600100103, 'Calle del Parque 18, Málaga', 'Electrónica');

INSERT INTO Clientes (id, usuarioId, telefono, direccion, preferencias)
VALUES (4, 4, 600100104, 'Avenida del Sur 24, Sevilla', 'Iluminación');

INSERT INTO Clientes (id, usuarioId, telefono, direccion, preferencias)
VALUES (5, 5, 600100105, 'Calle de la Fuente 5, Jaén', 'Electricidad');

INSERT INTO Clientes (id, usuarioId, telefono, direccion, preferencias)
VALUES (6, 6, 600100106, 'Plaza del Molino 3, Cádiz', NULL);

-- 3. Almacenes

INSERT INTO Almacenes (id, nombre, zona, pasillo, estanteria, direccionAlmacen)
VALUES (1, 'Sevilla', 'A', 2, 3, 'Calle de la Industria 10, Sevilla');

INSERT INTO Almacenes (id, nombre, zona, pasillo, estanteria, direccionAlmacen)
VALUES (2, 'Central', 'A', 3, 2, 'Avenida de la Logística 14, Córdoba');

INSERT INTO Almacenes (id, nombre, zona, pasillo, estanteria, direccionAlmacen)
VALUES (3, 'Málaga', 'B', 1, 4, 'Calle del Puerto 8, Málaga');

-- 4. Empleados 

INSERT INTO Empleados (id, usuarioId, almacenId, dni, rol, fechaIngreso, turno)
VALUES (1, 7, 1, '00000001R', 'Encargado', '2021-06-15', 'Mañana');

INSERT INTO Empleados (id, usuarioId, almacenId, dni, rol, fechaIngreso, turno)
VALUES (2, 8, 1, '00000002W', 'Operaria', '2024-02-01', 'Tarde');

INSERT INTO Empleados (id, usuarioId, almacenId, dni, rol, fechaIngreso, turno)
VALUES (3, 9, 2, '00000003A', 'Encargada', '2022-03-07', 'Mañana');

INSERT INTO Empleados (id, usuarioId, almacenId, dni, rol, fechaIngreso, turno)
VALUES (4, 10, 2, '00000004G', 'Operario', '2024-04-15', 'Tarde');

INSERT INTO Empleados (id, usuarioId, almacenId, dni, rol, fechaIngreso, turno)
VALUES (5, 11, 3, '00000005M', 'Encargado', '2023-09-11', 'Mañana');

INSERT INTO Empleados (id, usuarioId, almacenId, dni, rol, fechaIngreso, turno)
VALUES (6, 12, 3, '00000006Y', 'Operaria', '2025-01-20', 'Tarde');

-- 5. Proveedores

INSERT INTO Proveedores (id, usuarioId, telefono, nif, plazoEntrega, condiciones)
VALUES (1, 13, 950100101, 'B00000018', 5, 'Pago a 30 días');

INSERT INTO Proveedores (id, usuarioId, telefono, nif, plazoEntrega, condiciones)
VALUES (2, 14, 950100102, 'B00000026', 3, 'Pago al recibir la mercancía');

INSERT INTO Proveedores (id, usuarioId, telefono, nif, plazoEntrega, condiciones)
VALUES (3, 15, 950100103, 'B00000034', 2, 'Pago a 15 días');

INSERT INTO Proveedores (id, usuarioId, telefono, nif, plazoEntrega, condiciones)
VALUES (4, 16, 950100104, 'B00000042', 7, 'Pago por transferencia a 30 días');

-- 6. Categorias

INSERT INTO Categorias (id, nombre, descripcion, categoriaPadre)
VALUES (1, 'Herramientas', 'Herramientas manuales y eléctricas', NULL);

INSERT INTO Categorias (id, nombre, descripcion, categoriaPadre)
VALUES (2, 'Electricidad', 'Material para instalaciones eléctricas', NULL);

INSERT INTO Categorias (id, nombre, descripcion, categoriaPadre)
VALUES (3, 'Pintura', 'Pinturas y utensilios para pintar', NULL);

INSERT INTO Categorias (id, nombre, descripcion, categoriaPadre)
VALUES (4, 'Electrónica', 'Dispositivos y accesorios electrónicos', NULL);

INSERT INTO Categorias (id, nombre, descripcion, categoriaPadre)
VALUES (5, 'Smartphones', 'Teléfonos móviles', 4);

INSERT INTO Categorias (id, nombre, descripcion, categoriaPadre)
VALUES (6, 'Iluminación', 'Lámparas y bombillas', 2);

-- 7. Productos  (peso en kg y precio en euros)

INSERT INTO Productos (id, categoriaId, proveedorId, codigo, nombre, descripcion, peso, dimensiones, precio)
VALUES (1, 1, 1, 'PROD-101', 'Taladro', 'Taladro eléctrico de 600 W', 1.80, '28 x 24 x 8 cm', 50.00);

INSERT INTO Productos (id, categoriaId, proveedorId, codigo, nombre, descripcion, peso, dimensiones, precio)
VALUES (2, 1, 1, 'PROD-202', 'Martillo', 'Martillo de carpintero', 0.60, '32 x 12 x 3 cm', 12.50);

INSERT INTO Productos (id, categoriaId, proveedorId, codigo, nombre, descripcion, peso, dimensiones, precio)
VALUES (3, 1, 1, 'PROD-103', 'Destornillador', 'Destornillador de estrella', 0.15, '21 x 3 x 3 cm', 5.50);

INSERT INTO Productos (id, categoriaId, proveedorId, codigo, nombre, descripcion, peso, dimensiones, precio)
VALUES (4, 1, 1, 'PROD-104', 'Llave inglesa', 'Llave ajustable de 25 cm', 0.45, '25 x 7 x 2 cm', 20.00);

INSERT INTO Productos (id, categoriaId, proveedorId, codigo, nombre, descripcion, peso, dimensiones, precio)
VALUES (5, 2, 2, 'PROD-205', 'Enchufe doble', 'Base de enchufe de superficie', 0.18, '15 x 8 x 4 cm', 9.00);

INSERT INTO Productos (id, categoriaId, proveedorId, codigo, nombre, descripcion, peso, dimensiones, precio)
VALUES (6, 2, 2, 'PROD-206', 'Regleta', 'Regleta de cuatro tomas', 0.40, '26 x 6 x 4 cm', 14.50);

INSERT INTO Productos (id, categoriaId, proveedorId, codigo, nombre, descripcion, peso, dimensiones, precio)
VALUES (7, 6, 2, 'PROD-607', 'Bombilla LED', 'Bombilla de luz cálida de 9 W', 0.08, '11 x 6 x 6 cm', 4.00);

INSERT INTO Productos (id, categoriaId, proveedorId, codigo, nombre, descripcion, peso, dimensiones, precio)
VALUES (8, 3, 3, 'PROD-308', 'Pintura blanca', 'Pintura de interior de 4 litros', 5.20, '20 x 20 x 24 cm', 24.00);

INSERT INTO Productos (id, categoriaId, proveedorId, codigo, nombre, descripcion, peso, dimensiones, precio)
VALUES (9, 3, 3, 'PROD-309', 'Rodillo', 'Rodillo para paredes lisas', 0.35, '30 x 22 x 5 cm', 8.50);

INSERT INTO Productos (id, categoriaId, proveedorId, codigo, nombre, descripcion, peso, dimensiones, precio)
VALUES (10, 3, 3, 'PROD-310', 'Brocha', 'Brocha plana de 5 cm', 0.12, '20 x 5 x 2 cm', 3.50);

INSERT INTO Productos (id, categoriaId, proveedorId, codigo, nombre, descripcion, peso, dimensiones, precio)
VALUES (11, 4, 4, 'PROD-411', 'Cargador USB-C', 'Cargador de pared de 25 W', 0.10, '8 x 5 x 3 cm', 18.00);

INSERT INTO Productos (id, categoriaId, proveedorId, codigo, nombre, descripcion, peso, dimensiones, precio)
VALUES (12, 4, 4, 'PROD-412', 'Auriculares', 'Auriculares inalámbricos', 0.22, '18 x 16 x 8 cm', 39.00);

INSERT INTO Productos (id, categoriaId, proveedorId, codigo, nombre, descripcion, peso, dimensiones, precio)
VALUES (13, 5, 4, 'PROD-513', 'Móvil 128 GB', 'Smartphone con pantalla de 6 pulgadas', 0.19, '15 x 7 x 1 cm', 199.00);

INSERT INTO Productos (id, categoriaId, proveedorId, codigo, nombre, descripcion, peso, dimensiones, precio)
VALUES (14, 5, 4, 'PROD-514', 'Móvil 256 GB', 'Smartphone con doble cámara', 0.21, '16 x 8 x 1 cm', 299.00);

INSERT INTO Productos (id, categoriaId, proveedorId, codigo, nombre, descripcion, peso, dimensiones, precio)
VALUES (15, 6, 2, 'PROD-615', 'Lámpara de mesa', 'Lámpara con brazo articulado', 1.10, '35 x 16 x 16 cm', 25.00);

-- 8. LineasCompra

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (1, 1, 1, 1, 1, '2026-11-01', 'LT-126-001', 10, 32.00);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (2, 1, 2, 1, 1, '2026-11-01', 'LT-126-002', 50, 7.50);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (3, 1, 3, 1, 1, '2026-11-01', 'LT-126-003', 15, 2.50);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (4, 1, 4, 1, 1, '2026-11-02', 'LT-126-004', 100, 10.00);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (5, 2, 5, 1, 1, '2026-11-02', 'LT-126-005', 20, 4.00);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (6, 2, 6, 1, 1, '2026-11-02', 'LT-126-006', 12, 8.00);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (7, 2, 7, 1, 1, '2026-11-03', 'LT-126-007', 30, 1.80);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (8, 1, 1, 3, 2, '2026-11-03', 'LT-226-008', 10, 32.00);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (9, 1, 2, 3, 2, '2026-11-03', 'LT-226-009', 18, 7.50);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (10, 1, 3, 3, 2, '2026-11-04', 'LT-226-010', 12, 2.50);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (11, 3, 8, 3, 2, '2026-11-04', 'LT-226-011', 15, 15.00);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (12, 3, 9, 3, 2, '2026-11-04', 'LT-226-012', 14, 4.20);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (13, 3, 10, 3, 2, '2026-11-05', 'LT-226-013', 12, 1.50);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (14, 4, 11, 3, 2, '2026-11-05', 'LT-226-014', 10, 9.00);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (15, 4, 12, 3, 2, '2026-11-05', 'LT-226-015', 8, 22.00);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (16, 1, 4, 5, 3, '2026-11-06', 'LT-326-016', 11, 10.00);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (17, 2, 5, 5, 3, '2026-11-06', 'LT-326-017', 10, 4.00);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (18, 3, 9, 5, 3, '2026-11-06', 'LT-326-018', 10, 4.20);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (19, 3, 10, 5, 3, '2026-11-07', 'LT-326-019', 12, 1.50);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (20, 4, 11, 5, 3, '2026-11-07', 'LT-326-020', 12, 9.00);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (21, 4, 12, 5, 3, '2026-11-07', 'LT-326-021', 10, 22.00);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (22, 4, 13, 5, 3, '2026-11-08', 'LT-326-022', 6, 149.00);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (23, 4, 14, 5, 3, '2026-11-08', 'LT-326-023', 4, 215.00);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (24, 2, 15, 5, 3, '2026-11-08', 'LT-326-024', 10, 14.50);

INSERT INTO LineasCompra (id, proveedorId, productoId, empleadoId, almacenId, fecha, numeroLote, cantidad, precioUnitario)
VALUES (25, 1, 1, 1, 1, '2026-11-12', 'LT-126-025', 20, 31.50);

-- 9. Stock
INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (1, 1, 1, 25, 5);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (2, 2, 1, 49, 5);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (3, 3, 1, 13, 4);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (4, 4, 1, 97, 10);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (5, 5, 1, 18, 5);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (6, 6, 1, 9, 3);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (7, 7, 1, 20, 8);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (8, 1, 2, 8, 2);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (9, 2, 2, 18, 4);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (10, 3, 2, 12, 3);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (11, 8, 2, 5, 5);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (12, 9, 2, 9, 3);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (13, 10, 2, 4, 4);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (14, 11, 2, 8, 2);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (15, 12, 2, 7, 2);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (16, 4, 3, 11, 3);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (17, 5, 3, 4, 4);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (18, 9, 3, 10, 2);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (19, 10, 3, 12, 4);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (20, 11, 3, 11, 3);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (21, 12, 3, 9, 2);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (22, 13, 3, 5, 2);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (23, 14, 3, 2, 2);

INSERT INTO Stock (id, productoId, almacenId, cantidadDisponible, cantidadMinima)
VALUES (24, 15, 3, 8, 3);

-- 10. Pedidos 

INSERT INTO Pedidos (id, clienteId, empleadoId, fechaRealizacion, fechaEnvio, direccionEntrega, estado)
VALUES (1, 1, 4, '2026-12-12', NULL, 'Calle del Olivo 12, Sevilla', 'Pendiente');

INSERT INTO Pedidos (id, clienteId, empleadoId, fechaRealizacion, fechaEnvio, direccionEntrega, estado)
VALUES (2, 2, 3, '2026-12-12', NULL, 'Calle del Río 7, Córdoba', 'Pendiente');

INSERT INTO Pedidos (id, clienteId, empleadoId, fechaRealizacion, fechaEnvio, direccionEntrega, estado)
VALUES (3, 3, 6, '2026-12-11', NULL, 'Calle del Parque 18, Málaga', 'En preparacion');

INSERT INTO Pedidos (id, clienteId, empleadoId, fechaRealizacion, fechaEnvio, direccionEntrega, estado)
VALUES (4, 4, 2, '2026-12-10', NULL, 'Avenida del Sur 24, Sevilla', 'En preparacion');

INSERT INTO Pedidos (id, clienteId, empleadoId, fechaRealizacion, fechaEnvio, direccionEntrega, estado)
VALUES (5, 5, 1, '2026-12-08', '2026-12-09', 'Calle de la Fuente 5, Jaén', 'Enviado');

INSERT INTO Pedidos (id, clienteId, empleadoId, fechaRealizacion, fechaEnvio, direccionEntrega, estado)
VALUES (6, 1, 2, '2026-12-07', '2026-12-08', 'Calle del Olivo 12, Sevilla', 'Enviado');

INSERT INTO Pedidos (id, clienteId, empleadoId, fechaRealizacion, fechaEnvio, direccionEntrega, estado)
VALUES (7, 2, 4, '2026-12-05', '2026-12-06', 'Calle del Río 7, Córdoba', 'Entregado');

INSERT INTO Pedidos (id, clienteId, empleadoId, fechaRealizacion, fechaEnvio, direccionEntrega, estado)
VALUES (8, 3, 5, '2026-12-02', '2026-12-03', 'Calle del Parque 18, Málaga', 'Entregado');

INSERT INTO Pedidos (id, clienteId, empleadoId, fechaRealizacion, fechaEnvio, direccionEntrega, estado)
VALUES (9, 1, 1, '2026-11-28', '2026-11-29', 'Calle del Olivo 12, Sevilla', 'Entregado');

INSERT INTO Pedidos (id, clienteId, empleadoId, fechaRealizacion, fechaEnvio, direccionEntrega, estado)
VALUES (10, 4, 6, '2026-11-25', '2026-11-26', 'Avenida del Sur 24, Sevilla', 'Entregado');

INSERT INTO Pedidos (id, clienteId, empleadoId, fechaRealizacion, fechaEnvio, direccionEntrega, estado)
VALUES (11, 2, 3, '2026-11-22', '2026-11-23', 'Calle del Río 7, Córdoba', 'Entregado');

INSERT INTO Pedidos (id, clienteId, empleadoId, fechaRealizacion, fechaEnvio, direccionEntrega, estado)
VALUES (12, 5, 2, '2026-12-12', NULL, 'Calle de la Fuente 5, Jaén', 'Pendiente');

-- 11. LineasVenta

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (1, 1, 1, 2, 2, 50.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (2, 2, 8, 2, 3, 24.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (3, 2, 9, 2, 2, 8.50);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (4, 2, 10, 2, 2, 3.50);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (5, 3, 13, 3, 1, 199.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (6, 3, 11, 3, 1, 18.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (7, 4, 7, 1, 6, 4.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (8, 4, 6, 1, 2, 14.50);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (9, 5, 4, 1, 3, 20.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (10, 5, 5, 1, 2, 9.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (11, 6, 1, 1, 3, 50.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (12, 6, 3, 1, 2, 5.50);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (13, 7, 8, 2, 7, 24.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (14, 7, 9, 2, 3, 8.50);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (15, 7, 10, 2, 6, 3.50);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (16, 8, 14, 3, 2, 299.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (17, 8, 12, 3, 1, 39.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (18, 9, 1, 1, 2, 50.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (19, 9, 2, 1, 1, 12.50);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (20, 10, 15, 3, 2, 25.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (21, 10, 5, 3, 6, 9.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (22, 11, 11, 2, 2, 18.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (23, 11, 12, 2, 1, 39.00);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (24, 12, 6, 1, 1, 14.50);

INSERT INTO LineasVenta (id, pedidoId, productoId, almacenId, cantidad, precioUnitario)
VALUES (25, 12, 7, 1, 4, 4.00);
