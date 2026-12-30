{{
    config(
        materialized='incremental',
        unique_key=['datum_key', 'payment_type'],
        incremental_strategy='merge'
    )
}}

select
datum_key,
payment_type,
count(*) as broj_dostava,
round(sum(CAST(order_value AS DOUBLE)), 2) AS ukupna_vrednost,
round(avg(CAST(order_value AS DOUBLE)), 2) AS prosecna_vrednost
from {{ ref('fact_dostave') }}
{% if is_incremental() %}
where datum_key >= (select max(datum_key - 2) from {{ this }})
{% endif %}
group by datum_key, payment_type