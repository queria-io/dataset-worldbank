# ビルドと更新

データセットの概要は [README.md](README.md) にあります。ここにはこのリポジトリでデータセットをビルド・更新する手順を書きます。

## ビルド

```bash
git clone https://github.com/queria-io/dataset-shared.git shared  # 更新は git -C shared pull
uv sync
scripts/build.sh   # fdl checkout → python main.py → fdl commit
```

購買力平価の国の一覧・指標の定義・2 指標の値は World Bank の API から 5 リクエストで、世界開発指標は公式の一括ファイル（WDI_CSV.zip、約 280MB）1 つから取得します。商品価格は、世界銀行の商品価格のページに載っている月ごとの Excel から取得します。

Apply は毎月 1 日 3 時 17 分（日本時間）に動くよう設定しています。
