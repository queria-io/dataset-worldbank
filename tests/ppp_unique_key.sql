-- 1 行が 1 国の 1 年
select country_code, year, count(*) as n
from {{ ref('ppp') }}
group by all
having count(*) > 1
