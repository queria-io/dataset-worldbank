"""World Bank のデータパイプライン。

1. worldbank: 購買力平価と World Development Indicators を取得して data/ に書く
2. dbt: dbt ビルド
"""

import logging
from pathlib import Path

from dbt.cli.main import dbtRunner

from pipelines import worldbank

logging.basicConfig(level=logging.INFO, format="%(message)s")


def dbt_build():
    dbt = dbtRunner()
    for command in (["deps"], ["build"], ["docs", "generate"]):
        if not dbt.invoke(command).success:
            raise SystemExit(f"dbt {' '.join(command)} failed")


def fetch():
    worldbank.fetch(Path("data"))


def main():
    fetch()
    dbt_build()


if __name__ == "__main__":
    main()
