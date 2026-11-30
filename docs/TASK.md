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
