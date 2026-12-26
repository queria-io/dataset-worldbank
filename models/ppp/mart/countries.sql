select * from {{ ref('stg_countries') }} order by area_code
