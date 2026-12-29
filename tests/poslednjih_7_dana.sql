select
*
from {{ ref('fact_dostave') }}
where datum_key >= getdate() - interval 7 days and delivery_id is NUll