{# 月ごとの価格指数の Excel のシート。1 列が 1 系列、見出しは複数の行に分かれる。取得したままの形 #}

select * from read_csv('data/commodity/indices.csv', header = true, all_varchar = true)
