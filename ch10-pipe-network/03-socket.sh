#!/usr/bin/env bash
# 同じマシンの中で、TCP で HELLO を送る
# shellcheck disable=SC2164 # 直前の mkdir で必ずある
set -u
trap 'pkill -fx "nc -l .*9000"; rm -f ~/linux-lab/ch10/r*.txt' EXIT
mkdir -p ~/linux-lab/ch10
cd ~/linux-lab/ch10

# #region listen
nc -l 127.0.0.1 9000 </dev/null >received.txt &
sleep 1
ss -Hltnp 'sport = 9000' | awk '{ print $1, $4, $6 }'
# #endregion

# #region send
echo HELLO | nc -N 127.0.0.1 9000
wait
cat received.txt
# #endregion

# #region refused
nc -v 127.0.0.1 9000 2>&1 | grep -o 'failed.*'
# #endregion

# #region timeout
time nc -v -w 3 192.0.2.1 9000 2>&1 | grep -o 'timed out'
# #endregion

# #region cleanup
rm received.txt
# #endregion
