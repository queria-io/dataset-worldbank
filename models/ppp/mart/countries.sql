select * from {{ ref('stg_countries') }} order by country_code
