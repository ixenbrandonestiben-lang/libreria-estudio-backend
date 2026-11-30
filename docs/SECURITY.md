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
