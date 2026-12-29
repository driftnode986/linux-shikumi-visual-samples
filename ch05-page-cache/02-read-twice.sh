#!/usr/bin/env bash
# 同じファイルを2回読み、時間と、ディスクから読んだ量を比べる
set -e
trap 'rm -f ~/linux-lab/ch05/data.bin' EXIT
mkdir -p ~/linux-lab/ch05
cd ~/linux-lab/ch05
head -c 500M /dev/urandom >data.bin

# #region first
sync
echo 3 | sudo tee /proc/sys/vm/drop_caches
grep pgpgin /proc/vmstat
time dd if=data.bin of=/dev/null bs=1M status=none
grep pgpgin /proc/vmstat
# #endregion

# #region second
time dd if=data.bin of=/dev/null bs=1M status=none
grep pgpgin /proc/vmstat
# #endregion

# #region cleanup
rm data.bin
# #endregion
