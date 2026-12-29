#!/usr/bin/env bash
# 500 MiB のファイルを読む前と後で、空きメモリを比べる
set -e
trap 'rm -f ~/linux-lab/ch05/data.bin' EXIT

# #region make
mkdir -p ~/linux-lab/ch05
cd ~/linux-lab/ch05
head -c 500M /dev/urandom >data.bin
ls -lh data.bin
# #endregion

# #region drop
sync
echo 3 | sudo tee /proc/sys/vm/drop_caches
# #endregion

# #region before
free -m | cut -c 1-4,16-44,57-80
# #endregion

# #region read
dd if=data.bin of=/dev/null bs=1M status=none
free -m | cut -c 1-4,16-44,57-80
# #endregion

# #region return
sync
echo 3 | sudo tee /proc/sys/vm/drop_caches
free -m | cut -c 1-4,16-44,57-80
# #endregion
