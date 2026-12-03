# Escenarios B2 – EcoTráfico-IoT

Los dos primeros escenarios son ejemplos completos. Los demás se dejan como guías para que el estudiante los complete y los ajuste con trazabilidad.

## UC-01 – Consultar condiciones integradas de una intersección

- **Actor principal:** Analista de movilidad/ambiente. Actor secundario: operador del centro de control.
- **Objetivo:** consultar información ambiental y vehicular integrada para una intersección y periodo.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** plataforma disponible; registros existentes para la zona/periodo; actor autorizado conforme a política pendiente.
- **Disparador:** el analista necesita revisar condiciones de una intersección.
- **Flujo principal:**
  1. El actor selecciona intersección/zona y periodo.
  2. El SoI valida los parámetros.
  3. El SoI recupera registros disponibles de las variables observadas.
  4. El SoI organiza la información temporal y espacialmente.
  5. El SoI presenta valores, unidades, marcas temporales y disponibilidad.
  6. El actor revisa los resultados.
- **Alternativas:** si hay datos parciales, se presentan con indicación explícita de vacíos; si falta periodo, se solicita o aplica uno acordado.
- **Excepciones:** zona fuera del ámbito; ausencia de registros; fallo temporal de consulta.
- **Postcondición:** información disponible presentada sin alterar mediciones ni inventar datos.
- **Necesidad:** NEED-01.
- **Flujos:** FL-01 y FL-03 (ver catálogo).
- **MoE:** MOE-02, MOE-04 y MOE-05, según se concreten.
- **Criterios de aceptación:** consulta identifica zona y periodo; presenta variable/unidad/tiempo; diferencia dato ausente de dato medido.

## UC-02 – Gestionar alerta por superación de umbral ambiental

- **Actor principal:** Operador del centro de control.
- **Objetivo:** recibir y consultar alerta local cuando una medición válida supera un umbral ambiental definido.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** plataforma operativa; mediciones recibidas; umbrales configurados. Umbrales dados: CO₂ > 1000 ppm, temperatura > 38 °C o ICA > 150.
- **Disparador:** medición válida supera uno de los umbrales.
- **Flujo principal:**
  1. El SoI recibe medición, unidad, tiempo y referencia espacial.
  2. Verifica la validez según reglas que deben precisarse.
  3. Compara con el umbral aplicable.
  4. Genera alerta local.
  5. Registra variable, valor, umbral, ubicación y tiempo.
  6. Comunica la alerta al operador.
  7. El operador consulta el detalle.
- **Alternativas:** si no supera umbral, no se genera esta alerta; si internet está caído, la alerta local no depende de internet y los datos pendientes se conservan.
- **Excepciones:** medición inválida; fallo del canal de comunicación al operador (mecanismo alternativo por definir).
- **Postcondición:** alerta local generada en menos de 500 ms y evento consultable.
- **Necesidad:** NEED-02.
- **Flujos:** FL-01 y FL-02.
- **MoE:** MOE-01.
- **Criterios de aceptación:** alerta asociada a medición válida, identifica variable/valor/unidad/ubicación/hora y cumple <500 ms.
- **Precaución:** esto no equivale a la condición crítica compuesta por congestión alta y mala calidad del aire; la definición de mala calidad del aire está pendiente.

## UC-03 – Consultar históricos y tendencias
- **Actor principal:** Analista de movilidad/ambiente. Actor secundario: autoridad ambiental (MINAM; OEFA en fiscalización), inferido.
- **Objetivo:** comparar la evolución de las variables de una zona entre periodos, o de varias zonas en un periodo, para reconocer tendencias y focos.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** plataforma disponible; históricos conservados para la zona/periodo; actor autorizado conforme a política pendiente (la autoridad ve solo lo autorizado).
- **Disparador:** el analista necesita conocer cómo evolucionaron las condiciones de una o varias zonas.
- **Flujo principal:**
  1. El actor indica zona(s), periodo(s) y variables.
  2. El SoI valida los parámetros.
  3. El SoI recupera los registros históricos disponibles.
  4. El SoI organiza series comparables (variable, unidad, tiempo).
  5. El SoI presenta la evolución y la comparación, con la cobertura de cada serie.
  6. El actor revisa y, si lo requiere, obtiene el reporte histórico de la consulta.
- **Alternativas:**
  - Periodos de distinta duración: se advierte, sin ajustar datos.
  - Vacíos de información: se señalan, sin completar valores.
  - Registros sincronizados tras pérdida de conectividad: se muestran en su hora real, marcados como sincronizados.
- **Excepciones:**
  - Zona fuera del ámbito.
  - Sin registros para el periodo.
  - Cobertura insuficiente: la tendencia no se presenta como concluyente.
  - Fallo temporal de consulta.
- **Postcondición:** comparación presentada con su cobertura, sin alterar registros ni inventar datos.
- **Necesidades:** NEED-03, NEED-07, NEED-09, NEED-11.
- **Flujos:** FL-03 y FL-04 (ampliar FL-04 al analista y crear SoI → autoridad ambiental en el Paso 4).
- **MoE:** MOE-04 y MOE-05. Brecha: no hay MoE de tiempo de respuesta (el caso no lo define).
- **Supuestos:** SUP-11 (cobertura mínima), SUP-12 (tiempo de conservación), SUP-13 (formato del reporte), SUP-14 (política de acceso).
- **Criterios de aceptación:** identifica zona(s), periodo(s) y variables; presenta unidad y tiempo; distingue vacíos de datos medidos; indica cobertura; el reporte corresponde a la consulta.

## UC-04 – Consultar información pública de condiciones ambientales y de tránsito
- **Actor principal:** Ciudadano/conductor. Actor secundario: vecinos y peatones expuestos.
- **Objetivo:** conocer, en términos comprensibles, las condiciones actuales y alertas vigentes de una zona para decidir cómo transitarla o reducir su exposición.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** plataforma operativa; la zona tiene información publicable según la política pendiente. No requiere autorización, pero solo muestra lo declarado público.
- **Disparador:** el actor quiere saber cómo están las condiciones de una zona.
- **Flujo principal:**
  1. El actor solicita la información de una zona.
  2. El SoI verifica que la zona tenga información publicable.
  3. El SoI obtiene las condiciones más recientes y las alertas vigentes.
  4. El SoI las expresa en términos comprensibles, sin valores técnicos ni información restringida.
  5. El SoI presenta condiciones, nivel de flujo y alertas, con la hora de actualización.
  6. El actor revisa la información.
- **Alternativas:**
  - Alerta vigente: se destaca, si la política permite difundirla.
  - Dato no reciente: se muestra la hora del último dato y se advierte.
  - Variables sin dato válido: se indican como no disponibles.
- **Excepciones:**
  - Zona fuera del ámbito.
  - Zona sin información pública.
  - Fallo temporal: no se presentan datos anteriores como actuales.
- **Postcondición:** información comprensible entregada con su hora, sin exponer datos restringidos.
- **Necesidades:** NEED-04, NEED-10, NEED-11.
- **Flujos:** FL-05 (ampliar a vecinos/peatones y crear la consulta Ciudadano → SoI en el Paso 4).
- **MoE:** MOE-02 y MOE-05. Brecha: no hay MoE de comprensión del público.
- **Supuestos:** SUP-05 (política pública), SUP-15 (mensajes comprensibles, sin inventar categorías), SUP-16 (tiempo real o con retraso/agregación).
- **Criterios de aceptación:** corresponde a la zona; indica hora de actualización; distingue datos no disponibles o desactualizados; no muestra información restringida; mensajes comprensibles.

## UC-05 – Gestionar continuidad y sincronización
- **Actor principal:** Personal técnico de operación y mantenimiento. Actor secundario: infraestructura de conectividad (actor sistema).
- **Objetivo:** verificar que no se pierdan datos durante una pérdida de internet y que, al restablecerse, la información conservada se sincronice completa.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** plataforma operativa y midiendo; técnico autorizado (NEED-11).
- **Disparador:** el SoI pierde la conexión externa a internet.
- **Flujo principal:**
  1. El SoI detecta la pérdida de conectividad y registra el inicio de la interrupción.
  2. El SoI sigue midiendo y conserva localmente al menos las últimas 50 lecturas (unidad por validar).
  3. Las alertas locales siguen generándose sin depender de internet (UC-02).
  4. El técnico consulta el estado de continuidad: interrupción activa, duración y lecturas conservadas.
  5. Al restablecerse la conexión, el SoI sincroniza las lecturas conservadas y obtiene la confirmación de recepción.
  6. El SoI registra el fin de la interrupción, su duración y el resultado de la sincronización.
  7. El técnico verifica que la sincronización quedó completa.
- **Alternativas:**
  - Conexión intermitente: el SoI sincroniza por partes hasta completar lo pendiente.
  - Interrupción breve: se sincroniza sin intervención del técnico; queda registrada.
- **Excepciones:**
  - Se supera la capacidad de conservación: el SoI avisa al técnico del riesgo de pérdida (regla de descarte por definir).
  - Sincronización sin confirmación: las lecturas siguen como pendientes y se reintenta.
  - Si además se agota la energía, el SoI deja de medir; al reanudar registra la interrupción y su duración, sin inventar datos del periodo sin medición.
- **Postcondición:** lecturas conservadas sincronizadas con su hora real de medición; interrupción registrada con su duración y resultado.
- **Necesidades:** NEED-05, NEED-08, NEED-11.
- **Flujos:** FL-06 (infraestructura de conectividad ↔ SoI), FL-07 (técnico ↔ SoI).
- **MoE:** MOE-03 (continuidad de datos). Dato derivado del caso: si las 50 lecturas son registros completos cada 5 s, la autonomía de datos sería ≈ 250 s (≈ 4 min); por validar.
- **Supuestos:** SUP-02 (unidad de las 50 lecturas), SUP-09 (evidencia de sincronización), SUP-17 (regla de descarte al superar la capacidad), SUP-18 (tiempo máximo sin conexión no definido), SUP-19 (autonomía energética no definida).
- **Criterios de aceptación:** no se pierden lecturas dentro de la capacidad definida; las alertas locales no dependen de internet; la sincronización se confirma; cada interrupción queda registrada con inicio, fin y resultado.

## UC-06 – Revisar calidad y estado de la información
- **Actor principal:** Administrador del sistema autorizado. Actor secundario: analista de movilidad/ambiente.
- **Objetivo:** identificar registros incompletos, inválidos o atrasados por zona y periodo, para que no se interpreten como información válida.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** plataforma operativa; existen registros para la zona/periodo; administrador autorizado (NEED-11).
- **Disparador:** revisión periódica de calidad o aviso de posibles datos anómalos.
- **Criterios de clasificación (observables, derivados del caso):**
  - Incompleto: falta variable, valor, unidad, instante o referencia espacial (UC-02, paso 1), o alguna de las 5 variables.
  - Atrasado: sin registro nuevo de un punto por más del periodo de actualización de 5 s (tolerancia por definir).
  - Inválido: valor físicamente imposible (humedad fuera de 0–100 %, flujo o CO₂ negativos), unidad incoherente o instante futuro/duplicado.
  - Sincronizado: llegó tarde por pérdida de conectividad (UC-05); es válido y conserva su hora real.
- **Flujo principal:**
  1. El administrador indica zona(s) y periodo a revisar.
  2. El SoI clasifica los registros según los criterios de calidad.
  3. El SoI presenta un resumen por zona y periodo: registros válidos, incompletos, inválidos, atrasados y sincronizados.
  4. El administrador consulta el detalle de los registros observados.
  5. El administrador marca un registro como "observado", con justificación, para excluirlo de los análisis.
  6. El SoI registra la marca (quién, cuándo y por qué) sin modificar la medición original.
- **Alternativas:**
  - Sin registros con problemas: el SoI informa que la calidad del periodo es conforme.
  - Problema recurrente en un punto: el SoI lo destaca para que el personal técnico lo revise (UC-05).
- **Excepciones:**
  - Zona fuera del ámbito o periodo sin registros.
  - Actor sin autorización: no puede marcar registros.
  - Fallo temporal de la revisión.
- **Postcondición:** estado de calidad conocido y marcas registradas con su justificación; mediciones originales intactas.
- **Necesidades:** NEED-05, NEED-06, NEED-11.
- **Flujos:** FL-07 (técnico/administrador ↔ SoI: estado, diagnóstico y acciones autorizadas).
- **MoE:** MOE-04 (cobertura de información válida), calculada con esta clasificación; MOE-02 (actualización oportuna) para los atrasados.
- **Supuestos:** SUP-06 (rangos plausibles por variable), SUP-20 (tolerancia para considerar un registro atrasado), SUP-21 (la marca "observado" es una propuesta del estudiante; validar con la Gerencia).
- **Criterios de aceptación:** cada registro queda clasificado con un criterio observable; el resumen distingue las cinco categorías; las marcas guardan autor, fecha y justificación; ninguna medición original se altera.

## Plantilla obligatoria para escenarios pendientes
- ID y nombre:
- Actor principal/secundarios:
- Objetivo:
- Sujeto (SoI):
- Precondiciones:
- Disparador:
- Flujo principal numerado:
- Flujos alternativos:
- Excepciones:
- Postcondiciones:
- Necesidades B1 relacionadas:
- Flujos B3 relacionados:
- MoE B4 relacionadas:
- Supuestos/asuntos por validar:
- Criterios de aceptación:
