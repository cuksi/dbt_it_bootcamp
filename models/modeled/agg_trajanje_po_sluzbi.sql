{% set duzina = [30, 60, 90]%}
{% set samo_kasne = false %}

select
dks.naziv as naziv
{% for d in duzina%}
,sum(case when fd.trajanje_min > {{d}} then 1 else 0 end) as duze_od_{{d}}_min
{%endfor%}
from {{ ref('fact_dostave') }} as fd
left join {{ ref('dim_kurirska_sluzba') }} dks on fd.sluzba_key = dks.sluzba_key
{% if samo_kasne == true%}
where fd.kasni = 1
{%endif%}
group by naziv