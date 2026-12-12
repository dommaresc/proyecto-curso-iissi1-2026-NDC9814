USE SmartStorage;

DELIMITER //

-- RN.02: Un cliente o proveedor no puede registrarse como empleado

CREATE TRIGGER comprobarEmpleado
BEFORE INSERT ON Empleados
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT * FROM Clientes
        WHERE usuarioID = NEW.usuarioID
    ) OR EXISTS (
        SELECT * FROM Proveedores
        WHERE usuarioID = NEW.usuarioID
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El usuario ya tiene otro tipo';
    END IF;
END //


-- RN.07: No se puede vender mas stock del disponible

CREATE TRIGGER comprobarStock
BEFORE INSERT ON LineasVenta
FOR EACH ROW
BEGIN
    IF NEW.cantidadProductos >
       calcularStock(NEW.productoID, NEW.almacenID) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Stock insuficiente';
    END IF;
END //


-- RN.04: Un pedido debe tener al menos una linea de venta

CREATE TRIGGER comprobarLineasPedido
BEFORE DELETE ON LineasVenta
FOR EACH ROW
BEGIN
    IF (SELECT COUNT(*) FROM LineasVenta
        WHERE pedidoID = OLD.pedidoID) <= 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El pedido debe tener al menos una linea';
    END IF;
END //


-- Asignar la fecha de envio cuando se envia un pedido

CREATE TRIGGER fechaEnvioPedido
BEFORE UPDATE ON Pedidos
FOR EACH ROW
BEGIN
    IF NEW.estado = 'Enviado' AND NEW.fechaEnvio IS NULL THEN
        SET NEW.fechaEnvio = SYSDATE();
    END IF;
END //


-- Evitar modificar las lineas de venta registradas

CREATE TRIGGER protegerVenta
BEFORE UPDATE ON LineasVenta
FOR EACH ROW
BEGIN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'No se puede modificar una venta registrada';
END //

DELIMITER ;
