package EcoTrafico_CajaNegra {

    // Sistema de Interés (SoI): se mantiene como una unidad en Caja Negra.
    part def PlataformaEcoTrafico;
    part ecoTrafico : PlataformaEcoTrafico;

    // Actores y entidades externas relevantes para el contexto.
    part def GerenciaMovilidadAmbiente;
    part def OperadorCentroControl;
    part def AnalistaMovilidadAmbiente;
    part def CiudadanoConductor;
    part def PersonalOperacionMantenimiento;
    part def AdministradorSistema;
    part def InfraestructuraConectividad;
    part def EntornoVialAtmosferico;
    part def ServicioAnaliticaFutura;
    part def AutoridadAmbiental; // Actor inferido (NEED-09): MINAM; OEFA en fiscalización.
    part def VecinoPeaton; // Actor derivado del caso (NEED-10).

    // B2 – Casos de uso. Los escenarios detallados están en docs/02_Escenarios_B2.md.
    use case def UC01_ConsultarCondicionesIntegradas {
        subject sistema : PlataformaEcoTrafico;
        actor operador : OperadorCentroControl;
        objective {
            doc /* Consultar las condiciones ambientales y de flujo vehicular
                   integradas para una intersección, zona y periodo. */
        }
    }

    use case def UC02_GestionarAlertaUmbralAmbiental {
        subject sistema : PlataformaEcoTrafico;
        actor operador : OperadorCentroControl;
        objective {
            doc /* Recibir y consultar una alerta local cuando una medición válida
                   supera un umbral ambiental establecido. */
        }
    }

    use case def UC03_ConsultarHistoricosTendencias {
        subject sistema : PlataformaEcoTrafico;
        actor analista : AnalistaMovilidadAmbiente;
        actor autoridad : AutoridadAmbiental;
        objective {
            doc /* El analista compara la evolución de las variables ambientales
                   y del flujo vehicular entre periodos de una zona o entre zonas
                   en un periodo, distinguiendo datos medidos de vacíos, y puede
                   obtener el reporte histórico de la consulta. */
        }
    }

    use case def UC04_ConsultarInformacionPublica {
        subject sistema : PlataformaEcoTrafico;
        actor ciudadano : CiudadanoConductor;
        actor vecino : VecinoPeaton;
        objective {
            doc /* El ciudadano o vecino conoce, en términos comprensibles, las
                   condiciones ambientales y de tránsito actuales de una zona y
                   las alertas vigentes, con la hora de actualización y solo con
                   la información que la política declare pública. */
        }
    }

    use case def UC05_GestionarContinuidadSincronizacion {
        subject sistema : PlataformaEcoTrafico;
        actor tecnico : PersonalOperacionMantenimiento;
        actor conectividad : InfraestructuraConectividad;
        objective {
            doc /* El técnico verifica que, ante una pérdida de internet, el SoI
                   conserva al menos las últimas 50 lecturas (unidad por validar),
                   mantiene las alertas locales y sincroniza lo conservado con
                   confirmación al restablecerse la conexión. */
        }
    }

    use case def UC06_RevisarCalidadEstadoInformacion {
        subject sistema : PlataformaEcoTrafico;
        actor administrador : AdministradorSistema;
        actor analista : AnalistaMovilidadAmbiente;
        objective {
            doc /* El administrador identifica registros incompletos, inválidos o
                   atrasados por zona y periodo y puede marcarlos como observados,
                   sin modificar la medición original. */
        }
    }

    use case def UC07_ConsultarIndicadoresGestion {
        subject sistema : PlataformaEcoTrafico;
        actor gerencia : GerenciaMovilidadAmbiente;
        objective {
            doc /* Consultar indicadores agregados para apoyar decisiones
                   de movilidad y gestión ambiental. */
        }
    }

    // B3 – Contexto de Caja Negra. No se descompone el interior del SoI.
    connection def FlujoContexto {
        doc /* Intercambio de información, energía o materia que cruza la frontera del SoI.
               El contenido detallado de cada flujo se documenta en data/03_flujos_contexto_B3.csv. */
        end part origen;
        end part destino;
    }

    // Interacciones externas representadas mediante puertos abstractos de contexto.
    // La dirección y el contenido se documentan de forma complementaria en CSV.
    part contexto {
        part soi : PlataformaEcoTrafico; // El SoI como una sola caja (Caja Negra).
        part entorno : EntornoVialAtmosferico;
        part gerencia : GerenciaMovilidadAmbiente;
        part operador : OperadorCentroControl;
        part analista : AnalistaMovilidadAmbiente;
        part ciudadano : CiudadanoConductor;
        part vecino : VecinoPeaton;
        part tecnico : PersonalOperacionMantenimiento;
        part administrador : AdministradorSistema;
        part conectividad : InfraestructuraConectividad;
        part analiticaFutura : ServicioAnaliticaFutura;
        part autoridad : AutoridadAmbiental;

        // B3 – Flujos que cruzan la frontera (IDs del catálogo data/03_flujos_contexto_B3.csv)
        connection fl01_magnitudesObservadas : FlujoContexto connect entorno to soi;
        connection fl02_alertaContextualizada : FlujoContexto connect soi to operador;
        connection fl03_informacionHistorica : FlujoContexto connect soi to analista;
        connection fl04_consultasOperador : FlujoContexto connect operador to soi;
        connection fl04_consultasAnalista : FlujoContexto connect analista to soi;
        connection fl05_infoPublicaCiudadano : FlujoContexto connect soi to ciudadano;
        connection fl05_infoPublicaVecino : FlujoContexto connect soi to vecino;
        connection fl06_conectividadSincronizacion : FlujoContexto connect conectividad to soi; // bidireccional
        connection fl07_estadoMantenimiento : FlujoContexto connect tecnico to soi; // bidireccional
        connection fl07_calidadAdministracion : FlujoContexto connect administrador to soi; // bidireccional
        connection fl08_datosAnaliticaFutura : FlujoContexto connect soi to analiticaFutura; // fase futura
        connection fl09_registrosAutoridad : FlujoContexto connect soi to autoridad;
        connection fl10_solicitudCiudadano : FlujoContexto connect ciudadano to soi;
        connection fl10_solicitudVecino : FlujoContexto connect vecino to soi;
        connection fl11_informacionGerencia : FlujoContexto connect soi to gerencia;
    }

    // Vista de casos de uso B2 (exportar a evidence/diagrams/)
    view VistaCasosUsoB2 {
        expose PlataformaEcoTrafico;
        expose GerenciaMovilidadAmbiente;
        expose OperadorCentroControl;
        expose AnalistaMovilidadAmbiente;
        expose CiudadanoConductor;
        expose PersonalOperacionMantenimiento;
        expose AdministradorSistema;
        expose InfraestructuraConectividad;
        expose AutoridadAmbiental;
        expose VecinoPeaton;
        expose UC01_ConsultarCondicionesIntegradas;
        expose UC02_GestionarAlertaUmbralAmbiental;
        expose UC03_ConsultarHistoricosTendencias;
        expose UC04_ConsultarInformacionPublica;
        expose UC05_GestionarContinuidadSincronizacion;
        expose UC06_RevisarCalidadEstadoInformacion;
        expose UC07_ConsultarIndicadoresGestion;
    }

    // Vista del contexto B3 (exportar a evidence/diagrams/)
    view VistaContextoB3 {
        expose contexto::*;
    }
}
