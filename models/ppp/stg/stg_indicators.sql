select
    id as indicator_id,
    name,
    sourceNote as description,
    source.value as source_name,
    'https://data.worldbank.org/indicator/' || id as source_url
from {{ ref('raw_indicators') }}
