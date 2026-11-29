CREATE TABLE IF NOT EXISTS ingrediente (
    id_ingrediente  BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL,
    categoria       VARCHAR(50)  NOT NULL,
    id_producto     BIGINT,
    CONSTRAINT ingrediente_categoria_ck CHECK (categoria IN
        ('DESTILADO', 'LICOR', 'FRUTA', 'JUGO', 'MIXER', 'OUR_SOUR', 'OTRO'))
);

CREATE TABLE IF NOT EXISTS receta (
    id_receta          BIGINT AUTO_INCREMENT PRIMARY KEY,
    titulo             VARCHAR(150) NOT NULL,
    tipo               VARCHAR(20)  NOT NULL DEFAULT 'COCTEL',
    pasos_preparacion  TEXT         NOT NULL,
    id_producto        BIGINT,
    CONSTRAINT receta_tipo_ck CHECK (tipo IN ('COCTEL', 'MOCKTAIL'))
);

CREATE TABLE IF NOT EXISTS receta_ingrediente (
    id_receta       BIGINT NOT NULL,
    id_ingrediente  BIGINT NOT NULL,
    dosificacion    VARCHAR(50),
    PRIMARY KEY (id_receta, id_ingrediente),
    CONSTRAINT rec_ing_receta_fk FOREIGN KEY (id_receta) REFERENCES receta (id_receta) ON DELETE CASCADE,
    CONSTRAINT rec_ing_ingrediente_fk FOREIGN KEY (id_ingrediente) REFERENCES ingrediente (id_ingrediente)
);
