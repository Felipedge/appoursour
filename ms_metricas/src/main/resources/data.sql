-- Búsquedas y consultas de ejemplo para que el panel de métricas muestre datos
INSERT IGNORE INTO busqueda (id_busqueda, id_usuario, fecha_busqueda) VALUES
(1, 1, '2026-11-01 18:00:00'),
(2, 1, '2026-11-05 20:15:00'),
(3, 1, '2026-11-12 21:40:00'),
(4, 1, '2026-11-18 19:05:00'),
(5, 1, '2026-11-22 22:30:00');

INSERT IGNORE INTO busqueda_ingrediente (id_busqueda, id_ingrediente) VALUES
(1, 1), (1, 11), (1, 12),
(2, 5), (2, 16),
(3, 5), (3, 11), (3, 12), (3, 13),
(4, 1), (4, 11), (4, 12), (4, 13),
(5, 2), (5, 14), (5, 11);

INSERT IGNORE INTO consulta_receta (id_consulta, id_usuario, id_receta, fecha_consulta) VALUES
(1, 1, 1, '2026-11-01 18:02:00'),
(2, 1, 3, '2026-11-05 20:16:00'),
(3, 1, 5, '2026-11-12 21:42:00'),
(4, 1, 1, '2026-11-18 19:06:00'),
(5, 1, 2, '2026-11-22 22:31:00');
