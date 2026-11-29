-- Cuentas de prueba (clave de ambas: 12345678, guardada con BCrypt)
INSERT IGNORE INTO usuario (id_usuario, nombre, email, password_hash, rol, fecha_registro) VALUES
(1, 'Felipe Palma', 'consumidor@oursour.cl', '$2a$10$VlKenqiAsITSRY5MJ8T.SO2UbkhqRhmsQwXQNzjCbreDrj9lLhk6O', 'CONSUMIDOR', '2026-09-20 10:15:00'),
(2, 'Admin', 'admin@oursour.cl', '$2a$10$VlKenqiAsITSRY5MJ8T.SO2UbkhqRhmsQwXQNzjCbreDrj9lLhk6O', 'ADMIN', '2026-09-01 09:00:00');
