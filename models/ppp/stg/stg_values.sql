select
    countryiso3code as country_code,
    cast(date as integer) as year,
    indicator.id as indicator_id,
    cast(value as double) as value
from {{ ref('raw_values') }}
where value is not null and countryiso3code != ''
