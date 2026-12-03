# Contexto para continuar el LAB03 (traspaso a otra IA)

> Léelo completo antes de tocar nada. Autor del trabajo: Brayam Esmith Alfaro Urtecho (GitHub `aNew-54`). Idioma: español.

## 1. Qué es esto
- **Curso:** Sistemas Complejos, Universidad Nacional de Cajamarca (UNC), ciclo 2026-II, docente Edwin Valencia Castillo. El curso trata Sistemas Ciberfísicos (CPS), MBSE y **OMG SysML v2** (VS Code + extensión **Syside**).
- **Tarea:** LAB03 "Análisis de Caja Negra y modelado con OMG SysML v2", **individual**, sobre el caso **EcoTráfico-IoT**.
- **Guía (fuente de verdad):** `…/Sistemas Complejos/Unidad I/Semana 4/Laboratorio 03/TAREA - LAB03 BLACK BOX.docx`. Starter original (NO editar): `…/Laboratorio 03/Starter_EcoTrafico_MagicGrid_CajaNegra_v2/`. Teoría: `…/Unidad I/Semana 4/Sesión 4 - Metodología MagicGrid.pdf`.
- **Repo de trabajo:** carpeta local `…/Sistemas Complejos/Ecotrafico/`, remote `mbse` → https://github.com/aNew-54/ecotrafico-mbse-alfaro-brayam (público). El remote `origin` es el repo del LAB02: **no hacer push ahí**.

## 2. El caso (resumen)
Lima Metropolitana: la Gerencia de Movilidad y Gestión Ambiental necesita integrar información ambiental y de flujo vehicular hoy fragmentada. Pide una **Plataforma IoT Evolutiva** que ofrezca información integrada, identifique superación de umbrales, emita alertas y conserve históricos; distribuida, autónoma y de bajo costo; preparada para analítica predictiva futura.
- Variables (primera fase): temperatura (°C), humedad relativa (%), calidad del aire (ICA y/o partículas, por definir), CO₂ (ppm), flujo vehicular (veh/min). Actualización cada **5 s**.
- Alertas locales: CO₂ > 1000 ppm, T > 38 °C o ICA > 150, en **< 500 ms**.
- Congestión alta: > 25 veh/min; crítica si coincide con "mala calidad del aire" (**umbral NO definido**).
- Energía: exterior, solar + baterías, consumo máx. 1.5 W (restricción, no necesidad).
- Conectividad: conservar al menos las últimas **50 lecturas** y sincronizar al volver internet (unidad por aclarar).
- Futuro: IA para predecir picos 30 min antes y recomendar desvíos (**fase futura**).

## 3. Lo que pide la guía (MagicGrid, capa Problema / Caja Negra)
Pasos: (1) SoI y alcance → (2) B1 necesidades → (3) B2 casos de uso y escenarios → (4) B3 contexto y flujos → (5) B4 MoE → (6) trazabilidad B1–B4 → (sección 6) validar en Syside, exportar vistas a `evidence/diagrams/`, capturas en `evidence/screenshots/`, commit.
Mínimos: ≥8 NEED; ≥6 UC (en CSV y en `.sysml` con subject, actor, objective); ≥3 escenarios completos (uno de conectividad); ≥6 entidades externas y ≥8 flujos nombrados; ≥5 MoE operacionalizables; matriz NEED–UC–FL–MOE con brechas; ≥5 supuestos.
**Rúbrica (20):** SoI 2 · B1 3 · B2 4 · B3 3 · B4 3 · Trazabilidad 2 · SysML y validación 2 · Organización/versionado 1.

Archivos del repo: `docs/01_Caso_y_alcance.md`, `docs/02_Escenarios_B2.md`, `model/sysml/EcoTrafico_CajaNegra.sysml`, `data/01…05_*.csv`, `evidence/`.

## 4. Estado
| Paso | Estado | Commit |
|---|---|---|
| Estructura desde starter | Hecho | 62b7aae |
| 1. SoI y alcance (propósito con las 5 variables, exclusiones, SUP-01..10) | Hecho | b36ee9f |
| 2. B1 (NEED-01..10 + tabla "Interesados evaluados") | Hecho | 9e8396a |
| 3. UC-03 | Hecho | b199317 |
| 3. UC-04 + UC-03 compacto | Hecho | 9c60117 |
| 3. UC-05 | Hecho | b3dc6b6 |
| 3. UC-06 | Hecho | 6c6205f |
| Energía LAB02 (subsistema solar) en mbse | Hecho | 25c3f07 (pendiente subirlo a origin, ver sección 8) |
| .gitignore (.DS_Store) | Hecho | 05438f4 |
| 4. B3 contexto y flujos (11 flujos FL-01..FL-11, 15 conexiones, SoI en contexto, VistaContextoB3, FlujoContexto con 2 end) | Hecho | dd84f65 |
| 5. B4 MoE | **Pendiente** | |
| 6. Trazabilidad | **Pendiente** | |
| Validación Syside + evidencias | **Pendiente** | |

**Problema abierto:** VS Code/Syside marca **1 problema** en `EcoTrafico_CajaNegra.sysml` (panel Problems). Pedirle a Brayam el texto exacto del error y corregirlo antes del Paso 4. Además, Syside está en plan **Free** y muestra "Unlock SysMLv2 Views with a paid Syside plan": hay que ver con Brayam cómo obtener los diagramas para `evidence/diagrams/` (otra herramienta o capturas del código validado).
Causa probable (sin confirmar, revisión manual): `connection def FlujoContexto;` declarado sin extremos (`end`), heredado del starter, línea 96. Ninguna otra construcción del archivo luce inválida (nombres no duplicados, todos los tipos definidos, llaves balanceadas). La CLI `syside check` incluida en la extensión requiere licencia, por lo que no se pudo validar desde terminal.
Resuelto: `connection def FlujoContexto` ahora tiene dos `end`.

## 5. Decisiones tomadas (no reabrir sin preguntar)
- **Formato de escenarios:** compacto, en viñetas, como UC-01 del starter: Actor principal (+secundario), Objetivo, Sujeto, Precondiciones, Disparador, Flujo principal numerado corto, Alternativas (viñetas de 1 línea), Excepciones (viñetas de 1 línea), Postcondición, Necesidades, Flujos, MoE, Supuestos, Criterios de aceptación. UC-01 y UC-02 se dejaron como vienen del starter.
- **Actores por UC:**
  - UC-03 Consultar históricos y tendencias: Analista; secundario **AutoridadAmbiental** (MINAM; OEFA en fiscalización), inferida. Incluye "obtener el reporte histórico" (justificado por la Sesión 4: "Obtener reporte histórico").
  - UC-04 Consultar información pública: Ciudadano/conductor; secundario **VecinoPeaton**. Sin autenticación, pero solo lo que la política declare público.
  - UC-05 Gestionar continuidad y sincronización: Personal técnico; secundario **InfraestructuraConectividad** (actor sistema).
  - UC-06 Revisar calidad y estado de la información: Administrador autorizado; secundario Analista.
- **Necesidades nuevas:** NEED-09 Autoridad ambiental (registros trazables; inferida, Sesión 4 SN-04). NEED-10 Vecinos y peatones expuestos (derivada del caso 3.1). NEED-11 Acceso autorizado (Gerencia/Administrador; inferida de la guía: "información pública vs. que requiere autorización"). La seguridad/autenticación que mencionó el docente se expresa como **NEED-11**, no como subsistema (Caja Negra).
- **Proveedor de conectividad:** evaluado; no es interesado con necesidad, va como **entidad externa en B3 (FL-06)**.
- **Criterios de calidad (UC-06):** Incompleto = falta variable/valor/unidad/instante/referencia espacial o alguna de las 5 variables. Atrasado = sin registro nuevo por más de 5 s (tolerancia SUP-20). Inválido = valor físicamente imposible (humedad fuera de 0–100 %, flujo o CO₂ negativos), unidad incoherente, instante futuro/duplicado. Sincronizado = llegó tarde por pérdida de internet; es válido y conserva su hora real. El administrador marca "observado" con justificación; nunca modifica la medición.
- **Internet ≠ energía:** UC-05 trata la pérdida de **internet**. La energía (solar/baterías) es restricción; su agotamiento aparece solo como excepción en UC-05 y como SUP-19.
- **Dato derivado:** si las 50 lecturas son registros completos cada 5 s → ≈ 250 s (≈ 4 min) sin conexión. Es derivado y **por validar** (SUP-18).
- **Supuestos registrados** en `docs/01_Caso_y_alcance.md`: SUP-01 mala calidad del aire sin umbral · 02 unidad de 50 lecturas · 03 ICA vs partículas · 04 zonas del piloto · 05 política pública · 06 reglas de validez · 07 canal de alerta · 08 energía como restricción · 09 evidencia de sincronización · 10 metas de MoE · 11 cobertura mínima para tendencias · 12 tiempo de conservación de históricos · 13 formato del reporte (se define en W1) · 14 política de acceso/roles · 15 mensajes comprensibles al público · 16 público en tiempo real o con retraso · 17 regla de descarte al llenar la capacidad · 18 tiempo máx. sin conexión · 19 autonomía energética · 20 tolerancia de "atrasado" · 21 marca "observado" es propuesta.

## 6. Brechas ya detectadas para los pasos que faltan
- **B3:** (RESUELTO en Paso 4: FL-04 ampliado, FL-09/FL-10/FL-11 creados, SoI en el contexto con 15 conexiones y VistaContextoB3.) FL-04 hoy solo tiene origen "Operador"; ampliar a **Analista**. Crear flujo **SoI → Autoridad ambiental** (históricos/reporte). Crear consulta **Ciudadano/Vecino → SoI** y ampliar FL-05 a vecinos/peatones. En el `.sysml`, `part contexto` ya tiene las partes de las entidades (incluye `autoridad` y `vecino`), pero **falta el SoI dentro del contexto y las conexiones/flujos** (usar `connection def FlujoContexto` o `connect`/`flow`; validar con Syside). Mínimo 6 entidades y 8 flujos con nombre; distinguir los futuros (FL-08 analítica).
- **B4:** no hay MoE de **tiempo de respuesta de consulta** (UC-03) ni de **comprensión del público** (UC-04): definir el procedimiento y dejar la meta "por validar", sin inventar valores. Revisar MOE-03 con el dato derivado de ≈ 4 min.
- **Trazabilidad:** actualizar `05_trazabilidad_B1_B4.csv` con NEED-09/10/11 y los nuevos flujos/MoE; registrar brechas.

## 7. Reglas de trabajo (obligatorias)
1. **Caja Negra:** el SoI es una sola unidad. Prohibido introducir sensores, ESP32, gateway, MQTT, base de datos, dashboard o microservicios.
2. **No inventar** umbrales (p. ej., "mala calidad del aire"), zonas/intersecciones, metas ni formatos: registrarlos como supuestos.
3. La IA predictiva es **fase futura**.
4. **Ir paso a paso:** antes de cada paso, preguntarle a Brayam lo necesario, proponer con **sustentación** (de dónde sale: caso, guía o sesión, y por qué) y esperar su "ok"; mostrar el borrador antes del commit.
5. **Un commit por paso** (y uno por UC), mensajes en español tipo `feat:`/`docs:`, **sin líneas Co-Authored-By ni de ninguna IA**; autor Brayam. Push a `mbse main`.
6. No incluir en commits: `.DS_Store`, `model/ecotrafico_arquitectura.sysml` (cambio propio del LAB02), `cloud/`, `firmware/`, `docs/.gitkeep`.
7. Mantener coherencia de IDs (NEED, UC, FL, MOE, SUP) entre CSV, Markdown y `.sysml`; nombres del catálogo = nombres del `.sysml`.
8. CSV: UTF-8 con BOM y separador coma; editarlos con un parser CSV.

## 8. Pendientes inmediatos
1. **Paso 5 (B4 MoE)** — propuesta de Claude, **todavía NO aprobada por Brayam** (preguntarle antes de aplicar):
   - Mantener MOE-01 a MOE-06 del starter.
   - **MOE-07 Tiempo de respuesta de consulta** (UC-01/UC-03): tiempo entre la solicitud y la presentación del resultado; unidad s; fuente: marcas de tiempo; periodo: por consulta; meta: por validar (medir línea base primero; el caso no la define).
   - **MOE-08 Comprensión de la información pública** (UC-04; NEED-04, NEED-10): % de usuarios que interpretan correctamente la condición mostrada; fuente: prueba breve con ciudadanos; meta: por validar.
   - **MOE-09 Trazabilidad de registros** (UC-06; NEED-09): % de registros con hora, ubicación, unidad y estado de calidad; fuente: registros y metadatos; meta: por validar.
   - En MOE-03 anotar como referencia el dato derivado ≈ 250 s (≈ 4 min) si las 50 lecturas son registros completos (SUP-18), por validar.
   - Actualizar `data/04_medidas_efectividad_B4.csv` y las líneas **MoE:** de los escenarios si cambian.
2. **Paso 6 (trazabilidad):** completar `data/05_trazabilidad_B1_B4.csv` con NEED-01..NEED-11 → UC → FL-01..FL-11 → MOE, y una columna de brechas (p. ej., NEED-11 sin MoE propia; FL-08 futuro).
3. **Validación y evidencias:** captura del panel Problems de VS Code en 0 errores → `evidence/screenshots/`; exportar desde Syside (licencia ya activada en VS Code) `VistaContextoB3` y una vista de casos de uso → `evidence/diagrams/`. La CLI `syside check` no toma la licencia de VS Code (pide SYSIDE_LICENSE_KEY).
4. **Subir la energía del LAB02 al repo privado `origin`** (solo ese commit, sin la historia del LAB03). En zsh hay que usar `${C}` porque `$C:r…` se interpreta como modificador:
```
git fetch origin
export GIT_INDEX_FILE=$(mktemp -u)
git read-tree origin/main
git update-index --add model/ecotrafico_arquitectura.sysml docs/.gitkeep cloud/.gitkeep firmware/.gitkeep
C=$(git commit-tree $(git write-tree) -p origin/main -m "feat(sysmlv2): agrega subsistema de energía solar a la arquitectura de EcoTrafico-IoT")
unset GIT_INDEX_FILE
git push origin ${C}:refs/heads/main
```
