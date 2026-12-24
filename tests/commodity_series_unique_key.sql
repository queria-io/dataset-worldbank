-- 1 行が 1 系列。名前がある
select series_id, count(*) as n
from {{ ref('commodity_series') }}
group by all
having count(*) > 1 or bool_or(name is null)
