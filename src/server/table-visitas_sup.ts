"use strict";
                
import {TableDefinition, TableContext} from "./types-etoi";
export function visitas_sup(context:TableContext):TableDefinition {
    var esEditable = context.user.rol==='admin';
    return {
    "name": "visitas_sup",
    editable: esEditable,
    "fields": [
        {"name": "operativo", "typeName": "text", "nullable": false},
        {"name": "vivienda", "typeName": "text", "nullable": false},
        {"name": "visita", "typeName": "bigint", "nullable": false},    
        // variables de los casilleros de pcetoi (tabledef_generate de meta-enc)
        {"name": "fecha1",             "typeName": "date",    "nullable": true},
        {"name": "hora1",              "typeName": "interval", "nullable": true},
        {"name": "obs1",               "typeName": "text",    "nullable": true}
    ],
    "sql": {
        "isReferable": true
    },
    "primaryKey": ["operativo","vivienda","visita" ],
    "detailTables": [],
    "foreignKeys": [
        {
            "references": "viviendas",
            "fields": [
                "operativo",
                "vivienda"
            ]
        }
    ]
};
}