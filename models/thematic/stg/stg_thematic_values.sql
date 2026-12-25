{# 年の列を行にする。値の無い国×指標×年は行にしない #}

select
    split_part(filename, '/', -2) as collection,
    "Country Code" as country_code,
    "Indicator Code" as indicator_id,
    cast(year as integer) as year,
    cast(value as double) as value
from (
    unpivot (
        select * exclude ("Country Name", "Indicator Name")
        from {{ ref('raw_thematic_values') }}
    )
    on columns(* exclude (filename, "Country Code", "Indicator Code"))
    into name year value value
)
where value != ''
