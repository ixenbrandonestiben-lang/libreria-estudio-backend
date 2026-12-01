# Política y Controles de Seguridad (`docs/SECURITY.md`)

Este documento establece las políticas, controles implementados y lineamientos operativos de seguridad para **libreria-estudio-backend**, complementando el checklist detallado en [security-and-anti-block-checklist.md](./security-and-anti-block-checklist.md).

---

## 1. Gestión de secretos y validación de entorno

- **Exclusión obligatoria:** `.env` está excluido en `.gitignore` y `.dockerignore`. Solo `.env.example` (con marcadores `CHANGE_ME_*`) puede versionarse.
- **Validación estricta al arranque (`src/config/env.js`):** En `NODE_ENV=production`, el proceso **aborta el inicio** si:
  - Falta `DB_HOST`, `DB_NAME`, `DB_USER` o `DB_PASSWORD`, o `DB_PASSWORD` comienza con `CHANGE_ME`.
  - `JWT_SECRET` tiene menos de 32 caracteres o comienza con `CHANGE_ME`.
  - `CORS_ORIGIN` está vacío o configurado como `*`.
- **Rotación de credenciales:** Generar secretos con `openssl rand -hex 32` y rotar de inmediato cualquier credencial que se sospeche expuesta.

---

## 2. Endurecimiento HTTP, CORS estricto y Rate Limiting

- **Cabeceras y payload (`src/app.js`):** `helmet(helmetOptions)`, `app.disable('x-powered-by')`, `hpp()`, `app.set('trust proxy', 1)` y límite estricto de `100kb` para JSON y URL-encoded.
- **CORS (`src/config/security.js`):** Solo se aceptan orígenes explícitamente declarados en `CORS_ORIGIN` (lista separada por comas).
- **Rate Limiting diferenciado (`src/middlewares/rateLimitMiddleware.js`):**

| Limitador | Alcance | Ventana / Límite por defecto |
| :--- | :--- | :--- |
| `generalLimiter` | Todo `/api/v1` | `100` peticiones / `15 min` (`RATE_LIMIT_MAX`, `RATE_LIMIT_WINDOW_MS`) |
| `authLimiter` | Endpoints de autenticación | `15` intentos / `15 min` |
| `searchQuoteLimiter` | Búsqueda y cotizador escolar | `60` consultas / `15 min` |
| `supportLimiter` | Creación de tickets de soporte | `10` solicitudes / `15 min` |

---

## 3. Autenticación, RBAC, anti-IDOR y protección SQL

- **Contraseñas:** Hasheadas con `bcryptjs` usando `BCRYPT_ROUNDS` acotado automáticamente entre `10` y `14` (por defecto `12`). Nunca se devuelve `password_hash` en respuestas JSON (incluyendo `/api/v1/admin/users`).
- **RBAC:** Todos los endpoints bajo `/api/v1/admin` y `PATCH /api/v1/orders/:orderNumber/status` exigen `authMiddleware` + `requireRole('admin')`. Además, `PATCH /api/v1/admin/users/:userId` bloquea la auto-degradación o auto-desactivación (`400 SELF_ROLE_CHANGE_FORBIDDEN`).
- **Anti-IDOR:** Los endpoints de direcciones (`/api/v1/users/addresses/:addressId`) y detalle de órdenes (`/api/v1/orders/:orderNumber`) verifican propiedad del recurso contra el usuario autenticado.
- **Prevención de SQL Injection:** Todas las consultas en `src/models/` usan sentencias preparadas (`?`) y `src/utils/sanitizer.js` escapa comodines `LIKE` (`%`, `_`, `\`).
- **Validación de entrada y precios:** `express-validator` valida tipos/longitudes antes de llegar a los controladores y `orderService.js` recalcula siempre precios y subtotales desde MySQL (nunca confía en montos enviados por el cliente).

---

## 4. Seguridad de contenedores e infraestructura

- **Usuario no-root:** `Dockerfile` utiliza `node:20-alpine`, instala solo dependencias de producción (`npm ci --omit=dev`) y ejecuta Node.js bajo el usuario sin privilegios `appuser`.
- **Aislamiento de red (`docker-compose.yml`):** `mysql-db` vive exclusivamente en la red `backend-internal-net` (`internal: true`) sin exponer el puerto `3306` al exterior.
- **Resiliencia y anti-bloqueo:** Timeouts HTTP (`30 s` / `35 s`), pool MySQL acotado (`DB_POOL_LIMIT=10`), `HEALTHCHECK` en `/health` y cierre elegante ante `SIGTERM`/`SIGINT`.

---

## 5. Redacción de logs, auditoría y reporte de vulnerabilidades

- **Logs seguros (`src/utils/logger.js`):** Redacta recursivamente campos sensibles (`password`, `token`, `authorization`) antes de emitir salidas estructuradas.
- **Errores en producción (`src/middlewares/errorMiddleware.js`):** Oculta stack traces y mensajes internos de MySQL ante errores `500`.
- **Auditoría continua:** Ejecutar `npm audit` y `npm run verificar` antes de cada release.

### Reporte de vulnerabilidades
Si identificas una vulnerabilidad o exposición de secretos:
1. No publiques detalles ni credenciales en issues abiertos ni commits.
2. Reporta el hallazgo directamente al mantenedor del repositorio.
3. Si involucra `JWT_SECRET`, `DB_PASSWORD` o credenciales SMTP, rota las claves antes de divulgar el incidente.
