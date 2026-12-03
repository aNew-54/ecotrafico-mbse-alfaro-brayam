# EcoTráfico-IoT — Análisis de Caja Negra (SysML v2 / MagicGrid)

**Laboratorio 03:** Análisis de Caja Negra y modelado con OMG SysML v2  
**Curso:** Sistemas Complejos — Ciclo 2026-II  
**Universidad:** Universidad Nacional de Cajamarca (UNC) — EAP Ingeniería de Sistemas  
**Docente:** Edwin Valencia Castillo  
**Estudiante:** Brayam Esmith Alfaro Urtecho (`aNew-54`)

---

## Alcance metodológico

Este repositorio contiene el modelado de **Caja Negra** (capa Problema de **MagicGrid**: celdas **B1–B4**) del Sistema de Interés (**SoI**) **EcoTráfico-IoT** (*Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano* en Lima Metropolitana).

El SoI se representa como una única unidad sin descomposición interna (sin arquitectura de hardware, protocolos ni componentes de software), diferenciando la **primera fase** de monitoreo, alertas locales y continuidad/sincronización respecto de la **fase futura** de analítica predictiva.

## Estructura del repositorio

| Ruta | Descripción |
|---|---|
| [docs/01_Caso_y_alcance.md](docs/01_Caso_y_alcance.md) | Ficha del SoI, propósito, beneficiarios, alcance por fases, exclusiones, interesados evaluados y supuestos (`SUP-01`–`SUP-21`). |
| [docs/02_Escenarios_B2.md](docs/02_Escenarios_B2.md) | Escenarios operacionales detallados (`UC-01`–`UC-06`), incluyendo condiciones críticas y pérdida/restablecimiento de conectividad. |
| [docs/03_Operacionalizacion_MoE_B4.md](docs/03_Operacionalizacion_MoE_B4.md) | Operacionalización de las MoE (`MOE-01`–`MOE-09`): fórmula, evento/unidad válida, ventana de tiempo y evidencia/casos borde. |
| [model/sysml/EcoTrafico_CajaNegra.sysml](model/sysml/EcoTrafico_CajaNegra.sysml) | Modelo formal OMG SysML v2: SoI, actores/entidades externas, casos de uso (`UC01`–`UC07`), contexto B3 (`FlujoContexto`, `contexto`) y vistas (`VistaCasosUsoB2`, `VistaContextoB3`). |
| [data/01_interesados_necesidades_B1.csv](data/01_interesados_necesidades_B1.csv) | Catálogo B1: 11 necesidades (`NEED-01`–`NEED-11`) orientadas a resultados con prioridad y estado de validación. |
| [data/02_casos_uso_B2.csv](data/02_casos_uso_B2.csv) | Catálogo B2: 7 casos de uso (`UC-01`–`UC-07`) vinculados a actores y necesidades. |
| [data/03_flujos_contexto_B3.csv](data/03_flujos_contexto_B3.csv) | Catálogo B3: 11 flujos de contexto (`FL-01`–`FL-11`) que cruzan la frontera del SoI. |
| [data/04_medidas_efectividad_B4.csv](data/04_medidas_efectividad_B4.csv) | Catálogo B4: 9 medidas de efectividad (`MOE-01`–`MOE-09`) con fórmula, unidad, fuente, periodo y criterio/estado. |
| [data/05_trazabilidad_B1_B4.csv](data/05_trazabilidad_B1_B4.csv) | Matriz de trazabilidad completa `NEED → UC → FL → MOE` con registro explícito de brechas. |
| [evidence/diagrams/](evidence/diagrams/) | Vistas/diagramas exportados desde Syside (SVG/PNG). |
| [evidence/screenshots/](evidence/screenshots/) | Capturas reales de validación en VS Code + Syside (panel *Problems* y estructura del proyecto). |

## Cobertura verificada (B1–B4)

- **B1:** 11 necesidades justificadas (`NEED-01`–`NEED-11`).
- **B2:** 7 casos de uso en CSV y SysML v2 (`UC-01`–`UC-07`) y 6 escenarios completos en Markdown (`UC-01`–`UC-06`).
- **B3:** 11 entidades externas y 11 flujos nombrados (`FL-01`–`FL-11`) representados en 15 conexiones alrededor del SoI.
- **B4:** 9 medidas de efectividad operacionalizadas (`MOE-01`–`MOE-09`), sin inventar metas no definidas en el caso.
- **Trazabilidad:** 100 % de IDs B1–B4 enlazados con brechas y supuestos (`SUP-01`–`SUP-21`) documentados.
