{# 国×年。1 行に 2 つの換算係数を横に並べる #}

select
    v.area_code,
    c.iso3_code,
    v.area_code as country_code,
    v.year,
    max(value) filter (where indicator_id = 'PA.NUS.PPP') as ppp_gdp,
    max(value) filter (where indicator_id = 'PA.NUS.PRVT.PP') as ppp_private_consumption,
    'https://data.worldbank.org/indicator/PA.NUS.PPP?locations=' || substr(v.area_code, 1, 3) as source_url
from {{ ref('stg_values') }} v
left join {{ ref('stg_countries') }} c using (area_code)
group by all
order by v.area_code, v.year
