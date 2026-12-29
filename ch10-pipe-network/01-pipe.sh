#!/usr/bin/env bash
# 2つのプロセスが、同じパイプを開いていることを確かめる
# shellcheck disable=SC2164,SC2216,SC2012 # 実験のため、わざとこう書く
set -u
trap 'kill $(jobs -p) 2>/dev/null' EXIT

# #region same-pipe
sleep 60 | sleep 61 &
readlink /proc/"$(pgrep -fx 'sleep 60')"/fd/1
readlink /proc/"$(pgrep -fx 'sleep 61')"/fd/0
# #endregion

# #region stop
pkill -fx 'sleep 6[01]'
# #endregion
wait

# #region stderr
mkdir -p ~/linux-lab/ch10
cd ~/linux-lab/ch10
ls /none | wc -l
ls /none 2>&1 | wc -l
# #endregion
