#!/usr/bin/env bash
# コピーが終わった直後と、sync の後で、ディスクに書かれた量を比べる
set -euo pipefail
trap 'rm -f ~/linux-lab/ch08/{src,copy,copy2}.bin' EXIT

# #region place
mkdir -p ~/linux-lab/ch08
cd ~/linux-lab/ch08
df -T . | awk '{ print $1, $2, $7 }'
# #endregion

# #region prepare
head -c 100M /dev/urandom >src.bin
sync
grep pgpgout /proc/vmstat
grep Dirty: /proc/meminfo
# #endregion

# #region copy
time cp src.bin copy.bin
grep pgpgout /proc/vmstat
grep Dirty: /proc/meminfo
# #endregion

# #region sync
time sync
grep pgpgout /proc/vmstat
grep Dirty: /proc/meminfo
# #endregion

# #region wait
cp src.bin copy2.bin
grep Dirty: /proc/meminfo
sleep 45
grep Dirty: /proc/meminfo
# #endregion

# #region cleanup
rm src.bin copy.bin copy2.bin
# #endregion
