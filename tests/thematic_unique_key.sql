-- 1 行が 1 つの統計集の、1 国の 1 指標の 1 年
select collection, indicator_id, area_code, year, count(*) as n
from {{ ref('thematic_observations') }}
group by all
having count(*) > 1
