"""World Bank API (v2) から国の一覧・指標の定義・購買力平価の値を取得する。"""

import json
import urllib.request
from pathlib import Path

API = "https://api.worldbank.org/v2"
INDICATORS = ["PA.NUS.PPP", "PA.NUS.PRVT.PP"]


def get(path: str) -> list:
    url = f"{API}/{path}{'&' if '?' in path else '?'}format=json&per_page=20000"
    with urllib.request.urlopen(url, timeout=60) as res:
        return json.load(res)[1]


def write(name: str, rows: list, out: Path) -> None:
    out.mkdir(parents=True, exist_ok=True)
    (out / f"{name}.json").write_text(json.dumps(rows, ensure_ascii=False))


def fetch(out: Path) -> None:
    write("countries", get("country/all"), out)
    for ind in INDICATORS:
        write(f"indicator_{ind}", get(f"indicator/{ind}"), out)
        write(f"values_{ind}", get(f"country/all/indicator/{ind}"), out)
