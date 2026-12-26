-- 値のある国コードは countries にある
select distinct o.area_code
from {{ ref('debt_observations') }} o
left join {{ ref('countries') }} c using (area_code)
where c.area_code is null
