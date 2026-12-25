
{%set prag = 60%} -- postavljena varijabla

{{prag}}
with a as (
    select count(*)
    from {{ ref('my_second_dbt_model') }}
    where iznos > {{prag * 2}}
),

b as (
    select
    count(*)
    from {{ ref('my_first_dbt_model') }}
    where iznos > {{prag}}
)

select
*
from a full outer join b
