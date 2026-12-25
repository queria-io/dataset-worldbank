{# 統計集ごとの、指標の定義の CSV。取得したままの形に、ファイルの場所だけを足す #}

select * from read_csv('data/thematic/*/*Series.csv', header = true, all_varchar = true, union_by_name = true, filename = true)
