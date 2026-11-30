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
