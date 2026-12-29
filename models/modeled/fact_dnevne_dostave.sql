
SELECT to_date(pickup_datetime) AS datum_key,
       pickup_location_id AS pickup_zona_key,
       count(*) AS broj_dostava,
       round(sum(CAST(order_value AS DOUBLE)), 2) AS ukupna_vrednost,
       round(sum(delivery_fee), 2) AS ukupna_naknada
FROM {{ ref('refined_dostave') }}
GROUP BY to_date(pickup_datetime), pickup_location_id