-- 値のある国コードは countries にある
select p.area_code
from {{ ref('ppp') }} p
left join {{ ref('countries') }} c using (area_code)
where c.area_code is null
