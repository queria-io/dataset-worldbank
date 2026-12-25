{# 統計集ごとの、国×指標の行に年の列が並ぶ CSV。取得したままの形に、ファイルの場所だけを足す #}

select * from read_csv('data/thematic/*/*CSV.csv', header = true, all_varchar = true, union_by_name = true, filename = true)
