{# 年の列を行にする。値の無い国×指標×年は行にしない。コードは後ろを空白で埋めて配られている #}

select
    trim("Country Code") as country_code,
    trim("Series Code") as indicator_id,
    cast(year as integer) as year,
    cast(value as double) as value
from (
    unpivot (
        select * exclude ("Country Name", "Counterpart-Area Name", "Counterpart-Area Code", "Series Name")
        from {{ ref('raw_debt_values') }}
    )
    on columns(* exclude ("Country Code", "Series Code"))
    into name year value value
)
where value != ''
