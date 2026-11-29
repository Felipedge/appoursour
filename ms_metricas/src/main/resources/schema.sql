CREATE TABLE IF NOT EXISTS busqueda (
    id_busqueda     BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_usuario      BIGINT   NOT NULL,
    fecha_busqueda  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS busqueda_ingrediente (
    id_busqueda     BIGINT NOT NULL,
    id_ingrediente  BIGINT NOT NULL,
    PRIMARY KEY (id_busqueda, id_ingrediente),
    CONSTRAINT bus_ing_busqueda_fk FOREIGN KEY (id_busqueda) REFERENCES busqueda (id_busqueda) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS consulta_receta (
    id_consulta      BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_usuario       BIGINT   NOT NULL,
    id_receta        BIGINT   NOT NULL,
    fecha_consulta   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);
