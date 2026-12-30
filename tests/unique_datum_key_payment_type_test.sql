select
    datum_key,
    payment_type,
    count(*) as broj
from {{ ref('fact_dnevni_pregled_po_nacinu_placanja') }}
group by datum_key, payment_type
having count(*) > 1