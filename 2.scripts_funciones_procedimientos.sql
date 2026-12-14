-- FUNCIONES

-- 1. Contar los productos de una categoria

DELIMITER //
CREATE OR REPLACE FUNCTION fNumProductosCategoria(pCategoria VARCHAR(64)) RETURNS INT
BEGIN
	RETURN (
		SELECT COUNT(*)
		FROM productos P, categorias C
		WHERE P.categoriaId = C.id AND C.nombre = pCategoria
	);
END//
DELIMITER ;

-- 2. Sumar el total de stock de un producto

DELIMITER //
CREATE OR REPLACE FUNCTION fStockTotal(pCodigo VARCHAR(32)) RETURNS BIGINT
BEGIN
	RETURN (
		SELECT SUM(S.cantidadDisponible)
		FROM stock S, productos P
		WHERE S.productoId = P.id AND P.codigo = pCodigo
	);
END //
DELIMITER ;


-- 3. Contar los pedidos de un cliente
DELIMITER //
CREATE OR REPLACE FUNCTION fNumPedidosCliente(pClienteId INT) RETURNS INT
BEGIN
	RETURN (
		SELECT COUNT(*)
		FROM pedidos 
		WHERE clienteId = pClienteId
	);
END //
DELIMITER ;


-- 4. Contar las lineas de un pedido

DELIMITER //
CREATE OR REPLACE FUNCTION fNumLineasPedido(pPedidoId INT) RETURNS INT
BEGIN
	RETURN (
		SELECT COUNT(*)
		FROM lineasventa 
		WHERE pedidoId = pPedidoId
	);
END //
DELIMITER ;


-- 5. Calcular el importe total de un pedido

DELIMITER // 
CREATE OR REPLACE FUNCTION fTotalPedido(pPedidoId INT) RETURNS DECIMAL(30,2)
BEGIN
	RETURN (
		SELECT SUM(precioTotal)
		FROM lineasventa
		WHERE pedidoId = pPedidoId
	);
END //
DELIMITER ;


-- PROCEDIMIENTOS

-- 1. Registrar el usuario y el cliente
DELIMITER //
CREATE OR REPLACE PROCEDURE
	pRegistrarCliente(pNombreUsuario VARCHAR(64), pEmail VARCHAR(100),
							pContrasena VARCHAR(100), pTelefono INT, pDireccion VARCHAR(255),
							pPreferencias TEXT)

BEGIN
	DECLARE nuevoUsuario INT;
	
	IF (pTelefono IS NULL OR pTelefono < 100000000 OR pTelefono > 999999999) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El teléfono debe tener 9 cifras';
	END IF;
	
	IF (pDireccion IS NULL) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Falta la dirección';
	END IF;
	
	INSERT INTO usuarios (nombreUsuario, email, contrasena)
	VALUES (pNombreUsuario, pEmail, pContrasena);
	
	SET nuevoUsuario = (SELECT id FROM usuarios WHERE email = pEmail);
	
	INSERT INTO clientes (usuarioId, telefono, direccion, preferencias)
	VALUES (nuevoUsuario, pTelefono, pDireccion, pPreferencias);
END//
DELIMITER ;

-- 2. Registrar una compra y sumar las unidades recibidas

DELIMITER //
CREATE OR REPLACE PROCEDURE 
	pRegistrarCompra(pProductoId INT, pEmpleadoId INT, pAlmacenId INT,
							pCantidad INT, pPrecioUnitario DECIMAL(10,2), pNumeroLote VARCHAR(64))
BEGIN 
	DECLARE proveedor INT;
	DECLARE existeStock INT;
	
	SET proveedor = (SELECT proveedorId FROM productos WHERE id = pProductoId);
	
	INSERT INTO lineascompra (proveedorId, productoId, empleadoId, almacenId,
                              fecha, numeroLote, cantidad, precioUnitario)
   VALUES (proveedor, pProductoId, pEmpleadoId, pAlmacenId,
            SYSDATE(), pNumeroLote, pCantidad, pPrecioUnitario);
            
	SET existeStock = (SELECT COUNT(*) FROM stock WHERE productoId = pProductoId AND almacenId = pAlmacenId);
	
	IF (existeStock = 0) THEN
		INSERT INTO stock (productoId, almacenId, cantidadDisponible)
		VALUES (pProductoId, pAlmacenId, pCantidad);
	END IF;
	
	IF (existeStock = 1) THEN
		UPDATE stock SET cantidadDisponible = cantidadDisponible + pCantidad
		WHERE productoId = pProductoId AND almacenId = pAlmacenId;
	END IF;
END //
DELIMITER ;

-- 3. Añadir una línea a un pedido pendiente y descontar unidades vendidas
DELIMITER //
CREATE OR REPLACE PROCEDURE
    pAgregarLineaPedido(pPedidoId INT, pProductoId INT, pAlmacenId INT, pCantidad INT)
BEGIN
   DECLARE estadoPedido VARCHAR(32);
   DECLARE unidades INT;
   DECLARE precioActual DECIMAL(10,2);

   SET estadoPedido = (SELECT estado FROM pedidos WHERE id = pPedidoId);

   IF (estadoPedido IS NULL OR NOT (estadoPedido = 'Pendiente')) THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El pedido debe existir y estar pendiente';
   END IF;

   SET unidades = (SELECT cantidadDisponible - cantidadMinima FROM stock
                  WHERE productoId = pProductoId AND almacenId = pAlmacenId);

   IF (unidades IS NULL OR pCantidad > unidades) THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No hay stock suficiente';
   END IF;

   SET precioActual = (SELECT precio FROM productos WHERE id = pProductoId);

   INSERT INTO lineasventa (pedidoId, productoId, almacenId, cantidad, precioUnitario)
   VALUES (pPedidoId, pProductoId, pAlmacenId, pCantidad, precioActual);

   UPDATE stock SET cantidadDisponible = cantidadDisponible - pCantidad
   WHERE productoId = pProductoId AND almacenId = pAlmacenId;
END //
DELIMITER ;

-- 4. Crear un pedido con su primera línea.
DELIMITER //
CREATE OR REPLACE PROCEDURE
    pCrearPedido(pClienteId INT, pEmpleadoId INT, pDireccionEntrega VARCHAR(255),
                 pProductoId INT, pAlmacenId INT, pCantidad INT)
BEGIN
   DECLARE ventaValida INT;
   DECLARE nuevoPedido INT;

   SET ventaValida = (SELECT COUNT(*)
                     FROM productos P, stock S
                     WHERE P.id = S.productoId AND P.id = pProductoId
                        AND S.almacenId = pAlmacenId AND P.precio > 0
                        AND pCantidad > 0
                        AND S.cantidadDisponible - pCantidad >= S.cantidadMinima);

   IF (ventaValida = 0) THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Revisa el producto, el precio, la cantidad y el stock';
   END IF;

   IF (pDireccionEntrega IS NULL) THEN
      SET pDireccionEntrega = (SELECT direccion FROM clientes WHERE id = pClienteId);
   END IF;

   INSERT INTO pedidos (clienteId, empleadoId, fechaRealizacion, direccionEntrega)
   VALUES (pClienteId, pEmpleadoId, SYSDATE(), pDireccionEntrega);

   SET nuevoPedido = (SELECT MAX(id) FROM pedidos WHERE clienteId = pClienteId);
   CALL pAgregarLineaPedido(nuevoPedido, pProductoId, pAlmacenId, pCantidad);
END //
DELIMITER ;

-- 5. Cambiar el estado del pedido y guardar la primera fecha de envío.
DELIMITER //
CREATE OR REPLACE PROCEDURE
    pCambiarEstadoPedido(pPedidoId INT, pEstado VARCHAR(32))
BEGIN
   DECLARE pedido ROW TYPE OF pedidos;
   DECLARE numLineas INT;

   SELECT * INTO pedido FROM pedidos WHERE id = pPedidoId;

   IF (pedido.id IS NULL OR pedido.estado = 'Entregado') THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El pedido no existe o ya se entregó';
   END IF;

   IF (pEstado IS NULL OR NOT (pEstado IN ('Pendiente', 'En preparacion', 'Enviado', 'Entregado'))) THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Estado no válido';
   END IF;

   SET numLineas = fNumLineasPedido(pPedidoId);

   IF (numLineas = 0 AND NOT (pEstado = 'Pendiente')) THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El pedido no tiene líneas de venta';
   END IF;

   IF (pEstado IN ('Enviado', 'Entregado') AND pedido.fechaEnvio IS NULL) THEN
      UPDATE pedidos SET fechaEnvio = SYSDATE() WHERE id = pPedidoId;
   END IF;

   UPDATE pedidos SET estado = pEstado WHERE id = pPedidoId;
END //
DELIMITER ;

