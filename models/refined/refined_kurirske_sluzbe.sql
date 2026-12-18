-- Zamenite dbt_ime imenom svoje dbt šeme.
{{ config(materialized='table') }}
SELECT courier_id, naziv, obecano_vreme_min 
FROM workspace.dbt_gduric.raw_kurirske_sluzbe