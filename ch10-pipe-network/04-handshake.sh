#!/usr/bin/env bash
# TCP で接続を始めるときのやり取りを、tcpdump で見る
# shellcheck disable=SC2164,SC2024 # dump.txt は自分の権限で作る
set -u
trap 'pkill -fx "nc -l .*9000"; rm -f ~/linux-lab/ch10/dump.txt' EXIT
mkdir -p ~/linux-lab/ch10
cd ~/linux-lab/ch10

# #region capture
sudo tcpdump -c 4 -i lo -nt port 9000 >dump.txt 2>&1 &
nc -l 127.0.0.1 9000 </dev/null &
sleep 2
echo HELLO | nc -N 127.0.0.1 9000
wait
# #endregion

# #region show
grep Flags dump.txt | head -n 4 |
  awk '{ print $2, $3, $4, $6, $NF }'
# #endregion

# #region cleanup
rm dump.txt
# #endregion
