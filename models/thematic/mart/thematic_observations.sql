{# 世界開発指標にある指標は除く #}

select
    v.collection,
    v.indicator_id,
    v.area_code,
    c.iso3_code,
    v.area_code as country_code,
    v.year,
    v.value,
    i.source_url
from {{ ref('stg_thematic_values') }} v
join {{ ref('stg_thematic_indicators') }} i using (collection, indicator_id)
left join {{ ref('stg_countries') }} c using (area_code)
where v.indicator_id not in (select indicator_id from {{ ref('stg_wdi_indicators') }})
order by v.collection, v.indicator_id, v.area_code, v.year
