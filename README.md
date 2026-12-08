# 世界銀行 購買力平価

世界銀行の World Development Indicators にある購買力平価（PPP）の換算係数を、国×年の表にしたデータセットです。

| テーブル | 内容 |
| --- | --- |
| `ppp.ppp` | 国×年の換算係数。GDP 全体（`PA.NUS.PPP`）と家計最終消費支出（`PA.NUS.PRVT.PP`）。1990 年から |
| `ppp.countries` | 国・地域の一覧。地域・所得区分・集計かどうか |
| `ppp.indicators` | 指標の定義 |

## 出典と利用条件

- 出典: World Bank, World Development Indicators（https://data.worldbank.org/）
- ライセンス: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)。利用するときは世界銀行を出典として示してください
- 値は変えず、世界銀行の API が返した値をそのまま収録しています。各行の `source_url` が出典のページです

## 使い方

日本の家計消費の換算係数の推移:

```sql
SELECT year, ppp_private_consumption
FROM worldbank.ppp.ppp
WHERE country_code = 'JPN'
ORDER BY year;
```

2024 年の国別の換算係数（集計を除く）:

```sql
SELECT c.name, p.ppp_private_consumption
FROM worldbank.ppp.ppp p
JOIN worldbank.ppp.countries c USING (country_code)
WHERE p.year = 2024 AND NOT c.is_aggregate;
```

## 収録範囲の注意

- 値は 1 国際ドルを買える自国通貨の額です。自国の金額を国際ドルにするときは係数で割ります
- 国ではない集計（世界、高所得国など）の行があります。`countries.is_aggregate` で除けます
- 最新の年は推計で、後から改定されます
- 毎月更新します
