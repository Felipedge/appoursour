CREATE TABLE IF NOT EXISTS producto (
    id_producto      BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre_comercial VARCHAR(150)   NOT NULL,
    descripcion      VARCHAR(500),
    precio_unitario  DECIMAL(10,2)  NOT NULL,
    stock_simulado   INT            NOT NULL DEFAULT 0,
    activo           BOOLEAN        NOT NULL DEFAULT TRUE,
    CONSTRAINT producto_precio_ck CHECK (precio_unitario >= 0),
    CONSTRAINT producto_stock_ck CHECK (stock_simulado >= 0)
);
