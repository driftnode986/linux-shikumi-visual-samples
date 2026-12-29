#!/usr/bin/env bash
# デバイスファイルと、ディスクを使わない部分のあるファイルを見る
set -euo pipefail
trap 'rm -f ~/linux-lab/ch08/{empty,full}.bin' EXIT
mkdir -p ~/linux-lab/ch08
cd ~/linux-lab/ch08

# #region device
ls -l /dev/null /dev/zero "$(findmnt -no SOURCE /)"
# #endregion

# #region null
echo hello >/dev/null
wc -c </dev/null
head -c 8 /dev/zero | od -An -tx1
# #endregion

# #region sparse
truncate -s 20M empty.bin
head -c 20M /dev/zero >full.bin
sync
ls -lgoh empty.bin full.bin
du -h empty.bin full.bin
# #endregion

# #region cleanup
rm empty.bin full.bin
# #endregion
