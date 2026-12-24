{# 世界銀行が CC BY 4.0 で配る指標だけを残す。ほかの機関の条件が付く指標（SIPRI の軍事費など）は入れない #}

select
    "Series Code" as indicator_id,
    "Indicator Name" as name,
    split_part("Topic", ':', 1) as topic,
    nullif(trim(split_part("Topic", ':', 2)), '') as subtopic,
    "Unit of measure" as unit,
    "Long definition" as description,
    "Limitations and exceptions" as limitations,
    "Aggregation method" as aggregation_method,
    "Source" as source_name,
    'https://data.worldbank.org/indicator/' || "Series Code" as source_url
from {{ ref('raw_wdi_series') }}
where "License Type" = 'CC BY-4.0'
