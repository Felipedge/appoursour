CREATE TABLE IF NOT EXISTS pago (
    id_pago     BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_pedido   BIGINT        NOT NULL UNIQUE,
    monto       DECIMAL(10,2) NOT NULL,
    metodo      VARCHAR(30),
    estado      VARCHAR(20)   NOT NULL,
    fecha_pago  DATETIME      DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pago_estado_ck CHECK (estado IN ('APROBADO', 'RECHAZADO'))
);
