#!/usr/bin/env bash
# 親が先に終わったプロセスの、新しい親を見る
trap 'kill "$pid" 2>/dev/null' EXIT

# #region run
pid=$(bash -c 'sleep 300 >/dev/null & echo $!')
ps -o pid,ppid,stat,args -p "$pid"
ps -o pid,comm -p 1
# #endregion

# #region stop
kill "$pid"
# #endregion
exit 0
