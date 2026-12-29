#!/usr/bin/env bash
# 開いたままのファイルを削除して、空き容量の変化を見る
set -euo pipefail
cleanup() {
  # shellcheck disable=SC2046 # PID を1つずつ渡す
  kill $(jobs -p) 2>/dev/null || true
  rm -f ~/linux-lab/ch07/{big,saved}.bin
}
trap cleanup EXIT
mkdir -p ~/linux-lab/ch07

# #region open
cd ~/linux-lab/ch07
head -c 500M /dev/urandom >big.bin
cksum big.bin
tail -f big.bin >/dev/null &
pid=$!
# #endregion

# #region before
sync
df -m . | awk '{ print $2, $3, $4 }'
# #endregion

# #region remove
rm big.bin
df -m . | awk '{ print $2, $3, $4 }'
# #endregion

# #region lsof
lsof +L1 | awk '{ sub(".*/", "", $10)
  print $1, $2, $4, $7, $8, $10 }'
# #endregion

# #region recover
f=$(find "/proc/$pid/fd" -lname '*big.bin*')
echo "$f"
cp "$f" saved.bin
cksum saved.bin
rm saved.bin
# #endregion

# #region kill
kill "$pid"
sleep 1
df -m . | awk '{ print $2, $3, $4 }'
# #endregion
