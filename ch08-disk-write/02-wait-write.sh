#!/usr/bin/env bash
# 約 7.8 MiB を、書き出しを待たずに書く場合と、毎回待つ場合を比べる
set -euo pipefail
trap 'rm -f ~/linux-lab/ch08/{a,b}.bin' EXIT
mkdir -p ~/linux-lab/ch08
cd ~/linux-lab/ch08

# #region nowait
time dd if=/dev/zero of=a.bin bs=4k count=2000 \
  status=none
# #endregion

# #region wait
time dd if=/dev/zero of=b.bin bs=4k count=2000 \
  oflag=dsync status=none
# #endregion

# #region cleanup
rm a.bin b.bin
# #endregion
