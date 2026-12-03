# EcoTráfico-IoT: caso y alcance

## Descripción narrativa del problema
En las principales arterias viales de Lima Metropolitana, el crecimiento del parque automotor ha incrementado la presión sobre la movilidad urbana. Durante las horas de mayor circulación se forman congestiones en intersecciones y corredores viales. Los vehículos detenidos o desplazándose lentamente contribuyen a las emisiones y, en determinadas condiciones, coinciden con episodios de deterioro de la calidad del aire y aumento de la temperatura local. Peatones, conductores, vecinos y personas que realizan actividades cerca de las vías quedan expuestos a estas condiciones.

La Gerencia de Movilidad y Gestión Ambiental necesita comprender mejor la relación entre el comportamiento del tránsito y las condiciones ambientales. Sin embargo, la información disponible se encuentra fragmentada: las mediciones ambientales existentes no necesariamente se encuentran asociadas temporal y espacialmente con el flujo vehicular de cada intersección. Los reportes pueden proceder de distintas fuentes, tener diferentes frecuencias o presentar periodos sin información. Esta situación dificulta reconocer focos críticos, comparar zonas y comunicar oportunamente las condiciones que requieren atención.

Por ello, la Gerencia solicita a un equipo de Ingeniería de Sistemas una Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano. La plataforma deberá ofrecer información integrada de las variables observadas, identificar condiciones que superen determinados umbrales, emitir alertas y conservar datos históricos. La solución debe ser distribuida, autónoma y de bajo costo, y debe prepararse para incorporar en una etapa posterior capacidades de analítica predictiva.

## Variables de primera fase
1. Temperatura ambiente (°C).
2. Humedad relativa (%).
3. Calidad del aire (ICA y/o material particulado).
4. Concentración de CO₂ (ppm).
5. Flujo vehicular (vehículos/minuto).

Frecuencia de actualización: cada 5 segundos. Alertas locales: CO₂ > 1000 ppm, temperatura > 38 °C o ICA > 150; emisión local en menos de 500 ms. Flujo > 25 vehículos/minuto se considera congestión alta.

## Ficha del Sistema de Interés
- Nombre del SoI: Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano (EcoTráfico-IoT).
- Propósito: Proporcionar información integrada y oportuna de temperatura, humedad relativa, calidad del aire, concentración de CO₂ y flujo vehicular en intersecciones críticas de Lima Metropolitana, con alertas ante condiciones que superen los umbrales definidos y conservación de históricos, para apoyar la gestión de la movilidad y del ambiente urbano.
- Beneficiarios principales: Gerencia de Movilidad y Gestión Ambiental; operadores del centro de control; analistas de movilidad/ambiente; ciudadanos y conductores que transitan o realizan actividades cerca de las vías.
- Frontera: el SoI es la plataforma completa considerada como una unidad. Entorno, actores, infraestructura de conectividad y futuro servicio analítico se representan como externos cuando corresponda.
- Incluye en primera fase: monitoreo de las cinco variables (temperatura, humedad relativa, calidad del aire, CO₂ y flujo vehicular), validación local, alertas, conservación/sincronización ante pérdida de conectividad y consulta de información.
- Se reserva para fase futura: predicción de picos de contaminación con horizonte de 30 minutos y recomendaciones preventivas de desvío.
- Exclusiones:
  1. Control de semáforos o actuación directa sobre el tránsito.
  2. Sanción o fiscalización ambiental, que corresponde a la autoridad competente.
  3. Predicción con IA en esta fase.
  4. Selección de las intersecciones y zonas del piloto, pendiente porque el caso no las define.
  5. Decisiones de arquitectura interna (sensores, microcontroladores, comunicaciones, base de datos, dashboard), que corresponden a la Caja Blanca.

## Supuestos y asuntos por validar
1. **SUP-01:** El caso no define qué umbral o criterio determina "mala calidad del aire"; por ello la condición crítica (congestión alta > 25 veh/min + mala calidad del aire) queda pendiente de definición.
2. **SUP-02:** "Al menos 50 lecturas" durante la pérdida de internet: falta precisar si son lecturas por variable, por punto de monitoreo o registros completos.
3. **SUP-03:** Calidad del aire se representa mediante ICA y/o material particulado; la representación definitiva está pendiente.
4. **SUP-04:** El alcance territorial del piloto no está cerrado; se requieren datos de aforo vehicular, mediciones ambientales previas y priorización de la Gerencia para seleccionar intersecciones.
5. **SUP-05:** La política de información pública (qué datos y alertas ven ciudadanos/conductores y cuáles requieren autorización) está pendiente.
6. **SUP-06:** Las reglas para considerar una medición válida o inválida no están definidas en el caso.
7. **SUP-07:** El canal por el que el operador recibe las alertas y el mecanismo alternativo si ese canal falla no están definidos.
8. **SUP-08:** El consumo máximo de 1.5 W y la operación con energía solar y baterías se registran como restricciones de la solución, no como necesidades de los interesados.
9. **SUP-09:** El mecanismo y la evidencia de sincronización tras recuperar la conectividad (cómo se confirma que los datos conservados llegaron completos) no están definidos.
10. **SUP-10:** Varias MoE no tienen meta explícita en el caso; sus líneas base y metas deben establecerse por medición y validarse con los interesados.
11. **SUP-11:** El caso no define un criterio mínimo de cobertura de datos para considerar válida una tendencia o comparación histórica.
12. **SUP-12:** El caso no indica durante cuánto tiempo deben conservarse los datos históricos.
13. **SUP-13:** El formato y contenido del reporte histórico no están definidos; se precisarán al derivar requisitos (W1) con analistas y autoridad ambiental.
14. **SUP-14:** La política de acceso (roles y qué información o acciones corresponden a cada uno) está pendiente; complementa a SUP-05, que trata solo la información pública.
15. **SUP-15:** No está definido cómo expresar las variables para el público en términos comprensibles (p. ej., ICA o CO₂ en lenguaje no técnico); no se inventan categorías: dependen de SUP-01 y de los umbrales del caso.
16. **SUP-16:** No está definido si la información pública se presenta en tiempo real o con un retraso o agregación establecidos por la Gerencia.
17. **SUP-17:** No está definida la regla a aplicar si una interrupción supera la capacidad de conservación local (qué lecturas se priorizan o descartan).
18. **SUP-18:** El caso no define el tiempo máximo sin conexión que debe soportar el sistema; si las 50 lecturas son registros completos cada 5 s, equivaldrían a ≈ 250 s (≈ 4 min), valor derivado que debe validarse.
19. **SUP-19:** El caso no define la autonomía energética (horas o días sin radiación solar) que debe tener el sistema; la pérdida de energía se distingue de la pérdida de conectividad.
20. **SUP-20:** No está definida la tolerancia (margen sobre el periodo de 5 s) para considerar un registro como atrasado.
21. **SUP-21:** La posibilidad de marcar registros como "observados" es una propuesta del estudiante para UC-06; debe validarse con la Gerencia.

## Interesados evaluados (B1)
Se evaluaron los nueve interesados de partida indicados en la guía. Las necesidades se registran en `data/01_interesados_necesidades_B1.csv` (NEED-01 a NEED-10).

| Interesado de partida (guía) | Resultado de la evaluación |
|---|---|
| Gerencia de Movilidad y Gestión Ambiental | NEED-01, NEED-07 |
| Operadores del centro de control | NEED-02 |
| Analistas | NEED-03 |
| Ciudadanos/conductores | NEED-04; vecinos y peatones expuestos en NEED-10 |
| Personal técnico de operación y mantenimiento | NEED-05 |
| Administradores | NEED-06; NEED-11 (acceso autorizado, junto con la Gerencia) |
| Proveedores/infraestructura de conectividad | Evaluado: presta un servicio al SoI pero no espera de él un resultado propio; se modela como entidad externa en B3 (FL-06), no como interesado con necesidad. |
| Autoridades | NEED-09 (autoridad ambiental: MINAM; OEFA en fiscalización) |
| Futuro servicio/equipo de analítica | NEED-08 (fase futura) |
