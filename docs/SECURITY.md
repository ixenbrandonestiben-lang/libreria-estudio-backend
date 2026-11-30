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
