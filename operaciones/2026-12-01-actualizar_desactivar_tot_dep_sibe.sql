-- Desactiva la calculada tot_dep_sibe (hogares): vale siempre 0 (una sola opción con condición true, sin variables)
-- y varcal no puede ubicar una calculada que no usa ninguna variable, así que la generación falla. Se usó solo para
-- un caso específico. Decisión de Sinfor (1/12/2026). Idempotente.
-- Uso: psql -U postgres -d <base> -f 2026-12-01-actualizar_desactivar_tot_dep_sibe.sql
\set ON_ERROR_STOP on
set search_path = base;
begin;
update variables
   set activa = false
 where operativo = 'pcetoi' and tabla_datos = 'hogares_calculada' and variable = 'tot_dep_sibe'
   and activa is distinct from false
returning tabla_datos, variable, activa;
commit;
