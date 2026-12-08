{# 国・地域の一覧。pipelines/worldbank.py が書いた取得したままの形 #}

select * from read_json('data/countries.json')
