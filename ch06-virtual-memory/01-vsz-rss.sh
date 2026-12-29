#!/usr/bin/env bash
# sleep の VSZ と RSS、アドレスの範囲を見る
set -euo pipefail
trap 'kill $(jobs -p) 2>/dev/null || true' EXIT

# #region ps
sleep 9000 &
pid=$!
sleep 1
ps -o pid,vsz,rss,args -p "$pid"
# #endregion

# #region maps
grep -E 'sleep|heap|libc.so|stack' "/proc/$pid/maps" |
  awk '{ sub(".*/", "", $6); print $1, $2, $6 }'
# #endregion

# #region pss
sleep 9000 &
sleep 1
grep -E '^(Rss|Pss):' "/proc/$pid/smaps_rollup"
# #endregion

# #region cleanup
kill "$pid" "$!"
# #endregion
