# Contenido Inteligente, Heurísticas y Lineamientos de IA (`docs/IA_CONTENT.md`)

Este documento describe los componentes de procesamiento inteligente ya implementados en **libreria-estudio-backend** (el cotizador semántico/heurístico de listas escolares), así como las reglas de uso de IA asistida en el desarrollo y la hoja de ruta para futuras capacidades con LLMs.

---

## 1. Estado actual de capacidades inteligentes

Actualmente, el backend **no depende de APIs externas de LLM en tiempo de ejecución** (garantizando latencia determinista, cero costos por token y disponibilidad offline con MySQL 8). La inteligencia de dominio reside en el motor de emparejamiento de listas escolares (`src/services/schoolListService.js`).

---

## 2. Motor del cotizador de listas escolares (`POST /api/v1/school-lists/quote`)

Implementado en `src/services/schoolListService.js` y validado en `src/validators/schoolListValidator.js`:

### Pipeline de procesamiento
1. **Ingesta flexible:** Acepta texto libre multilínea (`rawText`) o arreglos estructurados (`items`), con opción `allowSubstitutes`.
2. **Extracción de cantidades:** Reconoce prefijos y sufijos naturales (ej. `2 cuadernos`, `Cuaderno A4 x2`).
3. **Normalización lingüística:** Elimina tildes, limpia ruido léxico y detecta atributos técnicos escolares:
   - `ruling_type` (cuadriculado, rayado, liso)
   - `sheet_count` (cantidad de hojas)
   - `paper_weight_gsm` (gramaje)
   - `format_size` (A4, oficio, carta, etc.)
   - `lead_grade`, `color_count`, `ink_color`, `tip_size_mm`, `education_level`
4. **Clasificación determinista de resultados:**
   - `exact_match`: Coincidencia directa con stock disponible.
   - `alternative`: Sustituto compatible sugerido cuando `allowSubstitutes` está activo.
   - `out_of_stock`: Producto identificado sin inventario disponible.
   - `not_found`: Ítem sin correspondencia en el catálogo.
5. **Cálculo de subtotal estimado:** Calculado siempre con precios reales vigentes en MySQL.

---

## 3. Lineamientos para contenido y código asistido por IA

Cuando se utilicen agentes o modelos de IA para evolucionar este backend o redactar documentación:

1. **Veracidad sobre el código real:** Toda afirmación sobre endpoints, tablas, variables de entorno o pruebas debe verificarse contra el código fuente (`src/`, `database/`, `tests/unit.test.js`).
2. **Protección de PII y secretos:** Nunca enviar a servicios externos de IA volcados reales de `.env`, `users`, `orders`, `support_tickets` ni tokens JWT.
3. **Regla de no-confianza en precios del cliente/IA:** Incluso si en el futuro un LLM extrae ítems de una lista escolar en imagen o PDF, el precio, stock y validación final deben resolverse siempre en `src/services/` contra MySQL.

---

## 4. Hoja de ruta de IA (Fase 2 — Opcional)

Posibles extensiones futuras sobre la arquitectura actual sin romper el contrato `/api/v1`:

- **OCR / Visión para listas escolares:** Extraer líneas de texto desde fotos o PDFs de listas escolares y alimentar directamente el pipeline existente de `schoolListService.js`.
- **Búsqueda semántica híbrida (Embeddings):** Complementar la búsqueda `GET /api/v1/products?q=...` con similitud semántica para sinónimos regionales de útiles escolares.
- **Asistente de soporte grounded en `faq_items`:** Responder preguntas frecuentes usando estrictamente la tabla `faq_items` como contexto verificado.
