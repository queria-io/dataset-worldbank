{# 商品価格のシートを、1 行が 1 系列の 1 か月の表にする。

   値の行は 1 列目が 1960M01 の形の行で、それより上のセルが系列の見出し。見出しは名前と単位
   （かっこで囲まれたセル）に分ける。名前の末尾の ** は、途中で銘柄が替わった系列の印なので外す。
   欠測の印（… など）は行にしない #}
{% macro commodity_sheet(model, series_type) %}
with cells as (
    unpivot (
        select * exclude (row_number), cast(row_number as integer) as row_number
        from {{ ref(model) }}
    )
    on columns(* exclude (row_number, c0))
    into name position value cell
),

headings as (
    select
        position,
        trim(regexp_replace(max(cell) filter (not starts_with(cell, '(')), '[\s*]+', ' ', 'g')) as name,
        coalesce(trim(max(cell) filter (starts_with(cell, '(')), '()'), '2010=100') as unit
    from cells
    where trim(cell) != ''
        and row_number < (select min(row_number) from cells where regexp_full_match(c0, '\d{4}M\d{2}'))
    group by position
)

select
    '{{ series_type }}' as series_type,
    '{{ 'index_' if series_type == 'index' }}'
        || trim(regexp_replace(lower(h.name), '[^a-z0-9]+', '_', 'g'), '_') as series_id,
    h.name,
    h.unit,
    strptime(c.c0, '%YM%m')::date as month,
    cast(c.cell as double) as value
from cells c
join headings h using (position)
where regexp_full_match(c.c0, '\d{4}M\d{2}') and try_cast(c.cell as double) is not null
{% endmacro %}
