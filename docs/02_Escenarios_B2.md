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

- **ID y nombre:** UC-03 – Consultar históricos y tendencias.
- **Propósito:** Permitir que el analista compare la evolución de las variables ambientales y del flujo vehicular de una misma zona en distintos periodos, o de varias zonas en un mismo periodo, para reconocer tendencias y focos que requieren atención.
- **Actor principal:** Analista de movilidad/ambiente.
- **Actor secundario:** Autoridad ambiental (MINAM; OEFA en fiscalización), cuando consulta registros históricos para evaluación. Actor inferido (NEED-09), pendiente de validación.
- **Sujeto (SoI):** Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano (EcoTráfico-IoT).
- **Precondiciones:** La plataforma está disponible; existen registros históricos conservados para las zonas y periodos consultados; el actor cuenta con autorización de acceso según la política que deberá definirse (NEED-11, SUP-14). La autoridad ambiental solo accede a la información que esa política autorice.
- **Disparador:** El analista necesita conocer cómo han evolucionado las condiciones de una o varias zonas, por ejemplo para preparar un informe a la Gerencia o identificar focos críticos.

**Flujo principal:**
1. El actor solicita una consulta histórica e indica la(s) zona(s), el periodo o los periodos a comparar y las variables de interés.
2. El SoI verifica que los parámetros sean válidos y que las zonas pertenezcan al ámbito configurado.
3. El SoI recupera los registros históricos disponibles para las variables, zonas y periodos solicitados.
4. El SoI organiza los registros en series temporales comparables (misma variable, unidad y referencia temporal) por zona y periodo.
5. El SoI presenta la evolución de cada variable y la comparación solicitada (entre periodos de una zona o entre zonas en un periodo), indicando la cobertura de datos de cada serie.
6. El actor revisa la comparación y, si lo requiere, obtiene el reporte histórico de la consulta (formato por definir, SUP-13).

**Flujos alternativos:**
- **A1.** Si el actor compara periodos de distinta duración, el SoI lo advierte y presenta la comparación indicando la diferencia, sin ajustar los datos.
- **A2.** Si existen intervalos sin información, el SoI presenta los datos disponibles y señala los vacíos, sin completar valores de manera ficticia (coherente con UC-01, A2).
- **A3.** Si el periodo incluye registros sincronizados después de una pérdida de conectividad (UC-05), el SoI los presenta en su instante real de medición e indica que fueron sincronizados posteriormente.

**Excepciones:**
- **E1.** Si la zona solicitada no pertenece al ámbito configurado, el SoI informa que no hay datos consultables para esa ubicación.
- **E2.** Si no existen registros para el periodo solicitado, el SoI comunica que no hay información histórica disponible.
- **E3.** Si la cobertura de datos de una serie es insuficiente para comparar, el SoI lo informa y no presenta la tendencia como concluyente (el criterio mínimo de cobertura está por validar, SUP-11).
- **E4.** Si ocurre un fallo temporal de consulta, el SoI informa que no pudo completar la operación.

- **Postcondiciones:** La comparación queda presentada con su cobertura de datos. Los registros originales no se modifican ni se infieren datos faltantes.
- **Necesidades B1 relacionadas:** NEED-03 (históricos y tendencias), NEED-07 (comparar zonas e identificar focos), NEED-09 (registros trazables para la autoridad ambiental), NEED-11 (acceso autorizado).
- **Flujos B3 relacionados:** FL-03 (SoI → Analista: información histórica con metadatos de tiempo, ubicación y calidad); FL-04 (consultas y parámetros hacia el SoI; hoy tiene como origen solo al Operador, por lo que en el Paso 4 se ampliará al Analista); flujo SoI → Autoridad ambiental, por crear en el Paso 4.
- **MoE B4 relacionadas:** MOE-04 (cobertura de información válida), MOE-05 (utilidad para la gestión). No hay MoE de tiempo de respuesta de la consulta: el caso no lo define (brecha registrada).
- **Supuestos/asuntos por validar:** SUP-11 (criterio mínimo de cobertura para considerar válida una tendencia); SUP-12 (horizonte de conservación de históricos, el caso no lo indica); SUP-13 (formato y contenido del reporte histórico); SUP-14 (política de acceso: roles y qué información ve cada uno).
- **Justificación del reporte (paso 6):** la Sesión 4 (MagicGrid) propone "Obtener reporte histórico" como caso de uso típico, y NEED-03/NEED-09 requieren analizar y evaluar registros históricos fuera de la plataforma.
- **Criterios de aceptación:** La consulta identifica zona(s), periodo(s) y variables; las series se presentan con unidad y referencia temporal; los vacíos se distinguen de los valores medidos; las comparaciones indican la cobertura de cada serie; el reporte, si se solicita, corresponde exactamente a la consulta presentada.

## UC-04 – Consultar información pública (completar)
Actor sugerido: Ciudadano/conductor. Definir qué información sería pública, nivel de agregación, oportunidad y restricciones de privacidad/seguridad. La política está pendiente; no asumir publicación irrestricta. Vincular NEED-04 y FL-05.

## UC-05 – Gestionar continuidad y sincronización (completar)
Actor sugerido: Personal técnico. Considerar pérdida/restablecimiento de internet, almacenamiento temporal y sincronización. Precisar el significado de “50 lecturas” como asunto por validar. Vincular FL-06, FL-07 y MOE-03.

## UC-06 – Revisar calidad y estado de la información (completar)
Actor sugerido: Administrador autorizado. Definir cómo se identifican registros incompletos, inválidos o atrasados, sin introducir una arquitectura interna. Vincular NEED-05, FL-07 y MOE-04.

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
