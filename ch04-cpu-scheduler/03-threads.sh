#!/usr/bin/env bash
# 1つのプロセスが2つの CPU を同時に使うところを見る
trap 'kill "$pid" 2>/dev/null' EXIT

# #region run
xz -T 2 </dev/zero >/dev/null &
pid=$!
top -b -d 5 -n 2 -p "$pid" | tail -n 2 |
  awk '{ print $1, $4, $9, $12 }'
# #endregion

# #region cleanup
kill "$pid"
# #endregion
exit 0
