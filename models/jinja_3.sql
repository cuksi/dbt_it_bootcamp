{# sum(CASE WHEN f.payment_type = '1' THEN 1 ELSE 0 END) AS placanje_1,
    sum(CASE WHEN f.payment_type = '2' THEN 1 ELSE 0 END) AS placanje_2,
    sum(CASE WHEN f.payment_type = '3' THEN 1 ELSE 0 END) AS placanje_3,
    sum(CASE WHEN f.trajanje_min > 60 THEN 1 ELSE 0 END) AS duze_od_60_min,
    #}

    {% set payment_types = ['1', '2', '3', '4', '5']%}

    select
    {% for type in payment_types%}
    sum(CASE WHEN f.payment_type = '{{type}}' THEN 1 ELSE 0 END) AS placanje_{{type}},
    {% endfor %}
    sum(CASE WHEN f.trajanje_min > 60 THEN 1 ELSE 0 END) AS duze_od_60_min
    from TABELA