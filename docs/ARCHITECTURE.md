# Arquitectura del Sistema (`libreria-estudio-backend`)

## 1. Visión general

**Librería Estudio Backend** es una API REST (`/api/v1`) orientada al comercio electrónico de útiles escolares, papelería técnica y textos de estudio. Está construida sobre **Node.js 20 (CommonJS)**, **Express 4.19** y **MySQL 8.0 (InnoDB)** con foco en integridad transaccional ACID, control de concurrencia de inventario y seguridad por diseño.

### Capacidades de negocio cubiertas
- Autenticación JWT, recuperación de contraseña y control de acceso basado en roles (`customer` / `admin`).
- Catálogo de productos con atributos técnicos escolares (`ruling_type`, `sheet_count`, `paper_weight_gsm`, `format_size`, `education_level`, etc.).
- Cotizador inteligente de listas escolares (`POST /api/v1/school-lists/quote`).
- Carrito híbrido (usuario autenticado o invitado mediante `X-Cart-Token`), reservas temporales atómicas de inventario y checkout ACID.
- Gestión de direcciones, rastreo de órdenes, soporte (FAQ y tickets), cumplimiento legal (consentimiento de cookies/términos) y panel administrativo con analítica ejecutiva.
