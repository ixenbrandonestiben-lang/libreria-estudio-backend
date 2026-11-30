# Guía para Agentes de IA (`docs/AGENTS.md`)

Este archivo establece el contexto operativo, las reglas obligatorias y los criterios de verificación para cualquier agente de IA que trabaje en **libreria-estudio-backend**.

---

## 1. Contexto rápido del repositorio

- **Proyecto:** `libreria-estudio-backend` (API REST `/api/v1`, Node.js `>=20`, CommonJS, Express `4.19`, MySQL `8.0`).
- **Entrada principal:** `src/server.js` (servidor HTTP + job periódico) y `src/app.js` (app Express).
- **Arquitectura:** 5 capas estrictas (`routes` → `middlewares/validators` → `controllers` → `services` → `models`).
- **Pruebas:** `tests/unit.test.js` (31 pruebas unitarias con `node:test`).
- **Documentación centralizada en `docs/`:** `AGENTS.md`, `ARCHITECTURE.md`, `DECIOSIONS.md`, `IA_CONTENT.md`, `SECURITY.md`, `SKILLS.md`, `STACH_TECH.md`, `TASK.md`, `api-endpoints.md`, `database-architecture.md` y `security-and-anti-block-checklist.md` (más `README.md` en raíz).

---

## 2. Reglas obligatorias de ingeniería y seguridad

1. **Secretos protegidos:** Nunca leer ni imprimir valores de `.env` (`DB_PASSWORD`, `JWT_SECRET`, `SMTP_PASS`) en respuestas, logs, documentación o commits.
2. **Respeto a las 5 capas:** Prohibido escribir SQL en `src/routes/` o `src/controllers/`. Toda consulta SQL debe vivir en `src/models/` usando placeholders `?`.
3. **Integridad de negocio:** Nunca confiar en precios, totales o roles enviados desde el cliente; recalcular siempre en `src/services/`.
4. **Estilo de código:** Mantener CommonJS consistente con el proyecto, respetar `.eslintrc.json` y `.prettierrc.json`, y comentar únicamente el *porqué* de decisiones no obvias.
5. **Convención de commits:** Usar `feat(<pantalla>): <explicacion>` para nuevas capacidades o archivos y `fix(<pantalla>): <explicacion>` para correcciones.
