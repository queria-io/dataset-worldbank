{# 国×指標の行に年の列が並ぶ CSV。取得したままの形 #}

select * from read_csv('data/debt/IDS_ALLCountries_Data.csv', header = true, all_varchar = true)
