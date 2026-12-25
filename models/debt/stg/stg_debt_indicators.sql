{# 出典が世界銀行の債務統計だけの指標と、世界銀行が CC BY 4.0 と示す指標を残す。IMF・OECD などの値が元の指標は入れない #}

select
    trim("Code") as indicator_id,
    "Indicator Name" as name,
    split_part("Topic", ':', 1) as topic,
    nullif(trim(regexp_replace("Topic", '^[^:]*:?', '')), '') as subtopic,
    "Long definition" as description,
    "Source" as source_name,
    'https://databank.worldbank.org/source/international-debt-statistics' as source_url
from {{ ref('raw_debt_series') }}
where "License Type" = 'CC BY-4.0' or "Source" = 'World Bank, International Debt Statistics.'
