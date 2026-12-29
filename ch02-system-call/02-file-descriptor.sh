#!/usr/bin/env bash
# ファイルディスクリプタのつながる先を見る
set -euo pipefail

# 端末から実行したときと同じ結果にするため、端末が無ければ用意する
if [ ! -t 1 ]; then
  script -qec "bash '$0'" /dev/null | tr -d '\r'
  exit
fi
mkdir -p ~/linux-lab/ch02
cd ~/linux-lab/ch02
trap 'rm -f ~/linux-lab/ch02/*.txt' EXIT

# #region terminal
ls -go --time-style=+ /proc/self/fd
# #endregion

# #region redirect
ls -go --time-style=+ /proc/self/fd >fd.txt
cat fd.txt
# #endregion
