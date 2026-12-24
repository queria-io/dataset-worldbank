{# 系列の一覧 #}

select distinct series_id, name, series_type, unit
from (
    select * from {{ ref('stg_commodity_prices') }}
    union all
    select * from {{ ref('stg_commodity_indices') }}
)
order by series_id
