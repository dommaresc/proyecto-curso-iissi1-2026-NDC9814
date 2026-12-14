-- 1. Comprobar al dar de alta a un empleado si el usuario ya tiene otro perfil

DELIMITER //
CREATE OR REPLACE TRIGGER tInsertarEmpleado
BEFORE INSERT ON empleados FOR EACH ROW
BEGIN
	DECLARE numClientes INT;
	DECLARE numProveedores INT;
	
	SET numClientes = (SELECT COUNT(*) FROM clientes WHERE usuarioId = NEW.usuarioId);
	SET numProveedores = (SELECT COUNT(*) FROM proveedores WHERE usuarioId = NEW.usuarioId);
	
	IF (numClientes > 0 OR numProveedores > 0) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El usuario ya es cliente o proveedor';
	END IF;
END //
DELIMITER ;

-- 2. Evitar que una categoria se asigne a sí misma como categoría padre

DELIMITER //
CREATE OR REPLACE TRIGGER tCategoriaPadre
BEFORE UPDATE ON categorias FOR EACH ROW
BEGIN
	IF (NEW.categoriaPadre = NEW.id) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Una categoría no puede ser su propia categoría padre';
	END IF;
END //
DELIMITER ;


-- 3. Impedir que un pedido se quede sin líneas al borrar una línea de venta

DELIMITER //
CREATE OR REPLACE TRIGGER tUltimaLinea
BEFORE DELETE ON lineasventa FOR EACH ROW 
BEGIN
	DECLARE numLineas INT;
	SET numLineas = (SELECT COUNT(*) FROM lineasventa WHERE pedidoId = OLD.pedidoId);
	
	IF (numLineas = 1) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se puede borrar la última línea del pedido';
	END IF;
END //
DELIMITER ;


-- 4. Conservar el precio unitario original de cada compra

DELIMITER //
CREATE OR REPLACE TRIGGER tPrecioCompra
BEFORE UPDATE ON lineascompra FOR EACH ROW 
BEGIN 
	IF (NOT(NEW.precioUnitario = OLD.precioUnitario)) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se puede cambiar el precio de una compra registrada';
	END IF;
END //
DELIMITER ;

-- 5. Completar la fecha de envío si se actualiza el pedido y falta la fecha

DELIMITER //
CREATE OR REPLACE TRIGGER tFechaEnvio
BEFORE UPDATE ON pedidos FOR EACH ROW 
BEGIN
	IF (NEW.estado IN ('Enviado', 'Entregado') AND NEW.fechaEnvio IS NULL) THEN
		SET NEW.fechaEnvio = SYSDATE();
	END IF;
END //
DELIMITER ;
