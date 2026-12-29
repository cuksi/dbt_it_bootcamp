{% macro saberi_2_broja(a, b) %}
    {{a+b}}
{% endmacro %}


{% macro saberi_listu(lista) -%}
    {%- set ns = namespace(total=0) -%}
    {%- for i in lista -%}
        {%- set ns.total = ns.total + i -%}
    {%- endfor -%}
    {{ ns.total }}
{%- endmacro %}


{% macro proba_zbir_lista(lista) %}

{{lista | sum}}
    
{% endmacro %}