# Operacionalización de Medidas de Efectividad (B4) – EcoTráfico-IoT

Este documento complementa el catálogo [04_medidas_efectividad_B4.csv](../data/04_medidas_efectividad_B4.csv) conforme a la guía del LAB03 (Sección 6.1: *B4 – MoE en CSV y Markdown*) y al criterio de operacionalización de la Sesión 3 (definir **fórmula**, **evento/unidad válida**, **ventana de tiempo** y **evidencia/casos borde** para evitar que dos evaluadores obtengan resultados distintos).

> **Regla de Caja Negra:** no se inventan metas ni umbrales no dados en el caso; donde el caso no fija un criterio, se define el procedimiento para medir línea base y se registra el estado como *por validar* (`SUP-10`).

---

## MOE-01 – Oportunidad de alerta local
- **Fórmula:**
  - Por evento: $\Delta t_{\text{alerta}} = t_{\text{emisión}} - t_{\text{detección}}$ (`ms`).
  - Agregada por periodo: $\text{Cumplimiento} = \frac{\text{Eventos críticos válidos alertados en } < 500\text{ ms}}{\text{Total de eventos críticos válidos}} \times 100$ (`%`).
- **Definición del evento válido:** medición que pasa las reglas de validez (`UC-06`) y supera al menos un umbral ambiental definido en el caso ($\text{CO}_2 > 1000\text{ ppm}$, $T > 38\text{ }^\circ\text{C}$ o $\text{ICA} > 150$). Se excluyen mediciones inválidas/incompletas y la condición crítica compuesta (congestión alta + mala calidad del aire, umbral pendiente en `SUP-01`).
- **Ventana de tiempo:** desde $t_{\text{detección}}$ (instante en que el SoI evalúa la medición válida sobre el umbral) hasta $t_{\text{emisión}}$ (instante en que se genera la alerta local, sin depender de internet).
- **Evidencia y casos borde:** marcas de tiempo del evento y de la alerta local. Se excluyen alertas duplicadas de un mismo episodio (`UC-02` A2). La pérdida de internet no suspende la alerta local (`UC-02` A3).
- **Criterio / meta:** `< 500 ms` por evento (definido en el caso); porcentaje mínimo de cumplimiento por definir tras línea base (`SUP-10`).

## MOE-02 – Actualización oportuna
- **Fórmula:**
  - Por intervalo: $\Delta t_i = t_i - t_{i-1}$ (`s`) entre registros válidos consecutivos de una misma intersección/punto.
  - Agregada por periodo: $\text{Cumplimiento} = \frac{\text{Intervalos } \le 5\text{ s} + \text{tolerancia}}{\text{Total de intervalos esperados}} \times 100$ (`%`).
- **Definición de la unidad válida:** par consecutivo de registros válidos correspondientes a las cinco variables de la primera fase en un mismo punto de monitoreo.
- **Ventana de tiempo:** diferencia entre la marca temporal real de captura de un registro ($t_i$) y la del registro inmediatamente anterior ($t_{i-1}$).
- **Evidencia y casos borde:** marcas temporales reales de los registros. Los registros sincronizados tras pérdida de internet se evalúan con su **hora real de medición**, no con la hora de llegada (`UC-06`). La tolerancia para clasificar un registro como atrasado está pendiente (`SUP-20`).
- **Criterio / meta:** `5 s` (definido en el caso); tolerancia por validar (`SUP-20`).

## MOE-03 – Continuidad de datos
- **Fórmula:**
  - Capacidad efectiva: $N_{\text{sync}}$ = cantidad de lecturas/registros conservados localmente durante una pérdida de internet y confirmados al restablecerse la conexión.
  - Tasa de recuperación: $\text{Recuperación} = \frac{N_{\text{sync}}}{N_{\text{conservados}}} \times 100$ (`%`).
- **Definición del evento válido:** interrupción confirmada de conectividad a internet mientras el SoI permanece operativo y midiendo (`UC-05`).
- **Ventana de tiempo:** desde el instante de detección de pérdida de conectividad hasta la confirmación de recepción de todas las lecturas conservadas tras la reconexión.
- **Evidencia y casos borde:** registros locales conservados, registro de inicio/fin de interrupción y confirmaciones de sincronización (`SUP-09`). Unidad exacta de las 50 lecturas pendiente (`SUP-02`); si corresponden a registros completos cada 5 s, equivale a $\approx 250\text{ s}$ ($\approx 4\text{ min}$, dato derivado por validar en `SUP-18`). Si se supera la capacidad aplica regla de descarte pendiente (`SUP-17`). El agotamiento de energía se reporta aparte (`SUP-19`).
- **Criterio / meta:** al menos `50` lecturas/registros (parcialmente definida; unidad exacta por validar).

## MOE-04 – Cobertura de información válida
- **Fórmula:**
  $$\text{Cobertura} = \frac{\text{Registros válidos recibidos en zona y periodo}}{\text{Registros esperados según intervalo de } 5\text{ s}} \times 100 \quad (\%)$$
- **Definición del evento válido:** registro que cumple la clasificación de válido en `UC-06` (las cinco variables con valor plausible, unidad coherente, marca temporal válida y referencia espacial). Incluye registros sincronizados válidos; excluye incompletos, inválidos y los marcados como `"observado"` (`SUP-21`).
- **Ventana de tiempo:** periodo acordado de evaluación (p. ej., diario o semanal) por zona/intersección configurada.
- **Evidencia y casos borde:** registros clasificados en `UC-06` y calendario esperado de operación. Los vacíos por corte de energía o mantenimiento planificado deben distinguirse en el reporte, sin completar valores ficticios.
- **Criterio / meta:** línea base y meta por medir (`SUP-10`; `SUP-11`).

## MOE-05 – Utilidad para la gestión
- **Fórmula:** puntaje promedio en escala estructurada y/o $\frac{\text{Evaluaciones } \ge \text{ umbral}}{\text{Total de evaluaciones válidas}} \times 100$ (`%`) sobre pertinencia, comprensión y oportunidad de la información.
- **Definición del evento válido:** evaluación respondida por usuarios autorizados del ámbito (operadores, analistas y gerencia) tras usar la plataforma en un periodo operativo.
- **Ventana de tiempo:** corte periódico de evaluación (p. ej., al cierre del piloto y revisiones periódicas).
- **Evidencia y casos borde:** encuesta o entrevista estructurada documentada. Se excluyen respuestas incompletas; se desagrega por rol para evitar sesgos.
- **Criterio / meta:** instrumento, escala y umbral por validar (`SUP-10`).

## MOE-06 – Preparación para analítica futura
- **Fórmula (terna de indicadores, fase futura):**
  1. $\text{Completitud} = \frac{\text{Registros históricos con las 5 variables y metadatos completos}}{\text{Total de registros históricos}} \times 100$ (`%`).
  2. $\text{Consistencia temporal} = \frac{\text{Registros sin duplicados ni instantes futuros}}{\text{Total de registros históricos}} \times 100$ (`%`).
  3. $\text{Disponibilidad de series} = \frac{\text{Ventanas continuas útiles para entrenamiento}}{\text{Total de ventanas evaluadas}} \times 100$ (`%`).
- **Definición de la unidad válida:** conjunto de históricos conservados y sincronizados destinados al servicio de analítica predictiva futura (`FL-08`).
- **Ventana de tiempo:** periodo histórico evaluado antes de habilitar la fase futura de predicción (horizonte de 30 min).
- **Evidencia y casos borde:** históricos conservados y metadatos de calidad (`UC-06`). No exige implementar IA en la primera fase.
- **Criterio / meta:** criterios técnicos por definir en fase futura.

## MOE-07 – Tiempo de respuesta de consulta
- **Fórmula:** $\Delta t_{\text{consulta}} = t_{\text{presentación}} - t_{\text{solicitud}}$ (`s`), reportando mediana y percentil 95 por periodo de evaluación.
- **Definición del evento válido:** consulta válida ejecutada en `UC-01` (condiciones integradas) o `UC-03` (históricos y tendencias) dentro del ámbito configurado. Se excluyen solicitudes rechazadas por parámetros inválidos o zona fuera de ámbito.
- **Ventana de tiempo:** desde $t_{\text{solicitud}}$ (recepción de la solicitud del usuario) hasta $t_{\text{presentación}}$ (entrega completa del resultado consultado).
- **Evidencia y casos borde:** marcas de tiempo de solicitud y respuesta del SoI. Se separan consultas de estado actual (`UC-01`) de consultas históricas extensas (`UC-03`).
- **Criterio / meta:** línea base y meta por validar (el caso no define umbral; `SUP-10`).

## MOE-08 – Comprensión de la información pública
- **Fórmula:**
  $$\text{Comprensión} = \frac{\text{Interpretaciones correctas de condición actual y alertas vigentes}}{\text{Total de respuestas evaluadas}} \times 100 \quad (\%)$$
- **Definición del evento válido:** respuesta en prueba breve de comprensión aplicada a ciudadanos/conductores y vecinos/peatones (`UC-04`) sobre qué condición y alerta muestra la plataforma para una zona.
- **Ventana de tiempo:** sesiones de evaluación de usabilidad/comprensión antes y durante el despliegue público.
- **Evidencia y casos borde:** protocolo de prueba breve con preguntas estandarizadas. Depende de la política de publicación (`SUP-05`) y de la definición de mensajes comprensibles (`SUP-15`).
- **Criterio / meta:** instrumento, línea base y meta por validar (`SUP-10`; `SUP-15`).

## MOE-09 – Trazabilidad de registros
- **Fórmula:**
  $$\text{Trazabilidad} = \frac{\text{Registros con marca temporal + ubicación + unidad + estado de calidad}}{\text{Total de registros almacenados en el periodo}} \times 100 \quad (\%)$$
- **Definición de la unidad válida:** registro histórico conservado que incluye de forma inseparable marca temporal real, referencia espacial, unidad de medida y estado de calidad (`UC-06`), sin alteración de la medición original.
- **Ventana de tiempo:** por zona y periodo evaluado (respalda `UC-03`, `UC-06` y reportes hacia `AutoridadAmbiental`, `NEED-09`).
- **Evidencia y casos borde:** registros históricos y metadatos de calidad, incluyendo auditoría de marcas `"observado"` (quién, cuándo y por qué, `SUP-21`).
- **Criterio / meta:** línea base y meta por validar (`SUP-10`).
