#!/usr/bin/env bash
# 起動の記録と、起動にかかった時間を見る
# shellcheck disable=SC2164 # 直前の mkdir で必ずある
set -u

# #region kernel-log
mkdir -p ~/linux-lab/ch11
cd ~/linux-lab/ch11
journalctl -k -b -o cat --no-pager >boot.txt
grep 'Linux version' boot.txt | cut -c 1-50
grep 'as init' boot.txt
# #endregion

# #region pid1
ps -p 1 -o pid,ppid,comm
readlink -f /sbin/init
# #endregion

# #region time
systemd-analyze |
  grep -oE '([0-9]+min )?[0-9.]+m?s \([a-z]+\)'
# #endregion

# #region parents
p=$$
while [ "$p" -gt 0 ]; do
  ps -o pid=,ppid=,comm= -p "$p"
  p=$(ps -o ppid= -p "$p" | tr -d " ")
done
# #endregion

# #region cleanup
rm boot.txt
# #endregion
