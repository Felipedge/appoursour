-- Un pedido pagado de ejemplo del usuario 1 (consumidor@oursour.cl) para que las métricas de ventas tengan datos
INSERT IGNORE INTO direccion_despacho (id_direccion, id_usuario, calle, numero, comuna, ciudad, referencia) VALUES
(1, 1, 'Av. Providencia', '1234', 'Providencia', 'Santiago', 'Depto 501');

INSERT IGNORE INTO pedido (id_pedido, id_usuario, id_direccion, subtotal, costo_despacho, monto_total, estado, fecha_creacion) VALUES
(1, 1, 1, 22980.00, 3990.00, 26970.00, 'SOLICITADO', '2026-11-10 19:30:00');

INSERT IGNORE INTO pedido_producto (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 1, 7990.00),
(1, 5, 1, 14990.00);
