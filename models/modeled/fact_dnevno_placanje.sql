{% set nacin_placanja = ['1', '2', '3']%}

select
datum_key,
{%  for np in nacin_placanja %}
sum(case when payment_type = '{{np}}' then order_value else 0 end) as vrednost_{{np}},
{%endfor%}
count(delivery_id) as broj_dostava
from {{ ref('fact_dostave') }}
group by datum_key
