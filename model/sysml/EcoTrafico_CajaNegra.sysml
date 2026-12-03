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
    connection def FlujoContexto;

    // Interacciones externas representadas mediante puertos abstractos de contexto.
    // La dirección y el contenido se documentan de forma complementaria en CSV.
    part contexto {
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
    }
}
