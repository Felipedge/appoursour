-- Los ingredientes 1 a 10 son productos del catálogo (id_producto igual al de ms_catalogo)
INSERT IGNORE INTO ingrediente (id_ingrediente, nombre, categoria, id_producto) VALUES
(1,  'Pisco 35°',        'DESTILADO', 1),
(2,  'Ron blanco',       'DESTILADO', 2),
(3,  'Ron dorado',       'DESTILADO', 3),
(4,  'Vodka',            'DESTILADO', 4),
(5,  'Gin',              'DESTILADO', 5),
(6,  'Tequila blanco',   'DESTILADO', 6),
(7,  'Whisky',           'DESTILADO', 7),
(8,  'Licor de naranja', 'LICOR',     8),
(9,  'Vermut rojo',      'LICOR',     9),
(10, 'Licor de café',    'LICOR',     10),
(11, 'Limón',            'FRUTA',     NULL),
(12, 'Azúcar',           'OTRO',      NULL),
(13, 'Clara de huevo',   'OTRO',      NULL),
(14, 'Menta',            'OTRO',      NULL),
(15, 'Soda',             'MIXER',     NULL),
(16, 'Agua tónica',      'MIXER',     NULL),
(17, 'Jugo de naranja',  'JUGO',      NULL);

INSERT IGNORE INTO receta (id_receta, titulo, tipo, pasos_preparacion, id_producto) VALUES
(1, 'Pisco Sour',   'COCTEL',   '1. Agregar pisco, jugo de limón, azúcar y clara a la coctelera.\n2. Batir con hielo 15 segundos.\n3. Colar en vaso corto.', 1),
(2, 'Mojito',       'COCTEL',   '1. Machacar menta con azúcar y limón.\n2. Agregar hielo y ron.\n3. Completar con soda.', 2),
(3, 'Gin Tonic',    'COCTEL',   '1. Llenar copa con hielo.\n2. Agregar gin.\n3. Completar con agua tónica.', 5),
(4, 'Limonada',     'MOCKTAIL', '1. Mezclar jugo de limón con azúcar.\n2. Agregar agua y hielo.', NULL),
(5, 'Gin Sour',     'COCTEL',   '1. Agregar gin, limón, azúcar y clara a la coctelera.\n2. Batir con hielo.\n3. Colar en vaso corto.', 5),
(6, 'Naranja Soda', 'MOCKTAIL', '1. Servir jugo de naranja con hielo.\n2. Completar con soda.', NULL);

INSERT IGNORE INTO receta_ingrediente (id_receta, id_ingrediente, dosificacion) VALUES
(1, 1, '90 ml'), (1, 11, '30 ml'), (1, 12, '1 cucharada'), (1, 13, '1 unidad'),
(2, 2, '60 ml'), (2, 14, '8 hojas'), (2, 12, '2 cucharaditas'), (2, 11, '30 ml'), (2, 15, '100 ml'),
(3, 5, '50 ml'), (3, 16, '150 ml'),
(4, 11, '60 ml'), (4, 12, '2 cucharadas'),
(5, 5, '60 ml'), (5, 11, '30 ml'), (5, 12, '1 cucharada'), (5, 13, '1 unidad'),
(6, 17, '150 ml'), (6, 15, '100 ml');
