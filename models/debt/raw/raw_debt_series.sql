{# 指標の定義の CSV。取得したままの形 #}

select * from read_csv('data/debt/IDS_SeriesMetaData.csv', header = true, all_varchar = true)
