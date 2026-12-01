# Stack Tecnológico (`docs/STACH_TECH.md`)

Este documento detalla todas las tecnologías, dependencias de producción, herramientas de desarrollo e infraestructura que sustentan **libreria-estudio-backend** (verificado contra `package.json`, `Dockerfile` y `docker-compose.yml`).

---

## 1. Resumen ejecutivo del stack

| Capa | Tecnología | Versión | Propósito |
| :--- | :--- | :--- | :--- |
| **Runtime** | Node.js | `>=20.0.0` (`node:20-alpine`) | Servidor HTTP, jobs periódicos y pruebas con `node:test`. |
| **Framework web** | Express | `^4.19.2` | API REST `/api/v1`, enrutamiento y pipeline de middlewares. |
| **Base de datos** | MySQL | `8.0` (InnoDB, `utf8mb4`) | Persistencia relacional ACID y restricciones `CHECK`. |
| **Driver SQL** | `mysql2` | `^3.11.0` | Pool de conexiones con promesas y consultas preparadas. |
| **Seguridad HTTP** | `helmet`, `cors`, `hpp`, `express-rate-limit` | `7.1`, `2.8`, `0.2`, `7.4` | Cabeceras seguras, whitelist CORS, anti-HPP y throttling. |
| **Auth y Cripto** | `jsonwebtoken`, `bcryptjs` | `^9.0.2`, `^2.4.3` | Emisión/verificación JWT y hashing de contraseñas. |
| **Validación y Mail** | `express-validator`, `nodemailer` | `^7.2.0`, `^6.9.15` | Validación de entrada y correo transaccional SMTP. |
| **Configuración** | `dotenv`, `compression` | `^16.4.5`, `^1.7.4` | Variables de entorno y compresión HTTP Gzip. |
| **Calidad** | `eslint`, `prettier`, `nodemon` | `^8.57`, `^3.3.3`, `^3.1.4` | Linting, formato automático y recarga en desarrollo. |

---

## 2. Runtime Node.js 20 y capa HTTP (Express)

- **Node.js `>=20.0.0` (CommonJS):** Elegido por su estabilidad LTS, soporte nativo de `node:test` para pruebas unitarias sin frameworks externos y mejoras en manejo de timeouts HTTP (`server.requestTimeout` y `server.headersTimeout`).
- **Express `^4.19.2`:** Provee enrutamiento modular por dominio en `src/routes/` y middleware de errores centralizado.
- **`compression` (`^1.7.4`):** Comprime respuestas JSON en tránsito reduciendo ancho de banda hacia el frontend.
- **`dotenv` (`^16.4.5`):** Carga `.env` en `src/config/env.js`, donde además se valida estrictamente cada variable crítica antes de levantar el servidor.

---

## 3. Capa de persistencia (MySQL 8.0 + `mysql2`)

- **Motor InnoDB con `utf8mb4_unicode_ci`:** Garantiza soporte completo Unicode (tildes, eñes, símbolos) y soporte completo de transacciones ACID y bloqueos por fila (`SELECT ... FOR UPDATE`).
- **Driver `mysql2` (`^3.11.0`):** Utilizado a través de `src/config/database.js` con pool configurable (`DB_POOL_LIMIT`, por defecto `10`) y verificación de conectividad en `/health` (`pingDatabase`) y cierre ordenado (`closeDatabase`).
- **Migraciones y seeds nativos:** Gestionados con scripts SQL puros en `database/migrations/` y `database/seeds/` ejecutados por `src/db/sqlRunner.js`, evitando la sobrecarga de un ORM pesado y dando control exacto sobre bloqueos y consultas críticas.

---

## 4. Librerías de seguridad, validación y correo

| Paquete | Rol concreto en el código |
| :--- | :--- |
| `helmet` (`^7.1.0`) | Cabeceras HTTP de endurecimiento configuradas en `src/config/security.js`. |
| `cors` (`^2.8.5`) | Control estricto de orígenes permitidos desde `CORS_ORIGIN`. |
| `hpp` (`^0.2.3`) | Protección contra *HTTP Parameter Pollution* en query strings. |
| `express-rate-limit` (`^7.4.0`) | 4 limitadores diferenciados (`generalLimiter`, `authLimiter`, `searchQuoteLimiter`, `supportLimiter`). |
| `jsonwebtoken` (`^9.0.2`) | Autenticación stateless JWT firmada con `JWT_SECRET` (`JWT_EXPIRES_IN=1d`). |
| `bcryptjs` (`^2.4.3`) | Hashing de contraseñas con factor de costo `BCRYPT_ROUNDS` (rango `10–14`, por defecto `12`). |
| `express-validator` (`^7.2.0`) | Reglas declarativas en `src/validators/*.js` verificadas por `validateMiddleware.js`. |
| `nodemailer` (`^6.9.15`) | Envío SMTP configurable (`SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASS`) en `src/services/mailService.js`. |

---

## 5. Contenedores, calidad de código y pruebas

- **Docker & Docker Compose:** Imagen ligera `node:20-alpine` con usuario no-root `appuser`, `HEALTHCHECK` contra `/health`, red interna aislada `backend-internal-net` y despliegue compatible con Dokploy y Railway.
- **ESLint (`^8.57.0`) y Prettier (`^3.3.3`):** Configurados en `.eslintrc.json` y `.prettierrc.json`; el comando `npm run verificar` combina comprobación de sintaxis (`node --check`) con `npm run lint`.
- **Pruebas nativas (`node:test`):** `npm test` ejecuta `tests/unit.test.js` (31 pruebas unitarias en 11 suites) sin requerir librerías externas de testing ni una instancia activa de MySQL.
