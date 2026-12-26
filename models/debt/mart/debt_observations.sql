select
    v.indicator_id,
    v.area_code,
    c.iso3_code,
    v.area_code as country_code,
    v.year,
    v.value,
    i.source_url
from {{ ref('stg_debt_values') }} v
join {{ ref('stg_debt_indicators') }} i using (indicator_id)
left join {{ ref('stg_countries') }} c using (area_code)
order by v.indicator_id, v.area_code, v.year
