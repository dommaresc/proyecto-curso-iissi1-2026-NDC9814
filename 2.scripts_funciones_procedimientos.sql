USE SmartStorage;

DELIMITER //

-- Funcion para calcular el stock disponible

CREATE FUNCTION calcularStock(p_productoID VARCHAR(20), p_almacenID INT)
RETURNS INT
BEGIN
    DECLARE compras INT;
    DECLARE ventas INT;

    SELECT SUM(cantidadProductos) INTO compras
    FROM LineasCompra
    WHERE productoID = p_productoID
    AND almacenID = p_almacenID;

    SELECT SUM(cantidadProductos) INTO ventas
    FROM LineasVenta
    WHERE productoID = p_productoID
    AND almacenID = p_almacenID;

    IF compras IS NULL THEN
        SET compras = 0;
    END IF;

    IF ventas IS NULL THEN
        SET ventas = 0;
    END IF;

    RETURN compras - ventas;
END //


-- Funcion para calcular el precio total de un pedido

CREATE FUNCTION calcularTotalPedido(p_pedidoID INT)
RETURNS DECIMAL(10,2)
BEGIN
    DECLARE total DECIMAL(10,2);

    SELECT SUM(cantidadProductos * precioUnitario) INTO total
    FROM LineasVenta
    WHERE pedidoID = p_pedidoID;

    IF total IS NULL THEN
        SET total = 0;
    END IF;

    RETURN total;
END //


-- Procedimiento para registrar una compra

CREATE PROCEDURE registrarCompra(
    p_productoID VARCHAR(20),
    p_almacenID INT,
    p_empleadoID INT,
    p_cantidad INT,
    p_precio DECIMAL(10,2)
)
BEGIN
    INSERT INTO LineasCompra (
        productoID, almacenID, empleadoID,
        cantidadProductos, precioUnitario
    )
    VALUES (
        p_productoID, p_almacenID, p_empleadoID,
        p_cantidad, p_precio
    );
END //


-- Procedimiento para crear un pedido con una linea de venta

CREATE PROCEDURE crearPedido(
    p_clienteID INT,
    p_empleadoID INT,
    p_direccion VARCHAR(200),
    p_productoID VARCHAR(20),
    p_almacenID INT,
    p_cantidad INT,
    p_precio DECIMAL(10,2)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error al crear el pedido';
    END;

    START TRANSACTION;

    INSERT INTO Pedidos (
        fechaRealizacion, direccionEntrega,
        estado, clienteID, empleadoID
    )
    VALUES (
        SYSDATE(), p_direccion,
        'Pendiente', p_clienteID, p_empleadoID
    );

    INSERT INTO LineasVenta
    VALUES (
        LAST_INSERT_ID(), p_productoID, p_almacenID,
        p_cantidad, p_precio
    );

    COMMIT;
END //

DELIMITER ;
