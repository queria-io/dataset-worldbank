select * from {{ ref('stg_debt_indicators') }} order by indicator_id
