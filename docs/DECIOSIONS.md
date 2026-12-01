# Registro de Decisiones de Arquitectura (`docs/DECIOSIONS.md`)

Este archivo documenta los **Architecture Decision Records (ADRs)** de **libreria-estudio-backend**. Cada registro captura el contexto, las alternativas evaluadas y las consecuencias asumidas para preservar la memoria técnica del proyecto.

> **Ciclo de vida:** `Propuesto` → `Aceptado` → (`Reemplazado por ADR-XXX` | `Deprecado`).  
> Los ADRs aceptados nunca se eliminan; los cambios de rumbo se registran en un nuevo ADR.

---

## Índice de ADRs

| ID | Título | Estado | Fecha |
| :--- | :--- | :--- | :--- |
| [ADR-001](#adr-001-arquitectura-modular-de-5-capas-en-express) | Arquitectura modular de 5 capas en Express | Aceptado | 2026-11-25 |
| [ADR-002](#adr-002-mysql-8-con-mysql2-y-sql-parametrizado-sin-orm) | MySQL 8 con `mysql2` y SQL parametrizado sin ORM | Aceptado | 2026-11-25 |
| [ADR-003](#adr-003-reservas-atómicas-de-inventario-y-job-periódico-de-liberación) | Reservas atómicas de inventario y job periódico de liberación | Aceptado | 2026-11-25 |
| [ADR-004](#adr-004-autenticación-jwt-rbac-y-protección-anti-idor) | Autenticación JWT, RBAC y protección anti-IDOR | Aceptado | 2026-11-25 |
| [ADR-005](#adr-005-centralización-documental-en-la-carpeta-docs) | Centralización documental en la carpeta `docs/` | Aceptado | 2026-11-30 |

---

## ADR-001: Arquitectura modular de 5 capas en Express

### Estado
Aceptado

### Fecha
2026-11-25

### Contexto
El backend atiende múltiples dominios (catálogo, cotizador escolar, carrito, reservas, órdenes, soporte, legal y administración) que comparten validaciones, autenticación y transacciones SQL. Mezclar rutas con consultas de base de datos dificultaría las pruebas unitarias y el mantenimiento.

### Decisión
Adoptar una arquitectura estricta de **5 capas**: `routes` → `middlewares/validators` → `controllers` → `services` → `models`.

### Alternativas consideradas
- **Controladores monolíticos con SQL directo:** Más rápido inicialmente, pero genera código duplicado y alto acoplamiento. Descartado.
- **Arquitectura hexagonal/DDD completa con múltiples abstracciones:** Sobredimensionada para el tamaño actual del equipo. Descartado.

### Consecuencias
- Facilita probar la lógica de negocio en `tests/unit.test.js` de forma aislada.
- Todo nuevo endpoint debe respetar las 5 capas y su validador correspondiente.

---

## ADR-002: MySQL 8 con `mysql2` y SQL parametrizado sin ORM

### Estado
Aceptado

### Fecha
2026-11-25

### Contexto
El sistema requiere transacciones ACID estrictas, bloqueos pesimistas (`SELECT ... FOR UPDATE`), `CHECK` constraints de MySQL 8.0.16+ y consultas de analítica ejecutiva con agregaciones precisas.

### Decisión
Usar **MySQL 8.0 (InnoDB)** con el driver `mysql2/promise`, migraciones SQL incrementales (`001`–`006`) y consultas preparadas parametrizadas (`?`) en `src/models/`, sin incorporar un ORM.

### Alternativas consideradas
- **Sequelize / Prisma:** Aceleran CRUD simples, pero añaden abstracciones sobre bloqueos `FOR UPDATE`, generación de migraciones y consumo de memoria en contenedores pequeños. Descartado.
- **Base de datos NoSQL (MongoDB):** Poco adecuada para inventario concurrente, integridad referencial y checkout ACID multi-tabla. Descartado.

### Consecuencias
- Control absoluto sobre rendimiento, índices y transacciones.
- Exige disciplina estricta para usar únicamente placeholders `?` y escapar comodines `LIKE` vía `src/utils/sanitizer.js`.

---

## ADR-003: Reservas atómicas de inventario y job periódico de liberación

### Estado
Aceptado

### Fecha
2026-11-25

### Contexto
En temporada escolar varios compradores pueden intentar reservar simultáneamente las últimas unidades de un mismo producto. Un flujo de lectura-luego-escritura sin atomicidad provoca condiciones de carrera y sobreventa.

### Decisión
Separar el stock en `stock_available` y `stock_reserved`, actualizar mediante `UPDATE` condicional atómico (`AND stock_available >= ?`) dentro de transacciones ACID y ejecutar un job periódico (`src/jobs/releaseExpiredReservationsJob.js`) que libera reservas vencidas cada `60 s` usando `SELECT ... FOR UPDATE` en lotes de 100.

### Alternativas consideradas
- **Descontar stock únicamente al confirmar pago:** Riesgo de que el usuario complete el checkout y luego no exista stock disponible. Descartado.
- **Cola externa con Redis/BullMQ:** Introduce otro servicio de infraestructura innecesario en la fase actual. Pospuesto para escalamiento horizontal multi-instancia.

### Consecuencias
- Cero sobreventa bajo concurrencia en instancia única o pool compartido.
- Si se despliegan múltiples réplicas del backend, el uso de `FOR UPDATE` protege consistencia, aunque convendrá evaluar `SKIP LOCKED` o un scheduler dedicado.

---

## ADR-004: Autenticación JWT, RBAC y protección anti-IDOR

### Estado
Aceptado

### Fecha
2026-11-25

### Contexto
La API sirve tanto a compradores invitados (carrito y cotizador) como a usuarios registrados y administradores con acceso a analítica, catálogo, órdenes y tickets.

### Decisión
Implementar autenticación stateless con **JWT** (`jsonwebtoken`), contraseñas con **bcrypt** (`BCRYPT_ROUNDS=12`), autorización RBAC mediante `requireRole('admin')` en `/api/v1/admin`, validación de propiedad de recursos (anti-IDOR en órdenes y direcciones) y bloqueo de auto-degradación administrativa (`400 SELF_ROLE_CHANGE_FORBIDDEN`).

### Alternativas consideradas
- **Sesiones en memoria del servidor:** No sobreviven reinicios de contenedor y complican despliegues en Railway/Docker. Descartado.

### Consecuencias
- Escalabilidad sencilla y compatibilidad directa con el frontend SPA en GitHub Pages.
- Requiere proteger `JWT_SECRET` (mínimo 32 caracteres en producción, verificado por `src/config/env.js`).

---

## ADR-005: Centralización documental en la carpeta `docs/`

### Estado
Aceptado

### Fecha
2026-11-30

### Contexto
El repositorio ya contaba con la carpeta `docs/` (`api-endpoints.md`, `database-architecture.md`, `security-and-anti-block-checklist.md`) y necesitaba integrar la estructura documental estándar sin saturar el directorio raíz.

### Decisión
Mantener `README.md` en la raíz como portada e índice del repositorio en GitHub y centralizar toda la documentación técnica (`AGENTS.md`, `ARCHITECTURE.md`, `DECIOSIONS.md`, `IA_CONTENT.md`, `SECURITY.md`, `SKILLS.md`, `STACH_TECH.md`, `TASK.md` y los contratos existentes) dentro de la carpeta única `docs/`.

### Consecuencias
- Raíz del repositorio limpia y ordenada.
- Punto único (`docs/`) para consultar y mantener sincronizada toda la documentación del proyecto.
