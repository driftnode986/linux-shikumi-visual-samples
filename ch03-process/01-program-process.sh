#!/usr/bin/env bash
# 1つのプログラムから、2つのプロセスを作る
# shellcheck disable=SC2046 # PID を1つずつ渡す
trap 'kill $(jobs -p) 2>/dev/null' EXIT

# #region run
sleep 300 &
sleep 300 &
ps -o pid,ppid,args -C sleep
# #endregion

# #region shell
echo $$
# #endregion

# #region stop
kill $(jobs -p)
# #endregion
wait 2>/dev/null
exit 0
