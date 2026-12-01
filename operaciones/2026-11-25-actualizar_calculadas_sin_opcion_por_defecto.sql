-- En SIEH 1 una calculada de opciones que no cumplía ninguna opción daba null. En SIEH 2 varcal falla con
-- incomplete_else_error si no tiene valor por defecto (variables.expresion). Para reproducir SIEH 1 en las calculadas
-- migradas, pone expresion = 'null' (queda ELSE null) en las que tienen opciones, no tienen valor por defecto y no
-- tienen una opción que siempre se cumple (condición true). Decisión de Sinfor (1/12/2026): que las calculadas funcionen
-- como en SIEH 1. Lista las variables que cambia. Idempotente.
-- Uso: psql -U postgres -d <base> -f 2026-11-25-actualizar_calculadas_sin_opcion_por_defecto.sql
\set ON_ERROR_STOP on
set search_path = base;
begin;
update variables v
   set expresion = 'null'
 where v.operativo = 'pcetoi' and v.clase = 'calculada'
   and nullif(trim(v.expresion), '') is null
   and exists (select 1 from variables_opciones o
                where o.operativo = v.operativo and o.tabla_datos = v.tabla_datos and o.variable = v.variable)
   and not exists (select 1 from variables_opciones o
                    where o.operativo = v.operativo and o.tabla_datos = v.tabla_datos and o.variable = v.variable
                      and trim(o.expresion_condicion) ~* '^\(?\s*true\s*\)?$')
returning v.tabla_datos, v.variable, v.activa;
commit;
