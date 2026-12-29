#!/usr/bin/env bash
# 2つの処理を、別々の CPU と、同じ CPU で動かして比べる
trap 'kill $(jobs -p) 2>/dev/null' EXIT

# #region start
taskset -c 0 yes >/dev/null &
a=$!
taskset -c 1 yes >/dev/null &
b=$!
# #endregion

# #region separate
top -b -d 5 -n 2 -p "$a,$b" | tail -n 3 |
  awk '{ print $1, $4, $9, $12 }'
# #endregion

# #region same
taskset -cp 0 "$b"
top -b -d 5 -n 2 -p "$a,$b" | tail -n 3 |
  awk '{ print $1, $4, $9, $12 }'
# #endregion

# #region switches
grep ctxt "/proc/$a/status"
sleep 5
grep ctxt "/proc/$a/status"
# #endregion

# #region nice
renice -n 10 -p "$b"
top -b -d 5 -n 2 -p "$a,$b" | tail -n 3 |
  awk '{ print $1, $4, $9, $12 }'
# #endregion

# #region alone
kill "$a"
top -b -d 5 -n 2 -p "$b" | tail -n 2 |
  awk '{ print $1, $4, $9, $12 }'
# #endregion

# #region cleanup
kill "$b"
# #endregion
exit 0
