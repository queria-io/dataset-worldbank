{# 世界銀行が CC BY 4.0 で配る指標だけを残す #}

select
    split_part(filename, '/', -2) as collection,
    "Series Code" as indicator_id,
    "Indicator Name" as name,
    "Topic" as topic,
    "Unit of measure" as unit,
    "Long definition" as description,
    "Limitations and exceptions" as limitations,
    "Aggregation method" as aggregation_method,
    "Source" as source_name,
    'https://databank.worldbank.org/source/' || case split_part(filename, '/', -2)
        when 'gender' then 'gender-statistics'
        when 'health' then 'health-nutrition-and-population-statistics'
        when 'public_sector' then 'worldwide-bureaucracy-indicators-(wwbi)'
        when 'governance' then 'worldwide-governance-indicators'
    end as source_url
from {{ ref('raw_thematic_series') }}
where "License Type" = 'CC BY-4.0'
