# Habilidades y Competencias Técnicas (`docs/SKILLS.md`)

Este documento resume las competencias técnicas necesarias para desarrollar, operar y evolucionar **libreria-estudio-backend**, tanto para desarrolladores humanos como para agentes de IA.

---

## 1. Matriz de competencias del backend

| Área | Competencia | Aplicación directa en el repositorio | Nivel |
| :--- | :--- | :--- | :--- |
| **Backend Node.js** | Express 4 + arquitectura en 5 capas | `src/app.js`, `src/routes/`, `src/controllers/`, `src/services/`, `src/models/` | Esencial |
| **Bases de datos** | MySQL 8, InnoDB, transacciones ACID y `FOR UPDATE` | `database/migrations/001–006`, `inventoryService.js`, `orderService.js` | Esencial |
| **Seguridad Web** | OWASP API, JWT, RBAC, anti-IDOR, Helmet, Rate Limit | `src/config/security.js`, `src/middlewares/`, `src/utils/sanitizer.js` | Esencial |
| **DevOps / Infra** | Docker, Docker Compose, redes internas, Railway | `Dockerfile`, `docker-compose.yml`, `database/docker-init.sh` | Alto |
| **Calidad y Testing** | `node:test`, ESLint, Prettier, validación declarativa | `tests/unit.test.js`, `src/validators/`, `npm run verificar` | Alto |
| **Documentación** | ADRs, contratos REST y diagramas Mermaid | Carpeta centralizada `docs/` + `README.md` | Alto |

---

## 2. Catálogo de skills recomendadas para agentes de IA

| Escenario de trabajo | Skill sugerida | Propósito |
| :--- | :--- | :--- |
| Nuevos endpoints o middlewares | `nodejs-express-server` / `nodejs-backend-patterns` | Mantener consistencia en rutas, errores y middlewares. |
| Diseño de contratos REST | `api-and-interface-design` | Preservar compatibilidad de `/api/v1` y formato de respuestas. |
| Auditoría de auth, SQL o rate limit | `security-and-hardening` | Verificar prevención de SQLi, IDOR, HPP y fuga de secretos. |
| Pruebas y TDD | `test-driven-development` / `verification-before-completion` | Garantizar evidencia real con `npm test` y `npm run verificar`. |
| Depuración de errores o concurrencia | `debugging-and-error-recovery` | Diagnóstico sistemático de causa raíz en transacciones y jobs. |
| Actualización de docs y ADRs | `documentation-and-adrs` | Evitar deriva entre código y documentación. |
| Commits y publicación | `commit-push-convention` | Aplicar estrictamente `feat(<pantalla>): ...` y `fix(<pantalla>): ...`. |

---

## 3. Ruta de onboarding para nuevos integrantes

1. Leer [README.md](../README.md) y levantar el stack local con Docker Compose o MySQL 8 + `npm run dev`.
2. Revisar [ARCHITECTURE.md](./ARCHITECTURE.md) y [database-architecture.md](./database-architecture.md) para dominar las 5 capas y las 15 tablas.
3. Revisar [STACH_TECH.md](./STACH_TECH.md) y [DECIOSIONS.md](./DECIOSIONS.md) para entender las decisiones ya tomadas.
4. Estudiar [SECURITY.md](./SECURITY.md) y [AGENTS.md](./AGENTS.md) antes de escribir código.
5. Ejecutar `npm run verificar` y `npm test`, y seleccionar una tarea abierta en [TASK.md](./TASK.md).
