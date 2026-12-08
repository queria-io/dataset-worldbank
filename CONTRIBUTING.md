# ビルドと更新

データセットの概要は [README.md](README.md) にあります。ここにはこのリポジトリでデータセットをビルド・更新する手順を書きます。

## ビルド

```bash
git clone https://github.com/queria-io/dataset-shared.git shared  # 更新は git -C shared pull
uv sync
scripts/build.sh   # fdl checkout → python main.py → fdl commit
```

World Bank の API から国の一覧・指標の定義・2 指標の全年の値を、5 リクエストで取得します。

Apply は毎月 1 日 3 時 17 分（日本時間）に動くよう設定しています。
