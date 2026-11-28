CREATE TABLE IF NOT EXISTS direccion_despacho (
    id_direccion  BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_usuario    BIGINT       NOT NULL,
    calle         VARCHAR(150) NOT NULL,
    numero        VARCHAR(20),
    comuna        VARCHAR(100) NOT NULL,
    ciudad        VARCHAR(100) NOT NULL,
    referencia    VARCHAR(150)
);

CREATE TABLE IF NOT EXISTS carrito (
    id_carrito      BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_usuario      BIGINT   NOT NULL UNIQUE,
    fecha_creacion  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS carrito_producto (
    id_carrito   BIGINT NOT NULL,
    id_producto  BIGINT NOT NULL,
    cantidad     INT    NOT NULL DEFAULT 1,
    PRIMARY KEY (id_carrito, id_producto),
    CONSTRAINT carrito_prod_cantidad_ck CHECK (cantidad > 0),
    CONSTRAINT carrito_prod_carrito_fk FOREIGN KEY (id_carrito) REFERENCES carrito (id_carrito) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS pedido (
    id_pedido        BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_usuario       BIGINT        NOT NULL,
    id_direccion     BIGINT        NOT NULL,
    subtotal         DECIMAL(10,2) NOT NULL,
    costo_despacho   DECIMAL(10,2) NOT NULL DEFAULT 0,
    monto_total      DECIMAL(10,2) NOT NULL,
    estado           VARCHAR(20)   NOT NULL DEFAULT 'PENDIENTE_PAGO',
    fecha_creacion   DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pedido_estado_ck CHECK (estado IN ('PENDIENTE_PAGO', 'SOLICITADO', 'EN_PREPARACION', 'PAGO_RECHAZADO')),
    CONSTRAINT pedido_direccion_fk FOREIGN KEY (id_direccion) REFERENCES direccion_despacho (id_direccion)
);

CREATE TABLE IF NOT EXISTS pedido_producto (
    id_pedido        BIGINT        NOT NULL,
    id_producto      BIGINT        NOT NULL,
    cantidad         INT           NOT NULL DEFAULT 1,
    precio_unitario  DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_pedido, id_producto),
    CONSTRAINT pedido_prod_cantidad_ck CHECK (cantidad > 0),
    CONSTRAINT pedido_prod_pedido_fk FOREIGN KEY (id_pedido) REFERENCES pedido (id_pedido) ON DELETE CASCADE
);
