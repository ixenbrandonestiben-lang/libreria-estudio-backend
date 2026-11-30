# Arquitectura del Sistema (`libreria-estudio-backend`)

## 1. Visión general

**Librería Estudio Backend** es una API REST (`/api/v1`) orientada al comercio electrónico de útiles escolares, papelería técnica y textos de estudio. Está construida sobre **Node.js 20 (CommonJS)**, **Express 4.19** y **MySQL 8.0 (InnoDB)** con foco en integridad transaccional ACID, control de concurrencia de inventario y seguridad por diseño.

### Capacidades de negocio cubiertas
- Autenticación JWT, recuperación de contraseña y control de acceso basado en roles (`customer` / `admin`).
- Catálogo de productos con atributos técnicos escolares (`ruling_type`, `sheet_count`, `paper_weight_gsm`, `format_size`, `education_level`, etc.).
- Cotizador inteligente de listas escolares (`POST /api/v1/school-lists/quote`).
- Carrito híbrido (usuario autenticado o invitado mediante `X-Cart-Token`), reservas temporales atómicas de inventario y checkout ACID.
- Gestión de direcciones, rastreo de órdenes, soporte (FAQ y tickets), cumplimiento legal (consentimiento de cookies/términos) y panel administrativo con analítica ejecutiva.

---

## 2. Arquitectura modular en 5 capas

Cada petición HTTP atraviesa cinco capas con fronteras estrictas. Las rutas y controladores nunca ejecutan SQL directamente; toda regla de negocio reside en `src/services/` y todo acceso a datos en `src/models/`.

```mermaid
flowchart LR
    Client["Cliente / Frontend"] --> R["1. Routes
src/routes/"]
    R --> MW["2. Middlewares
src/middlewares/ + src/validators/"]
    MW --> C["3. Controllers
src/controllers/"]
    C --> S["4. Services
src/services/"]
    S --> M["5. Models
src/models/"]
    M --> DB[("MySQL 8.0
InnoDB utf8mb4")]
```

| Capa | Directorio | Módulos actuales | Responsabilidad |
| :--- | :--- | :--- | :--- |
| **1. Routes** | `src/routes/` | `index`, `auth`, `product`, `schoolList`, `cart`, `order`, `user`, `support`, `legal`, `admin`, `health` | Definir endpoints `/api/v1`, aplicar rate limiters, autenticación, RBAC y validadores. |
| **2. Middlewares** | `src/middlewares/` y `src/validators/` | `authMiddleware`, `roleMiddleware`, `rateLimitMiddleware`, `termsAcceptanceMiddleware`, `validateMiddleware`, `errorMiddleware` | Proteger rutas, validar payloads con `express-validator` y normalizar errores. |
| **3. Controllers** | `src/controllers/` | 10 controladores de dominio | Leer parámetros/headers (`X-Cart-Token`), invocar servicios y responder vía `responseHelper`. |
| **4. Services** | `src/services/` | 12 servicios (incl. `inventoryService`, `paymentService`, `mailService`, `schoolListService`) | Reglas de negocio, transacciones ACID, cálculo de totales en servidor y cotización. |
| **5. Models** | `src/models/` | `user`, `address`, `product`, `cart`, `reservation`, `order`, `support`, `consent` | Consultas SQL preparadas (`?`), bloqueos `FOR UPDATE` y mapeo relacional. |

---

## 3. Ciclo de vida HTTP, middlewares y manejo de errores

El punto de entrada de Express (`src/app.js`) aplica una cadena determinista de hardening y control:

1. `app.set('trust proxy', 1)` y `app.disable('x-powered-by')` para operación detrás de Docker/Dokploy/Railway.
2. `helmet(helmetOptions)`, `cors(corsOptions)` y `compression()`.
3. `express.json({ limit: '100kb' })`, `express.urlencoded({ extended: true, limit: '100kb' })` y `hpp()`.
4. Exposición de `GET /health` en raíz (compatible con Docker `HEALTHCHECK`) y `generalLimiter` sobre `API_PREFIX` (`/api/v1`).
5. Montaje central de rutas en `src/routes/index.js`.
6. Cierre de cadena con `notFoundHandler` (404) y `errorHandler` centralizado (`src/middlewares/errorMiddleware.js`), que utiliza `AppError` y oculta trazas internas en `NODE_ENV=production`.

En `src/server.js` se configuran timeouts HTTP (`requestTimeout = 30000 ms`, `headersTimeout = 35000 ms`) y *graceful shutdown* ante `SIGTERM`, `SIGINT` y `uncaughtException` (detiene el job periódico, cierra conexiones HTTP inactivas y drena el pool MySQL con timeout forzado de 10 s).

---

## 4. Motor de reservas atómicas y job periódico

Para prevenir sobreventa bajo concurrencia durante el checkout, el inventario se divide en `stock_available` y `stock_reserved`:

```mermaid
sequenceDiagram
    participant C as Cliente
    participant API as cartService / inventoryService
    participant DB as MySQL 8 (InnoDB)
    participant Job as releaseExpiredReservationsJob

    C->>API: POST /api/v1/cart/reserve
    API->>DB: BEGIN TRANSACTION
    API->>DB: UPDATE products SET stock_available -= q, stock_reserved += q WHERE id=? AND is_active=1 AND stock_available >= q
    API->>DB: INSERT INTO stock_reservations (status='active', expires_at=NOW()+TTL)
    API->>DB: COMMIT
    API-->>C: 200 OK (reserva activa por RESERVATION_TTL_MINUTES)

    loop Cada RESERVATION_CLEANUP_INTERVAL_MS (60s)
        Job->>DB: SELECT ... FROM stock_reservations WHERE status='active' AND expires_at < NOW() LIMIT 100 FOR UPDATE
        Job->>DB: UPDATE status='expired' y restaura stock_available
    end
```

- **TTL por defecto:** `20 minutos` (`RESERVATION_TTL_MINUTES`).
- **Intervalo de limpieza:** `60 segundos` (`RESERVATION_CLEANUP_INTERVAL_MS`).
- **Checkout (`POST /api/v1/orders`):** Recalcula precios y totales desde la base de datos dentro de una transacción ACID y convierte reservas activas en ítems de orden con snapshot inmutable.

---

## 5. Modelo de datos MySQL 8 y migraciones

El esquema relacional usa **InnoDB** con `utf8mb4` / `utf8mb4_unicode_ci` y consta de **15 tablas de negocio** + `schema_migrations`:

| Migración | Dominio | Tablas |
| :--- | :--- | :--- |
| `001_create_users_and_addresses.sql` | Identidad y entregas | `users`, `password_reset_tokens`, `user_addresses` |
| `002_create_catalog_and_attributes.sql` | Catálogo escolar | `categories`, `brands`, `products`, `product_attributes` |
| `003_create_cart_and_reservations.sql` | Carrito e inventario | `carts`, `cart_items`, `stock_reservations` |
| `004_create_orders_and_items.sql` | Pedidos | `orders`, `order_items` |
| `005_create_support_and_legal.sql` | Soporte y cumplimiento | `faq_items`, `support_tickets`, `cookie_consents` |
| `006_create_indexes_and_constraints.sql` | Integridad y rendimiento | Índices compuestos y `CHECK` constraints |

El runner `src/db/migrate.js` aplica cada migración de forma idempotente y `src/db/seed.js` carga categorías, marcas, productos de estudio y FAQs (además de soportar promoción automática de administrador vía `BOOTSTRAP_ADMIN_EMAIL`). El diagrama ER completo vive en [database-architecture.md](./database-architecture.md).

---

## 6. Topología de despliegue (Docker Compose y Railway)

### Contenedores locales / Dokploy (`docker-compose.yml`)
- **`mysql-db` (`mysql:8.0`)**: Volumen persistente `mysql_data`, inicialización en `database/docker-init.sh`, `healthcheck` con `mysqladmin ping` y aislamiento total en la red interna `backend-internal-net` (`internal: true`, sin puerto 3306 expuesto al host).
- **`backend-api` (`node:20-alpine`)**: Ejecuta bajo usuario no-root `appuser`, espera `mysql-db` con `condition: service_healthy`, corre `npm run migrate && npm run seed && exec node src/server.js` y se conecta a `backend-internal-net` + `backend-public-net`.

### Producción en Railway
- **URL pública:** `https://libreria-estudio-backend-production.up.railway.app`
- **Healthcheck:** `/health`
- **Frontend asociado:** `https://ixenbrandonestiben-lang.github.io/libreria-estudio-frontend/`
