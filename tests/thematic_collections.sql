-- 4 つの統計集がそろい、どの指標にも出典のページがある
select 'collections' as problem from {{ ref('thematic_observations') }} having count(distinct collection) != 4
union all
select indicator_id from {{ ref('thematic_indicators') }} where source_url is null
