# 世界銀行 世界開発指標

世界銀行の World Development Indicators（世界開発指標）を、国×年の表にしたデータセットです。約 1,500 の指標を 1960 年から収録しています。購買力平価（PPP）の換算係数は、2 つの係数を横に並べた表もあります。原油・金属・穀物などの月ごとの商品価格と、国別の対外債務、ジェンダー・保健・公的部門・ガバナンスの統計集も収録しています。

| テーブル | 内容 |
| --- | --- |
| `wdi.observations` | 国×指標×年の値。1960 年から |
| `wdi.indicators` | 指標の定義。分野・単位・説明・出典 |
| `commodity.observations` | 商品×月の価格と価格指数。1960 年 1 月から |
| `commodity.series` | 商品価格の系列の名前・種類・単位 |
| `debt.observations` | 低所得国・中所得国の対外債務。国×指標×年。1970 年から |
| `debt.indicators` | 対外債務の指標の定義 |
| `thematic.observations` | ジェンダー・保健・公的部門・ガバナンスの統計集のうち、`wdi` に無い指標。国×指標×年 |
| `thematic.indicators` | 統計集の指標の定義 |
| `ppp.ppp` | 国×年の換算係数。GDP 全体（`PA.NUS.PPP`）と家計最終消費支出（`PA.NUS.PRVT.PP`）。1990 年から |
| `ppp.countries` | 国・地域の一覧。地域・所得区分・集計かどうか |
| `ppp.indicators` | 指標の定義 |

## 出典と利用条件

- 出典: World Bank, World Development Indicators（https://data.worldbank.org/）、Commodity Price Data (The Pink Sheet)（https://www.worldbank.org/en/research/commodity-markets）、International Debt Statistics（https://datacatalog.worldbank.org/search/dataset/0038015）、Gender Statistics・Health Nutrition and Population Statistics・Worldwide Bureaucracy Indicators・Worldwide Governance Indicators（https://databank.worldbank.org/databases）
- ライセンス: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)。利用するときは世界銀行を出典として示してください
- 世界銀行が CC BY 4.0 で配る指標だけを収録しています。ほかの機関の利用条件が付く指標（SIPRI の軍事費など）は含みません
- 値は変えず、世界銀行が公表した値をそのまま収録しています。各行の `source_url` が出典のページです

## 使い方

指標を名前で探す:

```sql
SELECT indicator_id, name, unit
FROM worldbank.wdi.indicators
WHERE name ILIKE '%life expectancy%';
```

日本・韓国・ドイツの 1 人あたり GDP（名目、米ドル）の推移:

```sql
SELECT area_code, year, value
FROM worldbank.wdi.observations
WHERE indicator_id = 'NY.GDP.PCAP.CD' AND area_code IN ('JPN', 'KOR', 'DEU')
ORDER BY area_code, year;
```

ブレント原油と金の価格の推移:

```sql
SELECT series_id, month, value
FROM worldbank.commodity.observations
WHERE series_id IN ('crude_oil_brent', 'gold')
ORDER BY series_id, month;
```

対外債務の対 GNI 比が高い国（2024 年）:

```sql
SELECT c.name, o.value
FROM worldbank.debt.observations o
JOIN worldbank.ppp.countries c USING (area_code)
WHERE o.indicator_id = 'DT.DOD.DECT.GN.ZS' AND o.year = 2024 AND NOT c.is_aggregate
ORDER BY o.value DESC
LIMIT 10;
```

公的部門で働く人に占める女性の割合が高い国（国ごとに最新の年）:

```sql
SELECT c.name, max(o.year) AS year, max_by(o.value, o.year) AS value
FROM worldbank.thematic.observations o
JOIN worldbank.ppp.countries c USING (area_code)
WHERE o.collection = 'public_sector' AND o.indicator_id = 'BI.PWK.PUBS.FE.ZS'
GROUP BY c.name
ORDER BY value DESC
LIMIT 10;
```

日本の家計消費の換算係数の推移:

```sql
SELECT year, ppp_private_consumption
FROM worldbank.ppp.ppp
WHERE area_code = 'JPN'
ORDER BY year;
```

2024 年の国別の換算係数（集計を除く）:

```sql
SELECT c.name, p.ppp_private_consumption
FROM worldbank.ppp.ppp p
JOIN worldbank.ppp.countries c USING (area_code)
WHERE p.year = 2024 AND NOT c.is_aggregate;
```

## 収録範囲の注意

- `ppp.ppp` の値は 1 国際ドルを買える自国通貨の額です。自国の金額を国際ドルにするときは係数で割ります
- 国ではない集計（世界、高所得国など）の行があります。`countries.is_aggregate` で除けます
- `debt.observations` の、最新の実績より後の年（2026 年 11 月公表の版では 2026 年以降）の値は、これから予定されている返済などの額です
- 最新の年は推計で、後から改定されます
- 毎月更新します

## ライセンス

このリポジトリのコードのライセンスは [MIT](LICENSE.md) です。データには適用されません。データの利用条件は、出典の説明を確認してください。
