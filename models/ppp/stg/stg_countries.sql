select
    id as area_code,
    case when region.value <> 'Aggregates' then id end as iso3_code,
    id as country_code,
    iso2Code as iso2_code,
    name,
    nullif(trim(region.value), '') as region,
    nullif(trim(incomeLevel.value), '') as income_level,
    region.value = 'Aggregates' as is_aggregate,
    nullif(capitalCity, '') as capital_city
from {{ ref('raw_countries') }}
