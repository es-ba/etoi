-- Saca de las tablas de pcetoi lo que vino del modelo de GGS y no sale de los metadatos de ETOI (casilleros migrados
-- de etoi262): 117 columnas de viviendas, hogares, personas, visitas, hogares_sup y visitas_sup, y las tablas personas_sup
-- (ningún formulario de pcetoi la usa) y visitas_pres, visitas_tel y visitas_web (no son unidades de análisis de pcetoi).
-- Ninguna de esas columnas la usan el código de etoi, las calculadas, las consistencias ni las expresiones de los casilleros.
-- Acompaña los cambios en src/server/table-*.ts y app-etoi.ts. Idempotente.
-- Uso: psql -U postgres -d <base> -f 2026-12-01-actualizar_quitar_campos_ggs_pcetoi.sql
\set ON_ERROR_STOP on
-- dueño de las tablas en la instalación estándar; si el rol no existe se sigue con el usuario actual
do $$ begin if exists (select 1 from pg_roles where rolname = 'pcetoi_owner') then execute 'set role pcetoi_owner'; end if; end $$;
set search_path = base;
begin;

-- tablas que se van: primero su metadata (relaciones, variables, tabla_datos, unidad de análisis) y después las tablas
delete from rel_vars where operativo = 'pcetoi'
   and (tabla_datos in ('personas_sup', 'personas_sup_calculada', 'visitas_pres', 'visitas_tel', 'visitas_web')
     or tiene in ('personas_sup', 'personas_sup_calculada', 'visitas_pres', 'visitas_tel', 'visitas_web'));
delete from relaciones where operativo = 'pcetoi'
   and (tabla_datos in ('personas_sup', 'personas_sup_calculada', 'visitas_pres', 'visitas_tel', 'visitas_web')
     or tiene in ('personas_sup', 'personas_sup_calculada', 'visitas_pres', 'visitas_tel', 'visitas_web'));
delete from variables where operativo = 'pcetoi'
   and tabla_datos in ('personas_sup', 'personas_sup_calculada', 'visitas_pres', 'visitas_tel', 'visitas_web');
delete from tabla_datos where operativo = 'pcetoi'
   and tabla_datos in ('personas_sup', 'personas_sup_calculada', 'visitas_pres', 'visitas_tel', 'visitas_web');
delete from unidad_analisis where operativo = 'pcetoi' and unidad_analisis = 'personas_sup';
drop table if exists pcetoi_personas_sup_calculada;
drop table if exists personas_sup;
drop table if exists visitas_pres;
drop table if exists visitas_tel;
drop table if exists visitas_web;

-- columnas que se van: sus variables y las columnas

-- viviendas: 62
delete from variables where operativo = 'pcetoi' and tabla_datos = 'viviendas'
   and variable in ('vdominio', 'obs_re', 'total_vis_web', 'total_vis_tel', 'total_vis_pres', 'fijo', 'total_i1', 'razon_web', 'razon_tel', 'razon_707', 'razon_808', 'razon_909', 'razon_pres', 'razon_1', 'razon_2', 'razon_3', 'razon_4', 'razon_5', 'razon_6', 'razon_7', 'razon_8', 'razon_9', 'rea_web', 'tel1', 'tel2', 'tel3', 'tel4', 'rea_tel', 'rea_pres', 'tel5', 'etoi4_esp', 'razon_999', 'razon_97', 'razon_98', 'razon_99', 'consistido', 'tel3_sup', 'tel2_sup', 'tel1_sup', 'rea_sup', 'razon_sup', 'razon_9_sup', 'razon_8_sup', 'razon_7_sup', 'razon_6_sup', 'razon_5_sup', 'razon_4_sup', 'razon_3_sup', 'razon_2_sup', 'razon_1_sup', 'obs_re_sup', 'nombre_sup', 'etoi4_esp_sup', 'entrevista_sup', 'coincide_sup', 'msnombrei', 'msedadi', 'fin_1', 'fin_2', 'fin_3', 'escif', 'obs_faltantes');
alter table "viviendas"
  drop column if exists "vdominio",
  drop column if exists "obs_re",
  drop column if exists "total_vis_web",
  drop column if exists "total_vis_tel",
  drop column if exists "total_vis_pres",
  drop column if exists "fijo",
  drop column if exists "total_i1",
  drop column if exists "razon_web",
  drop column if exists "razon_tel",
  drop column if exists "razon_707",
  drop column if exists "razon_808",
  drop column if exists "razon_909",
  drop column if exists "razon_pres",
  drop column if exists "razon_1",
  drop column if exists "razon_2",
  drop column if exists "razon_3",
  drop column if exists "razon_4",
  drop column if exists "razon_5",
  drop column if exists "razon_6",
  drop column if exists "razon_7",
  drop column if exists "razon_8",
  drop column if exists "razon_9",
  drop column if exists "rea_web",
  drop column if exists "tel1",
  drop column if exists "tel2",
  drop column if exists "tel3",
  drop column if exists "tel4",
  drop column if exists "rea_tel",
  drop column if exists "rea_pres",
  drop column if exists "tel5",
  drop column if exists "etoi4_esp",
  drop column if exists "razon_999",
  drop column if exists "razon_97",
  drop column if exists "razon_98",
  drop column if exists "razon_99",
  drop column if exists "consistido",
  drop column if exists "tel3_sup",
  drop column if exists "tel2_sup",
  drop column if exists "tel1_sup",
  drop column if exists "rea_sup",
  drop column if exists "razon_sup",
  drop column if exists "razon_9_sup",
  drop column if exists "razon_8_sup",
  drop column if exists "razon_7_sup",
  drop column if exists "razon_6_sup",
  drop column if exists "razon_5_sup",
  drop column if exists "razon_4_sup",
  drop column if exists "razon_3_sup",
  drop column if exists "razon_2_sup",
  drop column if exists "razon_1_sup",
  drop column if exists "obs_re_sup",
  drop column if exists "nombre_sup",
  drop column if exists "etoi4_esp_sup",
  drop column if exists "entrevista_sup",
  drop column if exists "coincide_sup",
  drop column if exists "msnombrei",
  drop column if exists "msedadi",
  drop column if exists "fin_1",
  drop column if exists "fin_2",
  drop column if exists "fin_3",
  drop column if exists "escif",
  drop column if exists "obs_faltantes";

-- hogares: 9
delete from variables where operativo = 'pcetoi' and tabla_datos = 'hogares'
   and variable in ('observaciones', 'gg1', 'f_realiz_o', 'fijo', 'sorteo', 'tp', 'cr_num_miembro', 'msnombre', 'cr_num_miembro_ing');
alter table "hogares"
  drop column if exists "observaciones",
  drop column if exists "gg1",
  drop column if exists "f_realiz_o",
  drop column if exists "fijo",
  drop column if exists "sorteo",
  drop column if exists "tp",
  drop column if exists "cr_num_miembro",
  drop column if exists "msnombre",
  drop column if exists "cr_num_miembro_ing";

-- personas: 16
delete from variables where operativo = 'pcetoi' and tabla_datos = 'personas'
   and variable in ('lp', 'l0', 'p6a', 'p6b', 'p722', 'p825', 'entreaind', 'movili', 'correoi', 'fecha_cita', 'hora_cita', 'resulcita', 'reams', 'telms', 'correoms', 'nacms');
alter table "personas"
  drop column if exists "lp",
  drop column if exists "l0",
  drop column if exists "p6a",
  drop column if exists "p6b",
  drop column if exists "p722",
  drop column if exists "p825",
  drop column if exists "entreaind",
  drop column if exists "movili",
  drop column if exists "correoi",
  drop column if exists "fecha_cita",
  drop column if exists "hora_cita",
  drop column if exists "resulcita",
  drop column if exists "reams",
  drop column if exists "telms",
  drop column if exists "correoms",
  drop column if exists "nacms";

-- visitas: 1
delete from variables where operativo = 'pcetoi' and tabla_datos = 'visitas'
   and variable in ('anoenc');
alter table "visitas"
  drop column if exists "anoenc";

-- hogares_sup: 22
delete from variables where operativo = 'pcetoi' and tabla_datos = 'hogares_sup'
   and variable in ('obs_hogar_sup', 'resp_comp_sup', 'resp_comp_ed_sup', 'resp_indi_sup', 'resp_indi_ed_sup', 'spr1_sup', 'entrea_sup', 'sp5_sup', 'spr2_sup', 'fecha_realiz_sup', 'nombres_componentes_sup', 'total_m_sup', 'sorteo_sup', 'total_rango_sup', 'nro_miembro_sel_sup', 'nombre_miembro_sel_sup', 'nro_mie_sel_ing_sup', 'spr3_sup', 'razon1_sup', 'razon_7_1h_sup', 'razon_8_1_sup', 'razon_9_1h_sup');
alter table "hogares_sup"
  drop column if exists "obs_hogar_sup",
  drop column if exists "resp_comp_sup",
  drop column if exists "resp_comp_ed_sup",
  drop column if exists "resp_indi_sup",
  drop column if exists "resp_indi_ed_sup",
  drop column if exists "spr1_sup",
  drop column if exists "entrea_sup",
  drop column if exists "sp5_sup",
  drop column if exists "spr2_sup",
  drop column if exists "fecha_realiz_sup",
  drop column if exists "nombres_componentes_sup",
  drop column if exists "total_m_sup",
  drop column if exists "sorteo_sup",
  drop column if exists "total_rango_sup",
  drop column if exists "nro_miembro_sel_sup",
  drop column if exists "nombre_miembro_sel_sup",
  drop column if exists "nro_mie_sel_ing_sup",
  drop column if exists "spr3_sup",
  drop column if exists "razon1_sup",
  drop column if exists "razon_7_1h_sup",
  drop column if exists "razon_8_1_sup",
  drop column if exists "razon_9_1h_sup";

-- visitas_sup: 7
delete from variables where operativo = 'pcetoi' and tabla_datos = 'visitas_sup'
   and variable in ('anoenc_sup', 'rol_sup', 'per_sup', 'usu_sup', 'fecha_sup', 'hora_sup', 'anotacion_sup');
alter table "visitas_sup"
  drop column if exists "anoenc_sup",
  drop column if exists "rol_sup",
  drop column if exists "per_sup",
  drop column if exists "usu_sup",
  drop column if exists "fecha_sup",
  drop column if exists "hora_sup",
  drop column if exists "anotacion_sup";

-- variables internas que quedaron sin columna (sql2tabla_datos agrega lo que falta pero no borra): las de Blaise que sacó
-- 2026-11-17-actualizar_quitar_campos_blaise.sql (id_blaise, id_blaise_parseado, observaciones_blaise, lote, etc.)
delete from variables v
 where v.operativo = 'pcetoi' and v.clase <> 'calculada' and v.tabla_datos not like '%\_calculada'
   and exists (select 1 from information_schema.tables t where t.table_schema = 'base' and t.table_name = v.tabla_datos)
   and not exists (select 1 from information_schema.columns col
                    where col.table_schema = 'base' and col.table_name = v.tabla_datos and col.column_name = v.variable);

commit;
