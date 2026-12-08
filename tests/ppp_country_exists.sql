-- 値のある国コードは countries にある
select p.country_code
from {{ ref('ppp') }} p
left join {{ ref('countries') }} c using (country_code)
where c.country_code is null
