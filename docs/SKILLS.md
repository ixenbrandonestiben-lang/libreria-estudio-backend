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
