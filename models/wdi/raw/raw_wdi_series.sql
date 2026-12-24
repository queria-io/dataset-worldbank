{# 指標の定義の CSV。取得したままの形 #}

select * from read_csv('data/wdi/WDISeries.csv', header = true, all_varchar = true)
