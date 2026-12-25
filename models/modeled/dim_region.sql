{% set samo_beograd = true%}

select
region,
count(*) as broj_dostava
from {{ ref('dim_zona') }}
{% if samo_beograd == true%}
where region = 'Beograd'
{%endif%}
group by region