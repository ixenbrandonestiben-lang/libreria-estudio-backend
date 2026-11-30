# Gestión de Tareas y Hoja de Ruta (`docs/TASK.md`)

Este documento centraliza los hitos completados de **libreria-estudio-backend**, el backlog técnico priorizado y las fases evolutivas planificadas.

---

## 1. Hitos completados

- [x] Arquitectura modular de 5 capas en Node.js 20 + Express (`/api/v1`).
- [x] Esquema MySQL 8.0 InnoDB (`001`–`006`, 15 tablas de negocio + `schema_migrations`) con migraciones y seeds idempotentes.
- [x] Autenticación JWT, recuperación de contraseña, RBAC (`admin` / `customer`) y promoción vía `BOOTSTRAP_ADMIN_EMAIL`.
- [x] Motor cotizador de listas escolares (`POST /api/v1/school-lists/quote`) con detección de atributos técnicos.
- [x] Reservas atómicas de inventario, checkout transaccional ACID y job periódico `releaseExpiredReservationsJob.js`.
- [x] Módulo completo de administración (`/api/v1/admin/*`) con analítica ejecutiva y gestión de usuarios, productos, órdenes y tickets.
- [x] Endurecimiento de seguridad (`helmet`, CORS estricto, `hpp`, 4 rate limiters, redacción de logs y validación de entorno en producción).
- [x] Contenerización Docker (`node:20-alpine`, usuario `appuser`, red interna aislada) y despliegue en Railway.
- [x] Suite de 31 pruebas unitarias en `tests/unit.test.js` (`node:test`) y contratos en `docs/`.
- [x] Centralización de toda la estructura documental estándar dentro de la carpeta `docs/`.

---

## 2. Backlog prioritario (corto plazo)

### Prioridad Alta
- [ ] **Pruebas de integración contra MySQL 8:** Cubrir transacciones ACID de `cart/reserve`, `orders` y liberación de reservas vencidas en CI.
- [ ] **Pipeline CI/CD (GitHub Actions):** Ejecutar automáticamente `npm run verificar`, `npm test` y `npm audit --omit=dev` en cada push y pull request.
- [ ] **Sincronizar `.env.example` con variables SMTP y reservas:** Documentar `FRONTEND_URL`, `SMTP_*`, `MAIL_FROM`, `RESERVATION_TTL_MINUTES`, `RESERVATION_CLEANUP_INTERVAL_MS` y `BOOTSTRAP_ADMIN_EMAIL`.

### Prioridad Media
- [ ] **Especificación OpenAPI 3.1 / Swagger:** Generar especificación interactiva a partir de `docs/api-endpoints.md`.
- [ ] **Métricas y observabilidad:** Añadir IDs de correlación por petición (`X-Request-Id`) y métricas de latencia por endpoint.
- [ ] **Soporte multi-réplica para el job de reservas:** Evaluar `SELECT ... FOR UPDATE SKIP LOCKED` para evitar contención entre instancias concurrentes.

---

## 3. Hoja de ruta evolutiva (Fase 2)

- [ ] **Integración con pasarela de pagos real:** Conectar `paymentService.js` con proveedor de pagos y webhooks firmados e idempotentes.
- [ ] **Cotizador asistido con OCR/IA:** Permitir carga de fotos o PDFs de listas escolares conectadas al motor de `schoolListService.js` (ver [IA_CONTENT.md](./IA_CONTENT.md)).
- [ ] **Caché de catálogo y analítica:** Evaluar Redis para consultas frecuentes de categorías, marcas y reportes ejecutivos bajo alta demanda escolar.

---

## 4. Convenciones de seguimiento

- Toda tarea cerrada debe incluir verificación real (`npm run verificar` y `npm test` si toca código) y actualización de los documentos afectados dentro de `docs/`.
- Cada cambio de arquitectura significativo debe acompañarse de un nuevo ADR en [DECIOSIONS.md](./DECIOSIONS.md).
