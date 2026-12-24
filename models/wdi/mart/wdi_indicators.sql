select * from {{ ref('stg_wdi_indicators') }} order by indicator_id
