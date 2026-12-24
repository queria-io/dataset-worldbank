-- 1 行が 1 系列の 1 か月
select series_id, month, count(*) as n
from {{ ref('commodity_observations') }}
group by all
having count(*) > 1
