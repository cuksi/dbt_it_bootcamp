{%set srdjan_godine = 35%}

{% if srdjan_godine > 25 %}
srdjan ima vise od 25 godina
{% else %}
srdjan ima manje od 25 godina
{% endif %}

{% set godine = ['10', '20', '30']%}

{% for x in godine %}
{{x}}
{%endfor%}

