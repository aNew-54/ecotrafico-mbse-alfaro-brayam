package EcoTrafico_IoT_Arquitectura {
    doc /* Modelo Estructural Completo de los 7 Subsistemas - Caso Guiado EcoTrafico-IoT */
    private import ScalarValues::*;

    // =========================================================================
    // 1. DOMINIO DE DATOS E ITEMS (Flujos de informacion y senales)
    // =========================================================================
    item def DatoClima {
        attribute temperaturaCelsius : Real;
        attribute humedadPorcentaje : Real;
    }

    item def DatoAire {
        attribute indiceICA : Real;
        attribute concentracionCO2ppm : Real;
    }

    item def DatoTrafico {
        attribute flujoVehicularMin : Integer;
    }

    item def TramaTelemetriaJSON {
        attribute idNodo : String;
        attribute timestampISO : String;
        attribute payloadJSON : String;
        attribute estadoOperativo : String;
    }

    item def ComandoAlerta {
        attribute activarBalizaLED : Boolean;
        attribute activarBuzzer : Boolean;
        attribute mensajePantalla : String;
    }

    item def PrediccionRiesgoIA {
        attribute horizonteMinutos : Integer;
        attribute riesgoContaminacionAlto : Boolean;
        attribute recomendacionDesvio : String;
    }

    // =========================================================================
    // 2. DEFINICION DE PUERTOS (Contratos de interfaz entre subsistemas)
    // =========================================================================
    port def PuertoClima { out item clima : DatoClima; }
    port def PuertoAire { out item aire : DatoAire; }
    port def PuertoTrafico { out item trafico : DatoTrafico; }
    port def PuertoRedJSON { out item trama : TramaTelemetriaJSON; }
    port def PuertoAlertaLocal { out item alerta : ComandoAlerta; }
    port def PuertoDatosHistoricosIA { out item dataset : TramaTelemetriaJSON; }
    port def PuertoPrediccionIA { out item prediccion : PrediccionRiesgoIA; }
    // [Reto Energia] Puerto de alimentacion DC: contrato de interfaz por el que
    // el subsistema de energia entrega voltaje continuo a otros subsistemas
    port def PuertoAlimentacionDC { out attribute voltajeDC : Real; }

    // =========================================================================
    // 3. SENSORES CON ESPECIALIZACION (:>) Y REDEFINICION (:>>)
    // =========================================================================
    part def SensorBase {
        attribute fabricante : String;
        attribute consumoWatts : Real;
        attribute periodoMuestreoSeg : Real = 5.0;
    }

    part def SensorDHT22 :> SensorBase {
        attribute :>> fabricante = "Aosong";
        attribute :>> consumoWatts = 0.015;
        port salidaClima : PuertoClima;
    }

    part def SensorCalidadAireICA :> SensorBase {
        attribute :>> consumoWatts = 0.25;
        port salidaICA : PuertoAire;
    }

    part def SensorGasesCO2 :> SensorBase {
        attribute :>> fabricante = "Winsen";
        attribute :>> consumoWatts = 0.45;
        port salidaCO2 : PuertoAire;
    }

    part def SensorFlujoVehicular :> SensorBase {
        attribute :>> consumoWatts = 0.08;
        port salidaTrafico : PuertoTrafico;
    }

    // =========================================================================
    // 4. DEFINICION OFICIAL DE LOS 7 SUBSISTEMAS
    // =========================================================================

    // Subsistema 1: Adquisicion de Datos
    part def SubsistemaAdquisicionDatos {
        part dht22 : SensorDHT22;
        part sensorICA : SensorCalidadAireICA;
        part sensorCO2 : SensorGasesCO2;
        part sensorAutos : SensorFlujoVehicular;

        port outClima : PuertoClima;
        port outICA : PuertoAire;
        port outCO2 : PuertoAire;
        port outTrafico : PuertoTrafico;

        connect dht22.salidaClima to outClima;
        connect sensorICA.salidaICA to outICA;
        connect sensorCO2.salidaCO2 to outCO2;
        connect sensorAutos.salidaTrafico to outTrafico;
    }

    // Subsistema 2: Procesamiento Local (Edge)
    part def SubsistemaProcesamientoLocal {
        attribute microcontrolador : String = "ESP32-DevKit-V1";
        attribute capacidadBufferOffline : Integer = 50;

        port inClima : ~PuertoClima;
        port inICA : ~PuertoAire;
        port inCO2 : ~PuertoAire;
        port inTrafico : ~PuertoTrafico;
        port outTelemetria : PuertoRedJSON;
        port outAlertaLocal : PuertoAlertaLocal;
        port outDisplayLocal : PuertoRedJSON;
        // [Reto Energia] Puerto conjugado (~): el ESP32 recibe aqui la energia DC
        // que le entrega el subsistema de energia solar
        port inAlimentacion : ~PuertoAlimentacionDC;
    }

    // Subsistema 3: Comunicacion (Borde - Nube)
    part def SubsistemaComunicacion {
        attribute protocolo : String = "MQTT / HTTP REST";

        port inNodo : ~PuertoRedJSON;
        port outCloud : PuertoRedJSON;
    }

    // Subsistema 4: Almacenamiento (Nube - Preparado para IA)
    part def SubsistemaAlmacenamiento {
        attribute motorBaseDatos : String = "PostgreSQL / MongoDB";
        attribute formatoTemporal : String = "ISO-8601";

        port inDatos : ~PuertoRedJSON;
        port outVisualizacion : PuertoRedJSON;
        port outExportacionIA : PuertoDatosHistoricosIA;
    }

    // Subsistema 5: Visualizacion (Local + Central)
    part def SubsistemaVisualizacion {
        port inDatosLocalesLCD : ~PuertoRedJSON;
        port inDatosCentralesWeb : ~PuertoRedJSON;
        port inPrediccionesIA : ~PuertoPrediccionIA;
    }

    // Subsistema 6: Alertas (Fisica Local + Digital Remota)
    part def SubsistemaAlertas {
        attribute latenciaMaximaMs : Real = 500.0;

        port inAlertaFisica : ~PuertoAlertaLocal;
        port inAlertaPredictivaIA : ~PuertoPrediccionIA;
    }

    // Subsistema 7: Analitica Predictiva e IA (Modulo Extensible Fase 2)
    part def SubsistemaAnaliticaIA {
        attribute horizontePrediccionMin : Integer = 30;

        port inHistorico : ~PuertoDatosHistoricosIA;
        port outPrediccionVis : PuertoPrediccionIA;
        port outPrediccionAlerta : PuertoPrediccionIA;
    }

    // [Reto Energia] Subsistema de Energia Solar: alimenta el nodo de borde de forma
    // autonoma con una bateria de 5000 mAh que se recarga con un panel solar de 6 W
    part def SubsistemaEnergiaSolar {
        attribute capacidadBateriaMah : Real = 5000.0;
        attribute potenciaPanelWatts : Real = 6.0;

        port outAlimentacion : PuertoAlimentacionDC;
    }

    // =========================================================================
    // 5. ENSAMBLAJE INTEGRAL DE LA PLATAFORMA ECOTRAFICO-IOT
    // =========================================================================
    part def PlataformaEcoTraficoIoT {
        part s1_adquisicion : SubsistemaAdquisicionDatos;
        part s2_procesamiento : SubsistemaProcesamientoLocal;
        part s3_comunicacion : SubsistemaComunicacion;
        part s4_almacenamiento : SubsistemaAlmacenamiento;
        part s5_visualizacion : SubsistemaVisualizacion;
        part s6_alertas : SubsistemaAlertas;
        // Multiplicidad [0..1]: Componente opcional/extensible para Fase 2
        part s7_inteligenciaArtificial : SubsistemaAnaliticaIA [0..1];
        // [Reto Energia] Instancia (uso) del subsistema de energia dentro de la plataforma
        part energiaSolar : SubsistemaEnergiaSolar;

        // Conexiones estructurales entre los 7 subsistemas
        connect s1_adquisicion.outClima to s2_procesamiento.inClima;
        connect s1_adquisicion.outICA to s2_procesamiento.inICA;
        connect s1_adquisicion.outCO2 to s2_procesamiento.inCO2;
        connect s1_adquisicion.outTrafico to s2_procesamiento.inTrafico;
        connect s2_procesamiento.outTelemetria to s3_comunicacion.inNodo;
        connect s2_procesamiento.outAlertaLocal to s6_alertas.inAlertaFisica;
        connect s2_procesamiento.outDisplayLocal to s5_visualizacion.inDatosLocalesLCD;
        connect s3_comunicacion.outCloud to s4_almacenamiento.inDatos;
        connect s4_almacenamiento.outVisualizacion to s5_visualizacion.inDatosCentralesWeb;

        // Acoplamiento evolutivo hacia el Subsistema 7 (IA)
        connect s4_almacenamiento.outExportacionIA to s7_inteligenciaArtificial.inHistorico;
        connect s7_inteligenciaArtificial.outPrediccionVis to s5_visualizacion.inPrediccionesIA;
        connect s7_inteligenciaArtificial.outPrediccionAlerta to s6_alertas.inAlertaPredictivaIA;

        // [Reto Energia] Conexion por puertos: la energia solar alimenta al procesamiento local (ESP32)
        connect energiaSolar.outAlimentacion to s2_procesamiento.inAlimentacion;
    }

    // =========================================================================
    // 6. VISTAS PARCIALES PARA DIAGRAMAS EN SYSIDE
    // =========================================================================
    private import Views::*;

    // Vista 1: Solo la jerarquia de Sensores y su herencia (:>)
    view Vista_1_JerarquiaSensores {
        expose SensorBase;
        expose SensorDHT22;
        expose SensorCalidadAireICA;
        expose SensorGasesCO2;
        expose SensorFlujoVehicular;
    }

    // Vista 2: Solo la arquitectura interna del Subsistema 1 (Adquisicion y cables internos)
    view Vista_2_SubsistemaAdquisicion {
        expose SubsistemaAdquisicionDatos::**;
    }

    // Vista 3: Solo los datos (Items) y los Puertos de comunicacion
    view Vista_3_DatosYPuertos {
        expose DatoClima;
        expose DatoAire;
        expose DatoTrafico;
        expose TramaTelemetriaJSON;
        expose ComandoAlerta;
        expose PrediccionRiesgoIA;
        expose PuertoClima;
        expose PuertoAire;
        expose PuertoTrafico;
        expose PuertoRedJSON;
        expose PuertoAlertaLocal;
        expose PuertoDatosHistoricosIA;
        expose PuertoPrediccionIA;
    }

    // Vista 4: Solo el ensamblaje completo de los 7 subsistemas y sus conexiones
    view Vista_4_EnsamblajePlataforma {
        expose PlataformaEcoTraficoIoT::**;
    }

    // Muestra solo los 7 bloques que conforman el sistema (sin sensores internos ni conexiones)
    view Vista_Solo_7_Subsistemas_Bloques {
        expose SubsistemaAdquisicionDatos;
        expose SubsistemaProcesamientoLocal;
        expose SubsistemaComunicacion;
        expose SubsistemaAlmacenamiento;
        expose SubsistemaVisualizacion;
        expose SubsistemaAlertas;
        expose SubsistemaAnaliticaIA;
    }

    // Muestra solo los 7 subsistemas ensamblados y sus conexiones (oculta los sensores internos)
    view Vista_Solo_7_Subsistemas_Conectados {
        expose PlataformaEcoTraficoIoT::*;
    }
}


