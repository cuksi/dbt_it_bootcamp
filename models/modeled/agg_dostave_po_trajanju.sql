select
{{ kategorija_trajanja('trajanje_min') }} as kategorija_trajanja,
count(*) as broj_dostava,
round(sum(CAST(order_value AS DOUBLE)), 2) AS ukupna_vrednost,
round(avg(CAST(order_value AS DOUBLE)), 2) AS prosecna_vrednost
from {{ ref('fact_dostave') }}
where order_value > {{var('minimalna_vrednost')}}
group by 1