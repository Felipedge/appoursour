# Our Sour – Backend

Backend de la app Our Sour (DSY1105). Seis microservicios Spring Boot 4.1 con Java 21, JPA, MySQL,
Spring Security, JWT (HS256) y BCrypt. Cada servicio tiene su propia base de datos.

| Servicio      | Puerto | Base de datos | Responsabilidad |
|---------------|--------|---------------|-----------------|
| `ms-usuarios` | 8081   | `db_usuarios` | Registro, login (emite el JWT), datos del usuario, listado para el admin |
| `ms_catalogo` | 8082   | `db_catalogo` | Productos Our Sour: listar, crear, editar, borrado lógico, activar, descontar stock |
| `ms_metricas` | 8083   | `db_metricas` | Búsquedas y consultas de recetas; resumen, rankings y tendencias para el admin |
| `ms_recetas`  | 8084   | `db_recetas`  | Ingredientes, recetas y motor de recomendación por ingredientes disponibles |
| `ms_pedido`   | 8085   | `db_pedido`   | Carrito, direcciones de despacho y pedidos (despacho gratis desde $50.000, si no $3.990) |
| `ms_pago`     | 8086   | `db_pago`     | Pago simulado (sandbox): una tarjeta que termina en `0000` es rechazada |

## Cómo ejecutarlo

1. Tener **MySQL 8** corriendo en `localhost:3306` con usuario `root` y clave `root`
   (o definir las variables `DB_USER` y `DB_PASSWORD`).
2. Abrir cada carpeta `ms_*` en IntelliJ y ejecutar su clase `Ms...Application`, o en una terminal:
   ```
   cd ms-usuarios && ./mvnw spring-boot:run
   ```
3. No hay que crear nada a mano: cada servicio crea su base (`createDatabaseIfNotExist=true`),
   sus tablas (`schema.sql`) y los datos de prueba (`data.sql`) al arrancar. Los scripts usan
   `CREATE TABLE IF NOT EXISTS` e `INSERT IGNORE`, así que se pueden ejecutar muchas veces.

Orden recomendado: `ms-usuarios`, `ms_catalogo`, `ms_recetas`, `ms_metricas`, `ms_pedido`, `ms_pago`.

### Cuentas de prueba

| Correo                  | Clave      | Rol        |
|-------------------------|------------|------------|
| `consumidor@oursour.cl` | `12345678` | CONSUMIDOR |
| `admin@oursour.cl`      | `12345678` | ADMIN      |

## Seguridad

- `POST /api/auth/login` y `POST /api/auth/register` son públicos y devuelven `{token, tipo, usuario}`.
- El resto de `/api/**` exige `Authorization: Bearer <token>`. Todos los servicios validan el mismo JWT
  (`jwt.secret` / variable `JWT_SECRET`, idéntica en los 6).
- Las rutas de administrador revisan el rol del token (`ADMIN`); un consumidor recibe `403`.
- Las rutas `/internal/**` son solo para llamadas entre microservicios y exigen el header
  `X-Internal-Key` (variable `INTERNAL_KEY`). La app nunca la conoce.
- Los errores responden JSON: `{"timestamp", "status", "error", "mensaje", "campos"}`.

## Endpoints principales

**ms-usuarios (8081)**
- `POST /api/auth/register` · `POST /api/auth/login`
- `GET /api/usuarios/me` · `GET /api/usuarios` (ADMIN)

**ms_catalogo (8082)**
- `GET /api/productos` (activos) · `GET /api/productos/{id}` · `GET /api/productos/admin` (ADMIN, incluye inactivos)
- `POST /api/productos` · `PUT /api/productos/{id}` · `DELETE /api/productos/{id}` (borrado lógico) · `PATCH /api/productos/{id}/activar` (ADMIN)

**ms_recetas (8084)**
- `GET /api/ingredientes?categoria=` · `GET /api/ingredientes/frecuentes` · `GET /api/ingredientes/{id}`
- `GET /api/recetas` · `GET /api/recetas/{id}` · `POST /api/recetas/recomendar` con `{"ingredientes":[1,11,12]}`
- CRUD de ingredientes y recetas (ADMIN)

**ms_pedido (8085)**
- `GET /api/carrito` · `POST /api/carrito/productos` · `PATCH /api/carrito/productos/{id}` · `DELETE /api/carrito/productos/{id}` · `DELETE /api/carrito`
- `GET/POST /api/direcciones` · `PUT/DELETE /api/direcciones/{id}`
- `GET /api/pedidos` · `GET /api/pedidos/{id}` · `POST /api/pedidos` · `PATCH /api/pedidos/{id}/estado` (ADMIN)

**ms_pago (8086)**
- `POST /api/pagos` con `{"idPedido", "metodo", "numeroTarjeta"}` · `GET /api/pagos` (ADMIN)

**ms_metricas (8083, ADMIN)**
- `GET /api/metricas/resumen` · `/ingredientes-mas-buscados` · `/recetas-mas-consultadas`
- `/combinaciones-frecuentes` · `/productos-mas-vendidos` · `/tendencias?dias=30`

Las búsquedas y consultas de recetas las registra `ms_recetas` en `ms_metricas`; las ventas salen de `ms_pedido`.

## Pruebas

Cada servicio tiene pruebas unitarias con JUnit 5 y Mockito (servicios, filtro JWT y seguridad web):
```
./mvnw test
```
Las clases `Ms...ApplicationTests` levantan el contexto completo y necesitan MySQL encendido.
