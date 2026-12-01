"use strict";
     
import {TableDefinition, TableContext} from "./types-etoi";
export function viviendas(context:TableContext):TableDefinition {
    var esEditable = context.user.rol==='admin';
    return {
    "name": "viviendas",
    editable: esEditable,    
    "fields": [
        {"name": "operativo", "typeName": "text", "visible": false, "nullable": false},
        {"name": "vivienda", "typeName": "text", "nullable": false},
       
        {"name": "total_vis_sup", "typeName": "bigint", "nullable": true},

        //campos de RE_SUP
        {"name": "rmod", "typeName": "bigint", "nullable": true},

        //campos de personas que agregamos en viviendas provisoriamente para poder guardar
        
        // variables de los casilleros de pcetoi (tabledef_generate de meta-enc)
        {"name": "re_obs",             "typeName": "text",    "nullable": true},
        {"name": "total_vis",          "typeName": "bigint",  "nullable": true},
        {"name": "tel_1",              "typeName": "bigint",  "nullable": true},
        {"name": "tel_3",              "typeName": "bigint",  "nullable": true},
        {"name": "entreav",            "typeName": "bigint",  "nullable": true},
        {"name": "f_realiz_o",         "typeName": "date",    "nullable": true},
        {"name": "v1",                 "typeName": "bigint",  "nullable": true},
        {"name": "total_h",            "typeName": "bigint",  "nullable": true},
        {"name": "razonv",             "typeName": "bigint",  "nullable": true},
        {"name": "razon2_1",           "typeName": "bigint",  "nullable": true},
        {"name": "razon2_2",           "typeName": "bigint",  "nullable": true},
        {"name": "razon2_3",           "typeName": "bigint",  "nullable": true},
        {"name": "razon2_4",           "typeName": "bigint",  "nullable": true},
        {"name": "razon2_5",           "typeName": "bigint",  "nullable": true},
        {"name": "razon2_6",           "typeName": "bigint",  "nullable": true},
        {"name": "razon3",             "typeName": "text",    "nullable": true},
        {"name": "re_sup_obs",         "typeName": "text",    "nullable": true},
        {"name": "tipo_ent",           "typeName": "bigint",  "nullable": true},
        {"name": "confir_tel",         "typeName": "bigint",  "nullable": true},
        {"name": "domicilio",          "typeName": "text",    "nullable": true},
        {"name": "confir_dom",         "typeName": "bigint",  "nullable": true},
        {"name": "sp1",                "typeName": "bigint",  "nullable": true},
        {"name": "sp2_0",              "typeName": "bigint",  "nullable": true},
        {"name": "sp2_1",              "typeName": "bigint",  "nullable": true},
        {"name": "sp2_2",              "typeName": "bigint",  "nullable": true},
        {"name": "sp2_3",              "typeName": "bigint",  "nullable": true},
        {"name": "sp2_4",              "typeName": "bigint",  "nullable": true},
        {"name": "sp2_5",              "typeName": "bigint",  "nullable": true},
        {"name": "sp2_6",              "typeName": "bigint",  "nullable": true},
        {"name": "sp2_6_4",            "typeName": "text",    "nullable": true},
        {"name": "sp2_7",              "typeName": "bigint",  "nullable": true},
        {"name": "sp2_8",              "typeName": "bigint",  "nullable": true},
        {"name": "sp2_9",              "typeName": "bigint",  "nullable": true},
        {"name": "sp3",                "typeName": "bigint",  "nullable": true},
        {"name": "total_h_sup",        "typeName": "bigint",  "nullable": true}
    ],
    "sql": {
        "isReferable": true
    },
    "primaryKey": [
        "operativo",
        "vivienda"
    ],
    "detailTables": [
        {"table": "visitas_sup", "fields": ["operativo", "vivienda"], "abr": "vs"},
    ]
};
}