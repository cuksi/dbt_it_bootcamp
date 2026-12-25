{{
    config(
        materialized='incremental',
        file_format = "delta",
        incremental_strategy='delete+insert',
        unique_key= ['datum_key', 'sluzba_key'],
        incremental_predicates="datum_key >= '2024-01-01'", 
        on_schema_change='append_new_columns'
    )
}}
select
datum_key,
sluzba_key,
count(delivery_id) as broj_dostava,
sum(kasni) as broj_kasnih,
sum(delivery_fee) as ukupna_vrednost,
round(avg(trajanje_min) / 60, 1) as prosek_trajanja_h,
sum(delivery_distance) as ukupno_km_dostave
from {{ ref('fact_dostave') }}
{% if is_incremental() %}
    -- this filter will only be applied on an incremental run
    where datum_key >= (select max(datum_key - 2) from {{ this }}) 
{% endif %}
group by datum_key, sluzba_key