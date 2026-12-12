USE SmartStorage;

-- Consultar los productos de una categoria

SELECT Productos.nombre, Productos.precio
FROM Productos
JOIN Categorias
ON Productos.categoriaID = Categorias.categoriaID
WHERE Categorias.nombreCategoria = 'Herramientas';


-- Consultar el stock de un producto

SELECT productoID, almacenID,
       calcularStock(productoID, almacenID) AS cantidadDisponible
FROM Stock
WHERE productoID = 'PROD-101';


-- Consultar los productos con stock bajo

SELECT productoID, almacenID
FROM Stock
WHERE calcularStock(productoID, almacenID) < cantidadMinima;


-- Consultar los pedidos pendientes

SELECT pedidoID, fechaRealizacion, clienteID
FROM Pedidos
WHERE estado = 'Pendiente';


DELIMITER //

-- Cursor para contar los pedidos pendientes

CREATE PROCEDURE contarPedidosPendientes()
BEGIN
    DECLARE fin INT DEFAULT 0;
    DECLARE pedido INT;
    DECLARE total INT DEFAULT 0;

    DECLARE cursorPedidos CURSOR FOR
        SELECT pedidoID FROM Pedidos
        WHERE estado = 'Pendiente';

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET fin = 1;

    OPEN cursorPedidos;

    WHILE fin = 0 DO
        FETCH cursorPedidos INTO pedido;

        IF fin = 0 THEN
            SET total = total + 1;
        END IF;
    END WHILE;

    CLOSE cursorPedidos;

    SELECT total;
END //

DELIMITER ;
