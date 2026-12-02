"use strict";

import { AppBackend, emergeAppMetaEnc, emergeAppOperativos, emergeAppRelEnc } from "meta-enc";
import {OperativoGenerator, emergeAppVarCal, emergeAppDatosExt, emergeAppConsistencias, emergeAppProcesamiento, emergeAppDmEncu, pgWhiteList, compilerOptions} from 'dmencu';
import { emergeAppetoi } from "./app-etoi";

OperativoGenerator.mainTD = 'viviendas';
OperativoGenerator.mainTDPK = 'vivienda'; // TODO: hacer esto dinámico en paquete consistencias
pgWhiteList.push('blanco','es_fecha','completar_fecha','valida_mesanio_edad');
// como en SIEH 1, un dato vacío queda null en las calculadas y las consistencias (varcal por defecto lo toma como 0 con null2zero)
compilerOptions.varWrapper = null;
var Appetoi = emergeAppetoi(
    emergeAppDmEncu(
        emergeAppProcesamiento(
            emergeAppConsistencias(
                emergeAppDatosExt(
                    emergeAppMetaEnc(
                        emergeAppRelEnc(
                            emergeAppVarCal(
                                emergeAppOperativos(AppBackend)
                            )
                        )
                    )
                )
            )
        )
    )
);

new Appetoi().start();

