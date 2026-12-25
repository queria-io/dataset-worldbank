-- 1 行が 1 国の 1 指標の 1 年
select indicator_id, country_code, year, count(*) as n
from {{ ref('debt_observations') }}
group by all
having count(*) > 1
