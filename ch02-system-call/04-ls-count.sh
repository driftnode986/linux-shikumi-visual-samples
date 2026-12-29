#!/usr/bin/env bash
# ls 1回で呼び出すシステムコールを数える
set -euo pipefail

# 端末から実行したときと同じ結果にするため、端末が無ければ用意する
if [ ! -t 1 ]; then
  script -qec "bash '$0'" /dev/null | tr -d '\r'
  exit
fi
mkdir -p ~/linux-lab/ch02
cd ~/linux-lab/ch02
trap 'rm -f ~/linux-lab/ch02/*.txt' EXIT

# #region total
strace -o ls.txt ls / >/dev/null
grep -c '(' ls.txt
# #endregion

# #region names
grep -oE '^(openat|read|write|close)\(' ls.txt |
  sort | uniq -c
# #endregion
