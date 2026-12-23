SELECT courier_id AS sluzba_key, naziv, obecano_vreme_min
FROM {{ ref('refined_kurirske_sluzbe') }}