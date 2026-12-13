-- 1. Consultar identificador de la categoria Herramientas
SELECT id, nombre
FROM categorias
WHERE nombre = 'Herramientas';

-- 2. Consultar los productos con stock bajo
SELECT productoId, almacenId, cantidadDisponible, cantidadMinima
FROM stock
WHERE cantidadDisponible <= cantidadMinima;

-- 3. Consultar pedidos pendientes
SELECT id, fechaRealizacion, clienteId
FROM pedidos
WHERE estado = 'Pendiente';

-- 4. Consultar los productos de Herramientas de menor a mayor precio
SELECT productos.codigo, productos.nombre, productos.precio
FROM productos, categorias
WHERE productos.categoriaId = categorias.id AND categorias.nombre = 'Herramientas'
ORDER BY productos.precio ASC;

-- 5. Consultar ubicacion y stock de cada producto del almacen
SELECT stock.productoId, almacenes.nombre, almacenes.zona,
		almacenes.pasillo, almacenes.estanteria, stock.cantidadDisponible
FROM stock, almacenes
WHERE stock.almacenId = almacenes.id
ORDER BY stock.productoId, almacenes.nombre;

-- 6. Contar cuántos pedidos hay en cada estado de mayor a menor
SELECT estado, COUNT(*) AS numeroPedidos
FROM pedidos
GROUP BY estado
ORDER BY numeroPedidos DESC;

-- 7. Consultar el precio mínimo, máximo y medio de cada categoría de productos
SELECT categorias.nombre, MIN(precio) AS precioMinimo,
		MAX(precio) AS precioMaximo, AVG(precio) AS precioMedio
FROM productos, categorias
WHERE productos.categoriaId = categorias.id
GROUP BY categorias.nombre;

-- 8. Calcular el importe total de cada pedido con línea de venta
SELECT pedidoId, SUM(precioTotal) AS importePedido
FROM lineasventa 
GROUP BY pedidoId
ORDER BY importePedido DESC;

-- 9. Consultar las unidades compradas y el importe total por proveedor
SELECT proveedorId, SUM(cantidad) AS unidadesCompradas,
		SUM(precioTotal) AS importeCompras
FROM lineascompra
GROUP BY proveedorId
ORDER BY importeCompras DESC;

-- 10. Consultar los clientes que han realizado más de un pedido
SELECT clienteId, COUNT(*) AS numeroPedidos
FROM pedidos
GROUP BY clienteId
HAVING COUNT(*) > 1
ORDER BY numeroPedidos DESC;

    SELECT total;
END //

DELIMITER ;
