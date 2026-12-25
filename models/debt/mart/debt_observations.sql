select
    v.indicator_id,
    v.country_code,
    v.year,
    v.value,
    i.source_url
from {{ ref('stg_debt_values') }} v
join {{ ref('stg_debt_indicators') }} i using (indicator_id)
order by v.indicator_id, v.country_code, v.year
