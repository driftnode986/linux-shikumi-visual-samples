#!/usr/bin/env bash
# 2つのプロセスの、同じアドレスにある値を読む
set -euo pipefail
trap 'kill $(jobs -p) 2>/dev/null || true' EXIT

# #region start
setarch -R sleep 9001 &
a=$!
setarch -R sleep 9002 &
b=$!
sleep 1
grep -h stack "/proc/$a/maps" "/proc/$b/maps" |
  cut -d ' ' -f 1
# #endregion

# #region address
awk '{ print $48 }' "/proc/$a/stat" "/proc/$b/stat"
# #endregion

# #region read
addr=$(awk '{ print $48 }' "/proc/$a/stat")
for p in "$a" "$b"; do
  sudo dd if="/proc/$p/mem" bs=1 skip="$addr" count=10 \
    status=none | tr '\0' ' '
  echo
done
# #endregion

# #region cleanup
kill "$a" "$b"
# #endregion
