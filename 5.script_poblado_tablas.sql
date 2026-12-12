USE SmartStorage;

INSERT INTO Categorias VALUES
(1, 'Herramientas', 'herramientas de trabajo');

INSERT INTO Almacenes VALUES
(1, 'almacen central', 'sevilla', 'a', '2');

INSERT INTO Usuarios VALUES
(1, 'jose@ejemplo.com', 'jose lopez', 'clave1'),
(2, 'carlos@ejemplo.com', 'carlos gomez', 'clave2'),
(3, 'manolo@ejemplo.com', 'ferreteria manolo', 'clave3');

INSERT INTO Clientes VALUES
(1, '612345678');

INSERT INTO Empleados VALUES
(2, 'encargado', '2025-01-15', 1);

INSERT INTO Proveedores VALUES
(3, '623456789');

INSERT INTO Productos VALUES
('PROD-101', 'taladro', 45, 2.5, 'taladro electrico', 1, 3),
('PROD-202', 'martillo', 15, 0.75, 'martillo de acero', 1, 3);

INSERT INTO Stock VALUES
('PROD-101', 1, 5),
('PROD-202', 1, 10);

INSERT INTO LineasCompra VALUES
(1, 10, 25, 2, 1, 'PROD-101');


-- creacion de un pedido de dos taladros

CALL crearPedido(1, 2, 'calle mayor 12', 'PROD-101', 1, 2, 45);


-- compra de 50 martillos

CALL registrarCompra('PROD-202', 1, 2, 50, 8);


-- consulta del stock disponible

SELECT calcularStock('PROD-101', 1);


-- consulta del precio total del pedido

SELECT calcularTotalPedido(1);


-- consulta del numero de pedidos pendientes

CALL contarPedidosPendientes();
