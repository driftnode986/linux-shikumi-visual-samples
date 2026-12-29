"""1行の桁数を調べる（全角は2桁）。

使い方: check-width.py <本に載る行の上限> <それ以外の上限> <ファイル>...
本に載るのは # #region から # #endregion までの行。
"""

import sys
import unicodedata

in_book, other = int(sys.argv[1]), int(sys.argv[2])
bad = 0
for path in sys.argv[3:]:
    region = False
    with open(path, encoding="utf-8") as f:
        for i, line in enumerate(f, 1):
            if line.startswith("# #endregion"):
                region = False
            n = sum(
                2 if unicodedata.east_asian_width(c) in "WFA" else 1
                for c in line.rstrip("\n")
            )
            limit = in_book if region else other
            if n > limit:
                print(f"FAIL: {path}:{i} が {n} 桁（上限 {limit}）")
                bad = 1
            if line.startswith("# #region "):
                region = True
sys.exit(bad)
