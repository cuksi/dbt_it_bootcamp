{{config(materialized= 'view')}}
SELECT location_id, region, zone FROM {{ source('raw', 'raw_zone_dostave') }}
UNION ALL
SELECT location_id, region, zone FROM {{ source('raw', 'raw_zone_dostave_dodatak') }}