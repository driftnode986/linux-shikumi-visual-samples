#!/usr/bin/env bash
# 同じ量を、細かく分けて書くときと、まとめて書くときを比べる
set -euo pipefail
mkdir -p ~/linux-lab/ch02
cd ~/linux-lab/ch02
trap 'rm -f ~/linux-lab/ch02/*.txt ~/linux-lab/ch02/*.bin' EXIT

# #region small
strace -o small.txt dd if=/dev/zero of=small.bin \
  bs=1 count=1000 status=none
grep -c '^write.* = 1$' small.txt
# #endregion

# #region large
strace -o large.txt dd if=/dev/zero of=large.bin \
  bs=1000 count=1 status=none
grep -c '^write.* = 1000$' large.txt
# #endregion

# #region size
ls -l small.bin large.bin
# #endregion

# #region time-small
time dd if=/dev/zero of=small.bin \
  bs=1 count=1000000 status=none
# #endregion

# #region time-large
time dd if=/dev/zero of=large.bin \
  bs=1000000 count=1 status=none
# #endregion
