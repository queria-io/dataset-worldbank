{# 系列×月。価格と価格指数を 1 つの表にする #}

select
    series_id,
    month,
    value,
    'https://www.worldbank.org/en/research/commodity-markets' as source_url
from (
    select * from {{ ref('stg_commodity_prices') }}
    union all
    select * from {{ ref('stg_commodity_indices') }}
)
order by series_id, month
