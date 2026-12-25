{# 世界開発指標にある指標は除く #}

select *
from {{ ref('stg_thematic_indicators') }}
where indicator_id not in (select indicator_id from {{ ref('stg_wdi_indicators') }})
order by collection, indicator_id
