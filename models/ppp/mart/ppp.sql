{# 国×年。1 行に 2 つの換算係数を横に並べる #}

select
    country_code,
    year,
    max(value) filter (where indicator_id = 'PA.NUS.PPP') as ppp_gdp,
    max(value) filter (where indicator_id = 'PA.NUS.PRVT.PP') as ppp_private_consumption,
    'https://data.worldbank.org/indicator/PA.NUS.PPP?locations=' || substr(country_code, 1, 3) as source_url
from {{ ref('stg_values') }}
group by country_code, year
order by country_code, year
