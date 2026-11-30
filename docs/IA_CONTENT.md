# Contenido Inteligente, Heurísticas y Lineamientos de IA (`docs/IA_CONTENT.md`)

Este documento describe los componentes de procesamiento inteligente ya implementados en **libreria-estudio-backend** (el cotizador semántico/heurístico de listas escolares), así como las reglas de uso de IA asistida en el desarrollo y la hoja de ruta para futuras capacidades con LLMs.

---

## 1. Estado actual de capacidades inteligentes

Actualmente, el backend **no depende de APIs externas de LLM en tiempo de ejecución** (garantizando latencia determinista, cero costos por token y disponibilidad offline con MySQL 8). La inteligencia de dominio reside en el motor de emparejamiento de listas escolares (`src/services/schoolListService.js`).
