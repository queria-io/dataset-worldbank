"""世界銀行のデータを取得する。

- 購買力平価: World Bank API (v2) から国の一覧・指標の定義・値
- World Development Indicators: 全指標の CSV をまとめた公式の zip
- International Debt Statistics: 国別の対外債務の CSV をまとめた公式の zip
- 分野別の統計集: ジェンダー・保健・公的部門・ガバナンスの CSV をまとめた公式の zip
- 商品価格（Pink Sheet）: 月ごとの価格と価格指数の Excel
"""

import csv
import io
import json
import re
import urllib.request
import zipfile
from pathlib import Path

from openpyxl import load_workbook

from shared.fetch import download, fetch as fetch_url

API = "https://api.worldbank.org/v2"
INDICATORS = ["PA.NUS.PPP", "PA.NUS.PRVT.PP"]
WDI_ZIP = "https://databank.worldbank.org/data/download/WDI_CSV.zip"
WDI_FILES = ["WDICSV.csv", "WDISeries.csv"]
DEBT_ZIP = "https://databank.worldbank.org/data/download/IDS_CSV.zip"
DEBT_FILES = ["IDS_ALLCountries_Data.csv", "IDS_SeriesMetaData.csv"]
THEMATIC_URL = "https://databank.worldbank.org/data/download"
# 統計集の名前と、zip・CSV の名前
THEMATIC = {"gender": "Gender_Stats", "health": "HNP_Stats", "public_sector": "WWBI", "governance": "WGI"}
COMMODITY_PAGE = "https://www.worldbank.org/en/research/commodity-markets"
COMMODITY_SHEETS = {"Monthly Prices": "prices", "Monthly Indices": "indices"}
HEADERS = {"User-Agent": "dataset-worldbank"}


def get(path: str) -> list:
    url = f"{API}/{path}{'&' if '?' in path else '?'}format=json&per_page=20000"
    with urllib.request.urlopen(url, timeout=60) as res:
        return json.load(res)[1]


def write(name: str, rows: list, out: Path) -> None:
    out.mkdir(parents=True, exist_ok=True)
    (out / f"{name}.json").write_text(json.dumps(rows, ensure_ascii=False))


def fetch_zip(url: str, files: list[str], out: Path) -> None:
    out.mkdir(parents=True, exist_ok=True)
    archive = out / url.rsplit("/", 1)[1]
    # Python の既定の User-Agent は 403 で断られる
    download(url, archive, user_agent="dataset-worldbank")
    with zipfile.ZipFile(archive) as z:
        for name in files:
            z.extract(name, out)


def fetch_commodity(out: Path) -> None:
    """Excel のシートを、行番号を付けた CSV にする。Excel の URL は版ごとに変わるので、毎回ページから探す。"""
    out.mkdir(parents=True, exist_ok=True)
    page = fetch_url(COMMODITY_PAGE, headers=HEADERS).decode()
    urls = set(re.findall(r'https://[^"]+/CMO-Historical-Data-Monthly\.xlsx', page))
    if len(urls) != 1:
        raise RuntimeError(f"商品価格の Excel の URL が 1 つに決まらない: {urls}")
    book = load_workbook(io.BytesIO(fetch_url(urls.pop(), headers=HEADERS)), read_only=True, data_only=True)
    for sheet, name in COMMODITY_SHEETS.items():
        rows = [list(r) for r in book[sheet].iter_rows(values_only=True)]
        width = max(len(r) for r in rows)
        with (out / f"{name}.csv").open("w", newline="") as f:
            writer = csv.writer(f)
            writer.writerow(["row_number", *(f"c{i}" for i in range(width))])
            writer.writerows([n, *r, *[None] * (width - len(r))] for n, r in enumerate(rows, 1))


def fetch(out: Path) -> None:
    write("countries", get("country/all"), out)
    for ind in INDICATORS:
        write(f"indicator_{ind}", get(f"indicator/{ind}"), out)
        write(f"values_{ind}", get(f"country/all/indicator/{ind}"), out)
    fetch_zip(WDI_ZIP, WDI_FILES, out / "wdi")
    fetch_zip(DEBT_ZIP, DEBT_FILES, out / "debt")
    for collection, name in THEMATIC.items():
        fetch_zip(f"{THEMATIC_URL}/{name}_CSV.zip", [f"{name}CSV.csv", f"{name}Series.csv"], out / "thematic" / collection)
    fetch_commodity(out / "commodity")
