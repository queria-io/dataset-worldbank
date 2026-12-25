-- 値のある国コードは countries にある
select distinct o.country_code
from {{ ref('debt_observations') }} o
left join {{ ref('countries') }} c using (country_code)
where c.country_code is null
