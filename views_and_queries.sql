SELECT 
    p.id_pedido,
    p.fecha_pedido,
    c.nombre_completo,
    s.nombre_sede
FROM pedidos AS p
INNER JOIN clientes AS c
    ON p.id_cliente = c.id_cliente
INNER JOIN sedes AS s
    ON p.id_sede = s.id_sede;

SELECT
    dp.id_pedido,
    pr.nombre AS producto,
    dp.cantidad,
    dp.subtotal
FROM detalle_pedido AS dp
INNER JOIN productos AS pr
    ON dp.id_producto = pr.id_producto
ORDER BY dp.id_pedido;