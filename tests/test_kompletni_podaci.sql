with cte as (
select
count(*) - (select sum(broj_dostava) from {{ ref('fact_dnevne_dostave_po_sluzbi') }}) as razilka
from {{ ref('fact_dostave') }}
)
select
*
from cte
where razilka <> 0