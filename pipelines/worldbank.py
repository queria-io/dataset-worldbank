"""世界銀行のデータを取得する。

- 購買力平価: World Bank API (v2) から国の一覧・指標の定義・値
- World Development Indicators: 全指標の CSV をまとめた公式の zip
"""

import json
import urllib.request
import zipfile
from pathlib import Path

from shared.fetch import download

API = "https://api.worldbank.org/v2"
INDICATORS = ["PA.NUS.PPP", "PA.NUS.PRVT.PP"]
WDI_ZIP = "https://databank.worldbank.org/data/download/WDI_CSV.zip"
WDI_FILES = ["WDICSV.csv", "WDISeries.csv"]


def get(path: str) -> list:
    url = f"{API}/{path}{'&' if '?' in path else '?'}format=json&per_page=20000"
    with urllib.request.urlopen(url, timeout=60) as res:
        return json.load(res)[1]


def write(name: str, rows: list, out: Path) -> None:
    out.mkdir(parents=True, exist_ok=True)
    (out / f"{name}.json").write_text(json.dumps(rows, ensure_ascii=False))


def fetch_wdi(out: Path) -> None:
    out.mkdir(parents=True, exist_ok=True)
    archive = out / "WDI_CSV.zip"
    # Python の既定の User-Agent は 403 で断られる
    download(WDI_ZIP, archive, user_agent="dataset-worldbank")
    with zipfile.ZipFile(archive) as z:
        for name in WDI_FILES:
            z.extract(name, out)


def fetch(out: Path) -> None:
    write("countries", get("country/all"), out)
    for ind in INDICATORS:
        write(f"indicator_{ind}", get(f"indicator/{ind}"), out)
        write(f"values_{ind}", get(f"country/all/indicator/{ind}"), out)
    fetch_wdi(out / "wdi")
